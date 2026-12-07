local addonName, A = ...
local E = ElvUI and ElvUI[1]
if not E then return end
A.E = E
A.aliases, A.byKey, A.records, A.callbacks = {}, {}, {}, {}
A.automatic, A.hidden, A.sources = {}, {}, {}
A.status, A.count, A.ready = "not-loaded", 0, false
A.rosterCount, A.manualCount, A.automaticCount = 0, 0, 0
E.PlayerAlias = A.aliases
E.PlayerAliasService = A

local lower = strlower or string.lower
local function clear(t)
    for key in pairs(t) do t[key] = nil end
end
local function say(text)
    DEFAULT_CHAT_FRAME:AddMessage("|cff1784d1PlayerAlias:|r " .. text)
end
local function realmKey(realm)
    return lower((realm or GetRealmName() or ""):gsub("%s+", ""))
end

function A:Settings()
    if type(ElvUIPlayerAliasDB) ~= "table" then ElvUIPlayerAliasDB = {} end
    local db = ElvUIPlayerAliasDB
    if db.enabled == nil then db.enabled = true end
    if db.chat == nil then db.chat = true end
    if db.scanOnLogin == nil then db.scanOnLogin = true end
    self.config = db
    return db
end

function A:IsEnabled()
    return not self.config or self.config.enabled
end

-- Personal definitions are account-wide and separated by realm.
function A:Overrides()
    if type(ElvUIPlayerAliasOverridesDB) ~= "table" then ElvUIPlayerAliasOverridesDB = {} end
    local db = ElvUIPlayerAliasOverridesDB
    if type(db.realms) ~= "table" then db.realms = {} end
    local realm = realmKey()
    if type(db.realms[realm]) ~= "table" then db.realms[realm] = {} end
    return db.realms[realm]
end

function A:Key(name, realm)
    if type(name) ~= "string" or name == "" then return nil end
    local short, namedRealm = name:match("^([^%-]+)%-(.+)$")
    return lower(short or name) .. "-" .. realmKey(namedRealm or realm)
end

function A:DisplayName(name)
    local short, realm = name:match("^([^%-]+)%-(.+)$")
    if short and realmKey(realm) == realmKey() then return short end
    return name
end

function A:GetAlias(name, realm)
    if not self:IsEnabled() then return name end
    local key = self:Key(name, realm)
    if key and not self.hidden[key] and self.status ~= "cleared" and E.GRMReader then
        local display = self:DisplayName(name)
        local override = self:Overrides()[key]
        if not override and not (self.config and self.config.grm == false) then
            local main, known = E.GRMReader:GetMain(name, realm)
            if known then return main and display .. " (" .. main .. ")" or display end
        end
    end
    return (key and self.byKey[key]) or name
end

function E:GetPlayerAlias(name, realm)
    return A:GetAlias(name, realm)
end

function E:RegisterPlayerAliasCallback(callback)
    assert(type(callback) == "function", "PlayerAlias callback must be a function")
    A.callbacks[callback] = true
end

function E:UnregisterPlayerAliasCallback(callback)
    A.callbacks[callback] = nil
end

function A:Notify()
    for callback in pairs(self.callbacks) do
        local ok, err = pcall(callback, self.aliases, self.ready, self:IsEnabled())
        if not ok and geterrorhandler then pcall(geterrorhandler(), err) end
    end
    if self.RefreshOptions then
        local ok, err = pcall(self.RefreshOptions, self)
        self.uiError = not ok and tostring(err) or nil
    end
end

function A:Clear(status)
    clear(self.aliases)
    clear(self.byKey)
    clear(self.records)
    clear(self.sources)
    clear(self.automatic)
    self.rosterReady = false
    self.rosterCount, self.manualCount, self.automaticCount = 0, 0, 0
    self.count, self.ready, self.status = 0, false, status
    self:Notify()
end

function A:SetStatus(status)
    if self.status ~= status then self.status = status; self:Notify() end
end

function A:RebuildAliases()
    local definitions = self:Overrides()
    clear(self.aliases)
    clear(self.byKey)
    clear(self.records)
    clear(self.sources)
    self.count, self.manualCount, self.automaticCount = 0, 0, 0
    local function add(key, name, main, source)
        local display = A:DisplayName(name)
        if not A.hidden[key] and main and A:Key(main) ~= key then
            display = display .. " (" .. main .. ")"
            A.records[name], A.sources[name] = main, source
            A.count = A.count + 1
            if source == "manual" then A.manualCount = A.manualCount + 1
            else A.automaticCount = A.automaticCount + 1 end
        end
        A.byKey[key], A.aliases[key], A.aliases[name] = display, display, display
    end
    for key, entry in pairs(self.automatic) do
        local manual = definitions[key]
        if type(manual) == "table" and type(manual.alias) == "string" then
            add(key, entry.name, manual.alias, "manual")
        else
            add(key, entry.name, entry.main, "officer")
        end
    end
    for key, entry in pairs(definitions) do
        if not self.automatic[key] and type(entry) == "table"
            and type(entry.name) == "string" and type(entry.alias) == "string" then
            add(key, entry.name, entry.alias, "manual")
        end
    end
    self.ready = self.rosterReady or self.count > 0
    self:Notify()
end

function A:SetOverride(name, alias)
    name = type(name) == "string" and name:match("^%s*(.-)%s*$") or ""
    alias = type(alias) == "string" and alias:match("^%s*(.-)%s*$") or ""
    local short, realm = name:match("^([^%-]+)%-(.+)$")
    short = short or name
    if not short:match("^[%a\128-\255]+$") or #short > 48
        or (realm and realmKey(realm) ~= realmKey()) then
        return false, A.Translate("Enter a valid character name on this realm.","Adj meg egy ervenyes karakternevet ezen a realmen.")
    end
    if alias == "" or #alias > 64 or alias:find("[|%c]") then
        return false, A.Translate("Aliases must be 1–64 bytes and cannot contain control characters or |.","Az alias 1-64 bajt lehet, vezerlojel es | nelkul.")
    end
    local key = self:Key(short)
    local target = self.automatic[self:Key(alias)]
    if target then alias = self:DisplayName(target.name) end
    self:Overrides()[key] = {name = short, alias = alias}
    self.hidden[key] = nil
    self:RebuildAliases()
    return true
end

function A:RemoveOverride(name)
    local key = self:Key(name)
    if not key or not self:Overrides()[key] then return false end
    self:Overrides()[key] = nil
    self.hidden[key] = nil
    self:RebuildAliases()
    return true
end

function A:ClearAutomatic(status)
    clear(self.automatic)
    self.rosterReady, self.rosterCount, self.status = false, 0, status
    self:RebuildAliases()
end

-- Only whole tokens that exactly match roster members are candidates.
-- Remove numeric DKP fields before tokenizing, including labels such as N/B/Net.
function A:FindMain(note, members)
    if type(note) ~= "string" then return nil end
    note = note:gsub("%a+%s*[:=]%s*[+-]?%d+%.?%d*", " ")
    note = note:gsub("[Mm][Aa][Ii][Nn]%s*[:=]", " ")
    note = note:gsub("[Aa][Ll][Tt]%s*[:=]", " ")
    local found
    for token in note:gmatch("[%w\128-\255%-]+") do
        local key = self:Key(token)
        if members[key] then
            if found and found ~= key then return nil, "ambiguous" end
            found = key
        end
    end
    return found
end

function A:BuildSnapshot(rows)
    local members, edges, invalid = {}, {}, {}
    for _, row in ipairs(rows) do members[self:Key(row.name)] = row.name end
    for _, row in ipairs(rows) do
        local key = self:Key(row.name)
        local main, reason = self:FindMain(row.note, members)
        if main and main ~= key then edges[key] = main end
        if reason then invalid[key] = true end
    end
    local automatic, resolved = {}, {}
    for key, name in pairs(members) do
        -- Resolve each edge once, including failed/cyclic paths. Long alt
        -- chains must not walk the same suffix again for every guild member.
        local current, visited, path, root = key, {}, {}
        while true do
            if resolved[current] ~= nil then root = resolved[current]; break end
            if visited[current] or invalid[current] then root = false; break end
            visited[current] = true; path[#path + 1] = current
            if not edges[current] then root = current; break end
            current = edges[current]
        end
        for _, node in ipairs(path) do resolved[node] = root end
        resolved[key] = root
        local main = root and members[root] or name
        local mainDisplay = self:DisplayName(main)
        automatic[key] = {name = name, main = mainDisplay}
    end
    -- Keep the public tables stable for other ElvUI modules holding a reference.
    clear(self.automatic)
    for key, entry in pairs(automatic) do self.automatic[key] = entry end
    self.rosterReady, self.rosterCount, self.status = true, #rows, "ready"
    self:RebuildAliases()
end

function A:ReadRoster()
    -- 3.3.5 roster enumeration can depend on the offline display filter.
    -- Include offline mains, then immediately restore the user's filter/selection.
    self.reading = true
    local offline, selection
    local ok, rows = pcall(function()
        offline = GetGuildRosterShowOffline()
        selection = GetGuildRosterSelection()
        if not offline then SetGuildRosterShowOffline(true) end
        local count = GetNumGuildMembers(true)
        if not count or count == 0 then return nil end
        local result = {}
        for i = 1, count do
            local name, _, _, _, _, _, _, note = GetGuildRosterInfo(i)
            if not name or name == "" then return nil end
            result[#result + 1] = {name = name, note = note}
        end
        return result
    end)
    local restored = true
    if not offline then restored = pcall(SetGuildRosterShowOffline, false) end
    if selection then pcall(SetGuildRosterSelection, selection) end
    self.reading = false
    if not ok or not restored then
        self.lastError = not ok and tostring(rows) or "Guildfilter restore failed"
        return nil, "roster-error"
    end
    return rows
end

local frame = CreateFrame("Frame")
A.frame = frame
local function currentGuild()
    if IsInGuild() then return GetGuildInfo("player") end
end

function A:Stop()
    self.pending = false
    self.readAt, self.requestAt, self.deadline = nil, nil, nil
    frame:SetScript("OnUpdate", nil)
end

function A:FailScan(status, err)
    self:Stop()
    self.status, self.lastError = status, err and tostring(err) or self.lastError
    self:Notify()
    if self.announce then
        say("A szkenneles veget ert: " .. status .. ". Megjelenitett aliasok: " .. self.count .. ". /palias refresh")
    end
end

function A:TryBuild(passive)
    if not self.pending and not passive then return end
    if not currentGuild() then self:SetStatus("waiting-for-guild"); return end
    if not CanViewOfficerNote() then
        if self.rosterReady then self:ClearAutomatic("no-officer-access")
        else self:SetStatus("no-officer-access") end
        return
    end
    local rows, reason = self:ReadRoster()
    if not rows then
        if reason then self:SetStatus(reason) end
        return
    end
    self.guild = currentGuild()
    self:Stop()
    local ok, err = pcall(self.BuildSnapshot, self, rows)
    if not ok then self:FailScan("scan-error", err); return end
    if self.announce then
        say(self.rosterCount .. " guildtag beolvasva, " .. self.count .. " alias betoltve (" .. self.manualCount .. " kezi).")
    end
end

local function update(_, elapsed)
    if not A.pending then return end
    local now = GetTime()
    -- Test the fixed deadline first; roster events never extend this deadline.
    if now >= A.deadline then
        local status = A.status
        if status == "loading" or status == "ready" then status = "roster-timeout" end
        A:FailScan(status)
        return
    end
    if A.readAt and now >= A.readAt then
        A.readAt = nil
        A:TryBuild()
    end
    if not A.pending then return end
    if now >= A.requestAt then
        A.requestAt = now + 5
        -- A throttled request may not cause a new event; read the local cache too.
        if not A.readAt then A.readAt = now + 1 end
        if IsInGuild() then
            local ok, err = pcall(GuildRoster)
            if not ok then A:FailScan("request-error", err) end
        end
    end
end

function A:Refresh(announce)
    self:Stop()
    local guild = currentGuild()
    if self.guild ~= guild then
        clear(self.automatic)
        self.rosterReady, self.rosterCount = false, 0
    end
    self.guild = guild
    self.suspended = false
    clear(self.hidden)
    self.announce, self.pending = announce, true
    self.status, self.lastError = "loading", nil
    self.requestAt, self.deadline = GetTime(), GetTime() + 30
    frame:SetScript("OnUpdate", update)
    -- Notify only after every scan flag is set. Keep the last successful data.
    self:RebuildAliases()
    update(frame, 0)
end

function A:CancelScan()
    self:Stop()
    self.suspended = true
    self.status = self.rosterReady and "ready" or "cancelled"
    self:Notify()
end

function A:ClearAll()
    self:Stop()
    self.suspended = true
    for key in pairs(self:Overrides()) do self.hidden[key] = true end
    self:Clear("cleared")
end

function A:RemoveAlias(name)
    if not self.records[name] then return end
    self.hidden[self:Key(name)] = true
    self:RebuildAliases()
end

function A:SetEnabled(value)
    self:Settings().enabled = not not value
    if not value then
        self:Stop()
        if self.status == "loading" then self.status = self.rosterReady and "ready" or "disabled" end
    elseif not self.rosterReady and not self.suspended and self.config.scanOnLogin then
        self:Refresh(false)
        return
    end
    self:Notify()
end

function E:RefreshPlayerAliases()
    A:Refresh(false)
end

local function start()
    if A.started then return end
    A.started = true
    local db = A:Settings()
    A.guild = currentGuild()
    A:Overrides()
    if db.enabled and db.scanOnLogin then
        A:Refresh(false)
    else
        A.suspended = not db.scanOnLogin
        A.status = db.enabled and "manual" or "disabled"
        A:RebuildAliases()
    end
end

frame:SetScript("OnEvent", function(_, event, unit)
    if event == "PLAYER_LOGIN" or event == "PLAYER_ENTERING_WORLD" then
        start()
        return
    end
    if not A.started or A.reading then return end
    if event == "PLAYER_GUILD_UPDATE" and unit and unit ~= "player" then return end
    local guild = currentGuild()
    if guild ~= A.guild then
        A:Stop()
        A.guild = guild
        A:ClearAutomatic(A.suspended and "cleared" or "disabled")
        if A:IsEnabled() and not A.suspended then A:Refresh(false) end
    end
    if A.rosterReady and not CanViewOfficerNote() then A:ClearAutomatic("no-officer-access") end
    if event == "GUILD_ROSTER_UPDATE" and A.pending then
        local due = GetTime() + 0.2
        -- Coalesce bursts without pushing the read farther into the future.
        A.readAt = math.min(A.readAt or due, due)
    elseif not A.pending and not A.rosterReady and A:IsEnabled() and not A.suspended
        and guild and CanViewOfficerNote() then
        -- Late data may recover an expired scan, without restarting its timers.
        A:TryBuild(true)
    end
end)
frame:RegisterEvent("PLAYER_LOGIN")
frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:RegisterEvent("PLAYER_GUILD_UPDATE")
frame:RegisterEvent("GUILD_ROSTER_UPDATE")

SLASH_ELVUIPLAYERALIAS1 = "/palias"
SlashCmdList.ELVUIPLAYERALIAS = function(input)
    local command, name = (input or ""):match("^%s*(%S*)%s*(.-)%s*$")
    command = lower(command)
    if command == "help" and A.OpenHelp then
        A.OpenHelp()
    elseif command == "refresh" then
        A:Refresh(true)
    elseif command == "cancel" then
        A:CancelScan()
        say(A.Translate("Scan stopped.","Szkenneles leallitva."))
    elseif command == "clear" then
        A:ClearAll()
        say(A.Translate("Alias list cleared. Use /palias refresh to load it again.","Aliaslista torolve. /palias refresh a visszatolteshez."))
    elseif command == "on" or command == "off" then
        A:SetEnabled(command == "on")
        say("PlayerAlias: " .. A.Translate(A:IsEnabled() and "Enabled" or "Disabled", A:IsEnabled() and "Bekapcsolva" or "Kikapcsolva"))
    elseif command == "lookup" and name ~= "" then
        say(name .. " -> " .. tostring(A:GetAlias(name)))
    else
        say(A.TextID("COMMAND_STATUS",A.StatusLabel and A.StatusLabel() or A.status,A.count))
        if A.uiError then say(A.Translate("ElvUI options refresh error: ","ElvUI-felulet frissitesi hiba: ") .. A.uiError) end
        if A.lastError then say(A.Translate("Last scan error: ","Legutobbi szkennelesi hiba: ") .. A.lastError) end
    end
end
