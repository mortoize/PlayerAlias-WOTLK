local _, A = ...
local E = A.E
if not E then return end
local skills = {{164,"BS"},{165,"LW"},{171,"Alch"},{182,"Herb"},{186,"Mining"},{197,"Tailor"},
    {202,"Eng"},{333,"Ench"},{393,"Skin"},{755,"JC"},{773,"Inscr"}}

-- Scalar-only FIFO. No per-speaker gear, tooltip or chat history retained.
local entries, slots, cursor = {}, {}, 1
local window, reads = -1, 0
local function flush()
    for k in pairs(entries) do entries[k] = nil end
    for k in pairs(slots) do slots[k] = nil end
    cursor = 1
end
function A:DisplayOptions()
    local fields = {
        {"main", "Main / becenév", true}, {"grm", "Main feloldása a GRM-ből", true},
        {"score", "GearLensScore"}, {"spec", "Spec a pontszám szerint"},
        {"professions", "Szakmák"}, {"freshness", "Mentett pontszám jelölése", true},
    }
    local args = {}
    for index, field in ipairs(fields) do
        local key, label, default = field[1], field[2], field[3] == true
        args[key] = {type="toggle", order=index, name=label,
            get=function() local v=A:Settings()[key]; if v==nil then return default end; return v end,
            set=function(_,v) A:Settings()[key]=v; flush() end}
    end
    return args
end

function A:ChatName(author, guid)
    -- Chat events may have no speaker. Preserve those names without caching.
    if type(author) ~= "string" or author == "" then return author end
    if not self:IsEnabled() then return author end
    local db = self.config or self:Settings()
    local name = db.main == false and self:DisplayName(author) or self:GetAlias(author)
    if not (db.score or db.spec or db.professions) then return name end
    local _, realm = author:match("^([^%-]+)%-(.+)$")
    if realm and self:Key("x",realm) ~= self:Key("x") then return name end
    if type(guid) ~= "string" or not guid:match("^0[xX]%x+$") then guid = nil end
    local key = guid or self:Key(author)
    local now = GetTime()
    local cached = entries[key]
    if cached and now < cached.untilTime then return name .. cached.text end
    local second = math.floor(now)
    if second ~= window then window, reads = second, 0 end
    -- Bound work even in chat floods with unique speakers and cache misses.
    if reads >= 8 then return name end
    reads = reads + 1
    local text, I = "", E.InspectData
    if guid and I and I.GetMetric and (db.score or db.spec) then
        local metric, state = I:GetMetric(guid, "GearLensScore")
        local lens = E.GearLens
        local compatible=metric and (not lens or (lens.CharacterMetricCompatibility and lens:CharacterMetricCompatibility(metric)) or
            not lens.CharacterMetricCompatibility and metric.version==lens.characterFormulaVersion)
        if compatible then
            if db.spec then text = text .. " · " .. metric.profile end
            if db.score then
                local mark = db.freshness ~= false and state == "C" and " ~" or " "
                text = text .. " · GLS" .. mark .. metric.value .. (metric.partial and " ?" or "")
            end
        end
    end
    if db.professions then
        local known = guid and I and I.GetProfessions and I:GetProfessions(guid)
        local label
        if known then
            local values = {}
            for _, skill in ipairs(skills) do
                local rank = known[skill[1]]
                if rank and rank > 0 then values[#values+1] = skill[2] .. " " .. rank end
            end
            label = table.concat(values, "/")
        elseif E.GRMReader then label = E.GRMReader:GetProfessions(author) end
        if label and label ~= "" then text = text .. " · " .. label end
    end
    if not entries[key] then
        if slots[cursor] then entries[slots[cursor]] = nil end
        slots[cursor], cursor = key, cursor % 48 + 1
    end
    entries[key] = {text=text, untilTime=now+2}
    return name .. text
end

local frame = CreateFrame("Frame")
for _, event in ipairs({"PLAYER_LOGIN","PLAYER_GUILD_UPDATE","PARTY_MEMBERS_CHANGED","RAID_ROSTER_UPDATE"}) do
    frame:RegisterEvent(event)
end
frame:SetScript("OnEvent",function(_,event)
    flush()
    if event=="PLAYER_LOGIN" and E.InspectData and E.InspectData.RegisterCallback then
        E.InspectData:RegisterCallback(A,function(_,kind,guid)
            if guid and entries[guid] then entries[guid].untilTime = 0
            elseif kind == "PURGED" or kind == "ROSTER" then flush() end
        end)
    end
end)
