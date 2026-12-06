local _, A = ...
if not A then return end
local E = ElvUI[1]
local topics = {
    {id="start", en="Purpose and first use", hu="Cél és első használat", enText=[=[
PlayerAlias adds a main name or nickname and optional character information to new ElvUI chat lines. It helps recognize a person who switches characters. Install ElvUI_PlayerAlias beside ElvUI in Interface/AddOns. GRM, InspectData and GearLens are optional for aliases and provide extra data when available.

Open /ec -> PlayerAlias and enable PlayerAlias and Chat aliases. With Main name or nickname enabled, a line from Fostos might show Fostos (Mortoize). Fostos is still the speaker. Clicking the name, whispering or inviting acts on Fostos. The class color comes from the speaking character.

Try /palias lookup Fostos for a known alt, then look at a new message from that character. /palias help and /paliashelp open this embedded guide. English and Magyar change the module language. The chat display applies to new messages as they are rendered.
]=], huText=[=[
A PlayerAlias az új ElvUI chatsorokhoz mainnevet vagy becenevet, valamint választható karakteradatokat ad. Segít felismerni azt, aki másik karakterre vált. Az ElvUI_PlayerAlias külön mappába kerüljön az ElvUI mellett az Interface/AddOns alatt. A GRM, az InspectData és a GearLens opcionális, elérhetőség esetén további adatokat ad.

Az /ec -> PlayerAlias alatt engedélyezd a PlayerAliast és az Aliasok a chatben kapcsolót. A Main / becenév mezővel Fostos üzenete Fostos (Mortoize) néven jelenhet meg. Fostos marad a beszélő. A névre kattintás, whisper és meghívás Fostosra irányul. A kasztszín is a beszélő karakteré.

Egy ismert altnál próbáld a /palias lookup Fostos parancsot, majd nézz egy új üzenetet a karaktertől. A /palias help és a /paliashelp ezt a beépített útmutatót nyitja meg. A Nyelv választó az English és Magyar nyelv között vált. A chatben a változtatás az újonnan megjelenített üzenetekre hat.
]=]},
    {id="resolution", en="Alias source order", hu="A névfeloldás sorrendje", enText=[=[
Your saved manual override comes first. With GRM resolution enabled, a known GRM relationship comes next. This can be a synchronized link available to your character. If GRM knows the name should remain independent, PlayerAlias respects that decision instead of restoring an Officer Note alias.

When GRM has no answer, a readable Officer Note provides the fallback. The parser matches whole names against the guild roster, including offline members. For example, Main: Mortoize N:590 can resolve to Mortoize if that name exists in the roster. N:590 B:610 alone identifies no main.

A chain such as AltA -> AltB -> Main can resolve to Main. Two conflicting roster names or a cycle leave the original name. Lookups are realm-aware, so a same-named character on another realm cannot inherit the local alias.
]=], huText=[=[
Első a saját mentett kézi aliasod. Ha engedélyezed a GRM-feloldást, utána az ismert GRM-kapcsolat jön. Ez lehet a karaktered számára elérhető szinkronizált kapcsolat. Ha a GRM szerint a név önálló marad, a PlayerAlias tiszteletben tartja ezt a döntést, és nem állítja vissza az Officer Note aliasát.

Ha a GRM-nek nincs válasza, az olvasható Officer Note a tartalék forrás. A felismerő teljes neveket keres a guildlistában, az offline tagok között is. A Main: Mortoize N:590 például Mortoize-ra mutathat, ha a név szerepel a rosteren. Az N:590 B:610 önmagában nem nevez meg maint.

Az AltA -> AltB -> Main lánc Mainre oldható fel. Két eltérő rosternév vagy körkötés esetén az eredeti név marad. A feloldás figyelembe veszi a realmet, így egy másik realm azonos nevű karaktere nem örökli a helyi aliast.
]=]},
    {id="access", en="Guild permissions and GRM", hu="Guildjogosultságok és GRM", enText=[=[
Direct Officer Note lookup needs the logged-in character's native read permission. A regular member can still use personal overrides and public GRM relationships. If the only evidence is a protected Officer Note, a permitted GRM user must record or publish the link before a reader can receive it through GRM.

PlayerAlias reads the resolved GRM relation. It does not require the underlying protected note to reach the reader. For example, a member can see Fostos (Mortoize) after GRM synchronization while Officer Note access still shows unavailable in PlayerAlias settings.

The addon changes local name presentation only. It does not write a Guild Note, Officer Note or DKP balance, and has no separate alias synchronization. Edit shared person relationships in GRM and edit personal nicknames here.
]=], huText=[=[
Az Officer Note közvetlen olvasásához a bejelentkezett karakter natív olvasási joga kell. Normál tag használhat saját kézi aliasokat és nyilvános GRM-kapcsolatokat. Ha az egyetlen forrás védett Officer Note, egy jogosult GRM-felhasználónak rögzítenie vagy megosztania kell a kapcsolatot, hogy az olvasó szinkronból megkaphassa.

A PlayerAlias a feloldott GRM-kapcsolatot olvassa. Ehhez a védett forrásnote nem kerül az olvasóhoz. Egy tag például GRM-szinkron után láthatja a Fostos (Mortoize) nevet akkor is, ha a PlayerAlias beállításainál az Officer Note olvasása nem elérhető.

Az addon helyben módosítja a név megjelenítését. Nem ír Guild Note-ot, Officer Note-ot vagy DKP-egyenleget, és nincs külön alias-szinkronja. A közös személykapcsolatot a GRM-ben, a saját becenevet itt szerkeszd.
]=]},
    {id="fields", en="Choose chat name fields", hu="A chatnév mezőinek beállítása", enText=[=[
Under Chat name fields, enable any combination of main/nickname, GearLensScore, spec and professions. GRM resolution controls the relationship source. The cached score marker is a separate display choice. On a fresh character profile, the main field and GRM resolution are enabled. Score, spec and professions are opt-in. You can turn off the main field and keep character data, or show the main only.

For example, Fostos (Mortoize) · MM · GL ~5200 · JC 450 could appear with all fields enabled. Mortoize is the related main. MM, GL ~5200 and JC 450 are Fostos's own data. Turning off the main field removes only (Mortoize). Unavailable fields are omitted without placeholder text.

The main PlayerAlias switch also controls the shared alias lookup for other ElvUI addons. The chat-only switch controls display in chat. Existing lines keep their rendered names, including lines restored from chat history.
]=], huText=[=[
A Chatnév mezői alatt tetszőleges kombinációban bekapcsolható a main vagy becenév, a GearLensScore, a spec és a szakmák. A GRM-feloldás a kapcsolat forrását szabályozza. A mentett score jelölése külön megjelenítési opció. Új karakterbeállításnál a main mező és a GRM-feloldás aktív. A score, a spec és a szakmák külön bekapcsolhatók. Kikapcsolhatod a maint a karakteradatok megtartásával, vagy mutathatod csak a maint.

Minden mezővel például Fostos (Mortoize) · MM · GL ~5200 · JC 450 jelenhet meg. Mortoize a kapcsolt main. Az MM, a GL ~5200 és a JC 450 Fostos saját adata. A main mező kikapcsolása csak a (Mortoize) részt veszi ki. A hiányzó mezők helykitöltő szöveg nélkül kimaradnak.

A PlayerAlias főkapcsolója a más ElvUI-addonoknak adott közös aliaslekérdezést is szabályozza. A külön chatkapcsoló a chat megjelenítését vezérli. A már megjelenített sorok megtartják a nevüket, az előzményből visszatöltöttek is.
]=]},
    {id="metrics", en="Score and spec sources", hu="A score és a spec forrása", enText=[=[
GearLens calculates GearLensScore, and InspectData stores eligible results. The displayed spec is the profile of that stored score. A valid GUID and usable metric are needed for these two fields. When GearLens is loaded, PlayerAlias checks that the score uses its current formula version.

If enabled, GL ~5200 marks a cached score. GL 5200 can display without the cache marker when the result is current-session data or the marker is disabled. The tilde in PlayerAlias specifically concerns cache freshness. GearLens uses its own estimate markings on its panels.

This lookup never starts an inspect or calculates score because of a chat message. To fill a missing score, enable GearLens and InspectData, inspect the reachable speaking character and allow the score to calculate. Read the next new message from that character.
]=], huText=[=[
A GearLens számolja a GearLensScore-t, az InspectData tárolja a menthető eredményt. A kiírt spec ennek a tárolt pontnak a profilja. A két mezőhöz érvényes GUID és használható metrika kell. Ha a GearLens be van töltve, a PlayerAlias ellenőrzi a score képletverzióját.

A GL ~5200 bekapcsolt jelölés mellett mentett score-t mutat. A GL 5200 hullámjel nélkül jelenhet meg aktuális munkamenetben olvasott adatnál vagy kikapcsolt jelölésnél. A PlayerAlias hullámjele a cache frissességére vonatkozik. A GearLens saját felületén külön becslésjelöléseket használ.

A chatüzenet miatti lekérdezés nem indít inspectet és nem számol pontot. Hiányzó score-hoz engedélyezd a GearLenst és az InspectDatát, inspecteld az elérhető beszélő karaktert, és várd meg a számítást. Ezután a karakter következő új üzenetét nézd.
]=]},
    {id="professions", en="Profession names and ranks", hu="Szakmanevek és rangok", enText=[=[
When InspectData has a known profession map for the speaking character, PlayerAlias displays its positive ranks. For example, a confirmed Jewelcrafting report can appear as JC 450. An explicitly empty report means the provider supplied no applicable ranks, so the profession suffix stays empty.

When the report is missing, the GRM reader may provide profession names, if available. A GRM note with JC can supply the name even when the actual rank is unknown. This information applies to the speaking character, including when an alias displays another character's name.

Inspecting someone does not reveal their profession skill ranks. For a missing field, verify the profession toggle and the data source. Chat display does not request a new report or assign ranks based on a profession name.
]=], huText=[=[
Ha az InspectData ismeri a beszélő karakter szakmarangjait, a PlayerAlias a pozitív rangokat jeleníti meg. Igazolt Jewelcrafting jelentésből például JC 450 látszhat. A kifejezetten üres jelentés szerint a szolgáltató nem adott alkalmazható rangot, így a szakmamező kimarad.

Ha nincs szakmajelentés, a GRM olvasói felülete adhat elérhető szakmaneveket. Egy JC-t tartalmazó GRM-note-ból látszhat a szakma akkor is, ha a rang ismeretlen. Ezek a beszélő karakter adatai akkor is, amikor az alias egy másik karakter nevét mutatja.

Másik karakter inspectje nem adja vissza a szakmarangjait. Hiányzó mezőnél ellenőrizd a szakmakapcsolót és az adatforrást. A chatmegjelenítés nem kér új jelentést, és szakmanévből nem talál ki rangot.
]=]},
    {id="manual", en="Personal overrides", hu="Saját kézi aliasok", enText=[=[
Open /ec -> PlayerAlias -> Manual aliases. Enter Fostos as the current character and Mortoize or a nickname such as Laci as the label, then save. The next line can show Fostos (Laci) immediately. The nickname need not be a guild member, and no Officer Note permission is required.

A manual override takes priority over both GRM and Officer Notes and survives a rescan. Overrides are personal and shared by this account's characters on the same realm. Chat and scan settings are saved per character.

Select a saved override to edit or delete it permanently. After deletion an available guild relationship can take over. Clearing the loaded list or removing a displayed row only hides it temporarily. The saved override remains in Manual aliases and can return on rescan.
]=], huText=[=[
Nyisd meg az /ec -> PlayerAlias -> Egyedi aliasok részt. Írd be Fostost aktuális karakterként, Mortoize-t vagy egy becenevet, például Lacit címkeként, majd mentsd el. A következő sorban rögtön megjelenhet a Fostos (Laci) név. A becenévnek nem kell guildtagot jelölnie, és Officer Note-jog sem kell hozzá.

A kézi alias elsőbbséget élvez a GRM-mel és az Officer Note-tal szemben, újraszkennelés után is. A mentett alias személyes, és az account azonos realmen lévő karakterei között közös. A chat- és szkennelésbeállítások karakterenként mentődnek.

Válassz mentett aliast a szerkesztéshez vagy végleges törléshez. Törlése után az elérhető guildkapcsolat kerülhet a helyére. A betöltött lista ürítése vagy egy megjelenített sor eltávolítása csak átmenetileg rejti el. A mentett alias az Egyedi aliasoknál marad, és újraszkenneléskor visszakerülhet.
]=]},
    {id="roster", en="Roster refresh and clearing", hu="Rosterfrissítés és törlés", enText=[=[
Scan on login builds the Officer Note fallback list after login or /reload. Turn it off to refresh manually. Rescan asks for the native roster, includes offline members and can wait up to 30 seconds. It keeps the previous successful list while waiting. Cancel stops the scan and keeps that list.

Loaded aliases can be searched by character or main. The list distinguishes personal overrides and scanned aliases. GRM lookups can resolve on demand even if a relation is absent from this list. Use /palias lookup Name to check the effective alias.

Clear all stops the scan and clears the displayed aliases. It keeps saved overrides and guild data. Removing one displayed alias hides that relation until refresh. Use Rescan to rebuild after clearing or after an Officer Note changes. The scan does not continuously poll the native roster.
]=], huText=[=[
A belépéskori szkennelés belépés vagy /reload után felépíti az Officer Note tartaléklistát. Kapcsold ki, ha kézzel szeretnél frissíteni. Az Újraszkennelés lekéri a natív rostert, az offline tagokkal együtt, és legfeljebb 30 másodpercig várhat. Várakozás közben megtartja az előző sikeres listát. A leállítás megszakítja a szkennelést, és megőrzi ezt a listát.

A betöltött aliasoknál karakterre és mainre is kereshetsz. A lista megkülönbözteti a kézi és a beolvasott aliasokat. A GRM igény szerint feloldhat olyan kapcsolatot is, amely nem látszik ebben a listában. A tényleges aliast a /palias lookup Név paranccsal nézd meg.

Az Összes alias törlése leállítja a szkennelést és üríti a megjelenített aliasokat. A mentett kézi aliasok és a guildadatok megmaradnak. Egy sor eltávolítása frissítésig rejti el a kapcsolatot. Törlés vagy Officer Note-változás után az Újraszkennelés építi újra a listát. A szkennelés nem figyeli folyamatosan a natív rostert.
]=]},
    {id="architecture", en="Memory and ElvUI integration", hu="Memória és ElvUI-illesztés", enText=[=[
PlayerAlias changes the display name passed to ElvUI Chat while preserving the original player target and GUID. It does not replace names in message text. The addon does not store a second gear database or compute scores.

The short-lived suffix cache holds at most 48 entries for up to two seconds each. At most eight cache-miss lookups run per second. A busy chat can therefore show just the name on some lines. Relevant InspectData updates and roster changes can invalidate cached suffixes. The Officer Note alias list is separate and is built in memory.

Other ElvUI addons can use ElvUI[1]:GetPlayerAlias(name, realm) for the resolved name, or register a callback with RegisterPlayerAliasCallback. These APIs provide the alias, while the chat suffix fields are a separate display feature. The addon README lists the integration details.
]=], huText=[=[
A PlayerAlias az ElvUI Chatnek átadott megjelenítési nevet módosítja, az eredeti játékoscélpontot és GUID-ot megőrzi. Az üzenet szövegében nem cserél neveket. Nem tart második gearadatbázist, és nem számol pontszámot.

A rövid ideig élő utótag-cache legfeljebb 48 bejegyzést tart, egyenként legfeljebb két másodpercig. Másodpercenként legfeljebb nyolc cache nélküli lekérdezés fut. Forgalmas chatben ezért egyes sorok csak a nevet mutatják. Releváns InspectData-frissítés és rosterváltozás érvénytelenítheti az utótagot. Az Officer Note aliaslistája ettől külön, memóriában épül fel.

Más ElvUI-addon az ElvUI[1]:GetPlayerAlias(name, realm) hívással kérheti le a feloldott nevet, a RegisterPlayerAliasCallback hívással pedig értesítést kérhet. Ezek a felületek az aliast adják, a chat utótagmezői külön megjelenítési funkciót alkotnak. Az illesztési részletek az addon README fájljában vannak.
]=]},
    {id="commands", en="Commands and troubleshooting", hu="Parancsok és hibaelhárítás", enText=[=[
/palias shows status. /palias on and /palias off toggle the addon. /palias refresh rescans the guild roster, /palias cancel stops waiting and /palias clear clears the displayed list. /palias lookup Name shows the effective alias. /palias help or /paliashelp opens this window.

No alias. Verify the main field and the chat switch. Check the effective alias with /palias lookup Name, including the realm. Confirm the GRM relationship is visible to your character, or check native Officer Note access and rescan. Test with a fresh message. Use a personal override when you want a local nickname.

No score or profession. Check the individual field, and verify the speaking character has a usable InspectData metric or a profession source. The displayed main's gear does not fill the speaker's fields.

Lookup works but chat stays unchanged. Check Chat integration in the options and confirm ElvUI Chat is active. Another chat addon can override the same display function.
]=], huText=[=[
A /palias állapotot mutat. A /palias on és a /palias off kapcsolja az addont. A /palias refresh újraolvassa a guildlistát, a /palias cancel megszakítja a várakozást, a /palias clear üríti a megjelenített listát. A /palias lookup Név megmutatja a tényleges aliast. A /palias help vagy a /paliashelp megnyitja ezt az ablakot.

Hiányzik az alias. Nézd meg a main mezőt és a chatkapcsolót. Ellenőrizd a tényleges nevet a /palias lookup Név paranccsal, a realmet is figyelembe véve. Nézd meg, látható-e a GRM-kapcsolat, vagy ellenőrizd a natív Officer Note-jogot és szkennelj újra. Új üzenettel próbáld. Helyi becenévhez ments saját aliast.

Hiányzik a score vagy a szakma. Ellenőrizd a mező kapcsolóját és a beszélő karakter használható InspectData-metrikáját vagy szakmaforrását. A megjelenített main gearje nem tölti ki a beszélő mezőit.

A lookup működik, a chat mégsem változik. Nézd meg a beállítások Chatillesztés sorát, és ellenőrizd, hogy az ElvUI Chat aktív. Más chataddon felülírhatja ugyanazt a megjelenítési függvényt.
]=]},
}

function A.GetLanguage()
    local language = ElvUI_PlayerAliasLanguage
    if language == "hu" or language == "en" then return language end
    return "hu"
end

function A.Translate(english, hungarian)
    if A.GetLanguage() == "hu" then return hungarian end
    return english
end

A.HelpTitle = "Mortoize's PlayerAlias"

function A.SetLanguage(value)
    if value ~= "en" and value ~= "hu" then return end
    ElvUI_PlayerAliasLanguage = value
    local registry=E.Libs and E.Libs.AceConfigRegistry
    if registry then registry:NotifyChange("ElvUI") end
end

function A.HelpPages()
    local pages = {}
    for index,topic in ipairs(topics) do
        pages[index] = {id=topic.id or index, title=A.Translate(topic.en,topic.hu),
            text=A.Translate(topic.enText,topic.huText)}
    end
    return pages
end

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
