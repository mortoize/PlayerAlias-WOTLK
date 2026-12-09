local addonName, A = ...
local E = A.E
if not E then return end

local statusNames = {
    ["not-loaded"] = "Még nincs betöltve",
    loading = "Guildlista betöltése...",
    ready = "Betöltve",
    cleared = "Aliaslista törölve",
    disabled = "Kikapcsolva",
    manual = "Kézi szkennelésre vár",
    cancelled = "Szkennelés leállítva",
    ["request-error"] = "A guildlista lekérése hibát jelzett",
    ["scan-error"] = "Hiba az aliaslista feldolgozásakor",
    ["waiting-for-guild"] = "Guildadatokra vár",
    ["no-officer-access"] = "Az Officer Note nem olvasható",
    ["roster-error"] = "Hiba a guildlista olvasásakor",
    ["roster-timeout"] = "A guildlista nem érkezett meg időben",
}
local selected
local filter, page, pageSize = "", 1, 20
local editName, editAlias, editFeedback, manualSelected = "", "", "", nil
local lower = strlower or string.lower

function A.StatusLabel()
    return A.L(statusNames[A.status] or A.status)
end

function A:RefreshOptions()
    if not (E.Options and E.Options.args and E.Options.args.playerAlias) then return end
    -- ElvUI has a separate AceConfig registry; another addon's registry cannot
    -- redraw its controls, even when both registries exist in the same client.
    local registry = E.Libs and E.Libs.AceConfigRegistry
        or (LibStub and LibStub("AceConfigRegistry-3.0-ElvUI", true))
    if registry then registry:NotifyChange("ElvUI") end
end

local function filteredNames()
    local names = {}
    local search = lower(filter)
    for name, main in pairs(A.records) do
        if search == "" or lower(name .. " " .. main):find(search, 1, true) then names[#names + 1] = name end
    end
    table.sort(names, function(a, b) return lower(a) < lower(b) end)
    return names
end

local function aliasValues()
    local values = {}
    local names = filteredNames()
    for _, name in ipairs(names) do values[name] = A:DisplayName(name) .. " (" .. A.records[name] .. ")" end
    if not selected or not values[selected] then selected = names[1] end
    return values
end

local function listText()
    local names = filteredNames()
    local pages = math.max(1, math.ceil(#names / pageSize))
    page = math.max(1, math.min(page, pages))
    if #names == 0 then return A.L("Nincs megjeleníthető alias a jelenlegi szűréssel.") end
    local lines = {A.TextID("RESULTS_PAGE",#names,page,pages)}
    for i = (page - 1) * pageSize + 1, math.min(page * pageSize, #names) do
        local name = names[i]
        lines[#lines + 1] = A:DisplayName(name) .. " (" .. A.records[name] .. ")"
            .. (A.sources[name] == "manual" and A.TextID("MANUAL_MARKER") or "")
    end
    return table.concat(lines, "\n")
end

local function manualValues()
    local values = {}
    for key, entry in pairs(A:Overrides()) do
        if type(entry) == "table" and type(entry.name) == "string" and type(entry.alias) == "string" then
            values[key] = entry.name .. " (" .. entry.alias .. ")"
        end
    end
    return values
end

function A:InsertOptions()
    E.Options.args.playerAlias = {
        type = "group", name = "|cff76b8e7Mortoize's|r |cffd7b56dPlayerAlias|r", order = 95,
        args = {
            intro = {
                type = "description", order = 1,
                name = "Az aktuális karakter neve mellett zárójelben jelenik meg a main neve: Fostos (Mortoize). A main nevét az Officer Note és a guildlista alapján keresi. A beállítások karakterenként mentődnek.",
            },
            enabled = {
                type = "toggle", order = 2, name = "PlayerAlias engedélyezése",
                desc = "A chat és a közös névlekérdezés ki/be kapcsolása. Az új üzenetekre azonnal érvényes.",
                get = function() return A:Settings().enabled end,
                set = function(_, value) A:SetEnabled(value) end,
            },
            chat = {
                type = "toggle", order = 3, name = "Aliasok a chatben",
                desc = "Csak a chat megjelenítését kapcsolja. Más ElvUI-kiegészítések továbbra is lekérhetik az aliasokat.",
                disabled = function() return not A:IsEnabled() end,
                get = function() return A:Settings().chat end,
                set = function(_, value) A:Settings().chat = value; A:Notify() end,
            },
            display = {
                type = "group", name = "Chatnév mezői", inline = true, order = 3.5,
                args = A.DisplayOptions and A:DisplayOptions() or {},
            },
            scanOnLogin = {
                type = "toggle", order = 4, width = "full", name = "Automatikus szkennelés belépéskor",
                desc = "Belépéskor és /reload után egyszer betölti a guildlistát. Kikapcsolva kézzel indítható az újraszkennelés.",
                get = function() return A:Settings().scanOnLogin end,
                set = function(_, value) A:Settings().scanOnLogin = value end,
            },
            status = {
                type = "description", order = 5, fontSize = "medium",
                name = function()
                    local state = A:IsEnabled() and (A.L(statusNames[A.status] or A.status)) or A.L("Kikapcsolva")
                    return "\n" .. A.Translate("Status: ","Állapot: ") .. state .. "\n" .. A.Translate("Alt aliases: ","Alt aliasok: ") .. A.count
                        .. A.TextID("SOURCE_COUNTS",A.automaticCount,A.manualCount)
                        .. "\n" .. A.Translate("Guild members read: ","Beolvasott guildtagok: ") .. A.rosterCount
                        .. "\n" .. A.Translate("Officer Note access: ","Officer Note olvasása: ") .. (CanViewOfficerNote() and A.Translate("allowed","engedélyezett") or A.Translate("unavailable","nem elérhető"))
                        .. "\n" .. A.Translate("Chat integration: ","Chatillesztés: ") .. (A.chatHook and A.Translate("available","elérhető") or A.Translate("not found","nem található")) .. "\n"
                end,
            },
            refresh = {
                type = "execute", order = 6, name = "Újraszkennelés",
                desc = "Újraolvassa a guildlistát. Legfeljebb 30 másodpercig vár; közben az előző lista használható marad. A kézi beállításokat megtartja.",
                disabled = function() return A.pending end,
                func = function() A:Refresh(true) end,
            },
            cancel = {
                type = "execute", order = 6.5, name = "Szkennelés leállítása",
                disabled = function() return not A.pending end,
                func = function() A:CancelScan() end,
            },
            clear = {
                type = "execute", order = 7, name = "Összes alias törlése",
                desc = "Kiüríti a megjelenített listát és leállítja a szkennelést. A mentett kézi beállításokat megőrzi; újraszkenneléskor vagy belépéskor visszakerülnek.",
                func = function() selected = nil; A:ClearAll() end,
            },
            manage = {
                type = "group", order = 8, inline = true, name = "Betöltött aliasok",
                args = {
                    search = {
                        type = "input", order = 0, name = "Keresés karakterre vagy mainre", width = "full",
                        get = function() return filter end,
                        set = function(_, value) filter = value; page = 1; selected = nil end,
                    },
                    list = {type = "description", order = 0.1, name = listText, width = "full"},
                    previous = {
                        type = "execute", order = 0.2, name = "Előző oldal",
                        disabled = function() return page <= 1 end,
                        func = function() page = math.max(1, page - 1) end,
                    },
                    next = {
                        type = "execute", order = 0.3, name = "Következő oldal",
                        disabled = function() return page * pageSize >= #filteredNames() end,
                        func = function() page = page + 1 end,
                    },
                    alias = {
                        type = "select", order = 1, name = "Karakter (main)", width = "double",
                        values = aliasValues,
                        get = function() aliasValues(); return selected end,
                        set = function(_, value) selected = value end,
                    },
                    remove = {
                        type = "execute", order = 2, name = "Kijelölt alias törlése",
                        desc = "Ideiglenesen elrejti a kijelölt kötést. Újraszkenneléskor visszakerülhet. A mentett kézi beállítást az Egyedi aliasok résznél lehet végleg törölni.",
                        disabled = function() return not (selected and A.records[selected]) end,
                        func = function() A:RemoveAlias(selected); selected = nil end,
                    },
                    info = {
                        type = "description", order = 3,
                        name = "A törlés csak a helyi aliaslistát érinti. Az Officer Note és a DKP-adatok változatlanok. A már megjelent chatüzenetek megtartják a korábbi nevüket.",
                    },
                },
            },
            custom = {
                type = "group", order = 9, inline = true, name = "Egyedi aliasok / helyi mainfelülírás",
                args = {
                    info = {
                        type = "description", order = 1,
                        name = "A kézi beállítás elsőbbséget kap az Officer Note-tal szemben és megmarad újraszkennelés után. Csak nálad érvényes, ezen a WoW-accounton minden saját karakteren, realmenként külön. A beírt mainnév vagy becenév zárójelben jelenik meg.",
                    },
                    existing = {
                        type = "select", order = 2, name = "Mentett kézi beállítás szerkesztése", width = "double",
                        values = manualValues,
                        get = function() return manualSelected and A:Overrides()[manualSelected] and manualSelected or nil end,
                        set = function(_, value)
                            local entry = A:Overrides()[value]
                            manualSelected, editName, editAlias, editFeedback = value, entry.name, entry.alias, ""
                        end,
                    },
                    name = {
                        type = "input", order = 3, name = "Aktuális karakter neve", width = "full",
                        get = function() return editName end,
                        set = function(_, value) editName = value end,
                    },
                    alias = {
                        type = "input", order = 4, name = "Main neve vagy saját alias", width = "full",
                        get = function() return editAlias end,
                        set = function(_, value) editAlias = value end,
                    },
                    save = {
                        type = "execute", order = 5, name = "Egyedi alias mentése",
                        func = function()
                            local ok, message = A:SetOverride(editName, editAlias)
                            if ok then
                                manualSelected = A:Key(editName:match("^%s*(.-)%s*$"))
                                editFeedback = A.TextID("SAVED_ALIAS",tostring(A:GetAlias(editName:match("^%s*(.-)%s*$"))))
                            else editFeedback = message end
                            A:RefreshOptions()
                        end,
                    },
                    remove = {
                        type = "execute", order = 6, name = "Mentett kézi beállítás törlése",
                        disabled = function() return not (manualSelected and A:Overrides()[manualSelected]) end,
                        func = function()
                            local entry = A:Overrides()[manualSelected]
                            if entry then A:RemoveOverride(entry.name) end
                            manualSelected, editName, editAlias = nil, "", ""
                            editFeedback = A.TextID("MANUAL_DELETED")
                            A:RefreshOptions()
                        end,
                    },
                    feedback = {type = "description", order = 7, name = function() return editFeedback end},
                },
            },
        },
    }
    E.Options.args.playerAlias.args.offlineHelp = A.BuildHelpOptions()
    local root=E.Options.args.playerAlias
    local function group(key,en,hu,order,keys)
        local values={};for _,id in ipairs(keys) do values[id]=root.args[id];root.args[id]=nil end
        root.args[key]=A.ConfigSection(function() return A.Translate(en,hu) end,order,values)
    end
    group("general","Display","Megjelenítés",0,{"intro","enabled","chat"})
    group("scan","Guild scan and status","Guildszkennelés és állapot",4,{"scanOnLogin","status","refresh","cancel","clear"})
    A.LocalizeOptions(E.Options.args.playerAlias)
    A:DecorateConfiguration(E.Options.args.playerAlias)
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
    local plugin = LibStub and LibStub("LibElvUIPlugin-1.0", true)
    if plugin then plugin:RegisterPlugin(addonName, function() A:InsertOptions() end) end
end)

-- Shared guide navigation remains optional; PlayerAlias keeps its own reader.
_G.ElvUI_PlayerAlias_DocumentationLocale=A.Locale
A.Locale.SetSelection=function(_,value)return A.SetLanguage(value)end
local guides=_G.MortoizeDocumentation or{addons={}}
_G.MortoizeDocumentation=guides
guides.addons.ElvUI_PlayerAlias={OpenHelp=function(_,topic)return A.OpenHelp(topic)end,SetSelection=function(_,v)if InCombatLockdown and InCombatLockdown()then return false end;return A.SetLanguage(v)end,Selection=function()return A.GetSelection()end}
