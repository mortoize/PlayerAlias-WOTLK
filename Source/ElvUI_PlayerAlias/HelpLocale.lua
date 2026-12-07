local _,A=...
SlashCmdList = SlashCmdList or {}
SLASH_ELVUI_PLAYERALIASHELP1 = "/paliashelp"
SlashCmdList.ELVUI_PLAYERALIASHELP = function() A.OpenHelp() end

local english = {
    ["Az aktuális karakter neve mellett zárójelben jelenik meg a main neve: Fostos (Mortoize). A main nevét az Officer Note és a guildlista alapján keresi. A beállítások karakterenként mentődnek."] = "The main name can appear in parentheses beside the character name, for example Fostos (Mortoize). PlayerAlias can use GRM and readable Officer Notes. Display settings are per character.",
    ["A chat és a közös névlekérdezés ki/be kapcsolása. Az új üzenetekre azonnal érvényes."] = "Enable chat aliases and the shared alias lookup. This takes effect for newly displayed messages.",
    ["Csak a chat megjelenítését kapcsolja. Más ElvUI-kiegészítések továbbra is lekérhetik az aliasokat."] = "Toggle aliases in chat. Other ElvUI addons can still look up aliases.",
    ["Belépéskor és /reload után egyszer betölti a guildlistát. Kikapcsolva kézzel indítható az újraszkennelés."] = "Read the guild roster on login and reload. Turn off to rescan manually.",
    ["Újraolvassa a guildlistát. Legfeljebb 30 másodpercig vár; közben az előző lista használható marad. A kézi beállításokat megtartja."] = "Read the guild roster again. The previous list remains available while waiting up to 30 seconds. Manual overrides are preserved.",
    ["Kiüríti a megjelenített listát és leállítja a szkennelést. A mentett kézi beállításokat megőrzi; újraszkenneléskor vagy belépéskor visszakerülnek."] = "Clear displayed aliases and stop scanning. Saved manual overrides return on rescan or login.",
    ["Ideiglenesen elrejti a kijelölt kötést. Újraszkenneléskor visszakerülhet. A mentett kézi beállítást az Egyedi aliasok résznél lehet végleg törölni."] = "Temporarily hide the selected link. Delete a saved override under Manual aliases to remove it permanently.",
    ["A törlés csak a helyi aliaslistát érinti. Az Officer Note és a DKP-adatok változatlanok. A már megjelent chatüzenetek megtartják a korábbi nevüket."] = "Clear the local alias list. Existing chat lines keep their original display names.",
    ["A kézi beállítás elsőbbséget kap az Officer Note-tal szemben és megmarad újraszkennelés után. Csak nálad érvényes, ezen a WoW-accounton minden saját karakteren, realmenként külön. A beírt mainnév vagy becenév zárójelben jelenik meg."] = "Manual overrides take priority and survive rescans. They are personal and realm-specific across this account. The main name or nickname appears in parentheses.",
    ["Még nincs betöltve"] = "Not loaded",
    ["Guildlista betöltése..."] = "Loading guild roster...",
    ["Betöltve"] = "Loaded",
    ["Aliaslista törölve"] = "Alias list cleared",
    ["Kikapcsolva"] = "Disabled",
    ["Kézi szkennelésre vár"] = "Waiting for manual scan",
    ["Szkennelés leállítva"] = "Scan stopped",
    ["A guildlista lekérése hibát jelzett"] = "Guild roster request failed",
    ["Hiba az aliaslista feldolgozásakor"] = "Alias scan failed",
    ["Guildadatokra vár"] = "Waiting for guild data",
    ["Az Officer Note nem olvasható"] = "Officer Notes are unavailable",
    ["Hiba a guildlista olvasásakor"] = "Could not read guild roster",
    ["A guildlista nem érkezett meg időben"] = "Guild roster request timed out",
    ["PlayerAlias engedélyezése"] = "Enable PlayerAlias",
    ["Aliasok a chatben"] = "Aliases in chat",
    ["Chatnév mezői"] = "Chat name fields",
    ["Automatikus szkennelés belépéskor"] = "Scan automatically on login",
    ["Újraszkennelés"] = "Rescan",
    ["Szkennelés leállítása"] = "Stop scan",
    ["Összes alias törlése"] = "Clear displayed aliases",
    ["Betöltött aliasok"] = "Loaded aliases",
    ["Keresés karakterre vagy mainre"] = "Search character or main",
    ["Előző oldal"] = "Previous page",
    ["Következő oldal"] = "Next page",
    ["Karakter (main)"] = "Character (main)",
    ["Kijelölt alias törlése"] = "Remove selected alias",
    ["Egyedi aliasok / helyi mainfelülírás"] = "Manual aliases / local main override",
    ["Mentett kézi beállítás szerkesztése"] = "Edit saved manual alias",
    ["Aktuális karakter neve"] = "Character name",
    ["Main neve vagy saját alias"] = "Main name or nickname",
    ["Egyedi alias mentése"] = "Save manual alias",
    ["Mentett kézi beállítás törlése"] = "Delete saved manual alias",
    ["Main / becenév"] = "Main / nickname",
    ["Main feloldása a GRM-ből"] = "Resolve main through GRM",
    ["Spec a pontszám szerint"] = "Spec used for the score",
    ["Szakmák"] = "Professions",
    ["Mentett pontszám jelölése"] = "Mark cached scores",
    ["Nincs megjeleníthető alias a jelenlegi szűréssel."] = "No aliases match the filter.",
}

function A.L(text)
    return A.Translate(english[text] or text, text)
end

function A.LocalizeOptions(node)
    for _, key in ipairs({"name","desc"}) do
        local label = node[key]
        if type(label) == "string" and english[label] then
            node[key] = function() return A.L(label) end
        end
    end
    if node.args then
        for _, child in pairs(node.args) do A.LocalizeOptions(child) end
    end
end
