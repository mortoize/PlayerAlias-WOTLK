local addonName, A = ...
local E = A.E
if not E then return end
local CH = E:GetModule("Chat", true)
if not CH or type(CH.GetColoredName) ~= "function" then
    A.chatHook = false
    return
end

local playerEvents = {}
for _, name in ipairs({
    "WHISPER", "WHISPER_INFORM", "GUILD", "OFFICER", "PARTY", "PARTY_LEADER",
    "RAID", "RAID_LEADER", "RAID_WARNING", "BATTLEGROUND", "BATTLEGROUND_LEADER",
    "CHANNEL", "SAY", "YELL", "EMOTE", "TEXT_EMOTE", "AFK", "DND",
    "ACHIEVEMENT", "GUILD_ACHIEVEMENT",
}) do playerEvents["CHAT_MSG_" .. name] = true end

-- ElvUI 6.09 builds player hyperlinks and whisper targets from the original
-- message author, separately from GetColoredName's display-only return value.
-- Preserve the speaker's GUID so the original function keeps their class color.
local original = CH.GetColoredName
CH.GetColoredName = function(chat, event, message, author, ...)
    if type(author) == "string" and ElvUIPlayerAliasDB and ElvUIPlayerAliasDB.chat and playerEvents[event] then
        local display = A.ChatName and A:ChatName(author, select(10, ...)) or A:GetAlias(author)
        return original(chat, event, message, display, ...)
    end
    return original(chat, event, message, author, ...)
end
A.chatHook = true
