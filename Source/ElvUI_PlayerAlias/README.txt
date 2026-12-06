ElvUI_PlayerAlias 0.3.7-RC2 — 2026-12-03

RC2 release coordination; runtime behavior remains the validated predecessor behavior.
RC2 package; native client verification is separate. Previous dated notes follow.

ElvUI_PlayerAlias 0.3.5-RC5 — 2026-11-30

Beépített natív ElvUI súgó, egy kereső/nyelv/olvasó, arany szakaszok és saját fókuszos natív inputpool. A megjelenítés és szkennelés meglévő vezérlői címzett szakaszokba kerültek. Alias-, chat-, realm-, cache-, mentés- és dependency-szerződés változatlan; az RC4 gráfoptimalizálása megmarad.
Részletek: AUDIT-CONTINUATION-HU.md. Korábbi kiadási leírások alább történetiek.

Mortoize's PlayerAlias 0.3.5-RC4

0.3.5-RC4 (2026-11-30): Main/alt path memoization preserves manual aliases, cycles, ambiguity and realm behavior while avoiding repeated suffix walks. Runtime guide arrows use ASCII. See GENERAL-AUDIT-HU.md and ALIAS_RESOLUTION_RESULTS.json. Offline only; not deployed.

Mortoize's PlayerAlias 0.3.5-RC3

0.3.5-RC3 (2026-11-23): Empty or non-string chat authors pass through unchanged, without alias enrichment or cache writes. Fixes Display.lua:77 table index is nil.
Ures vagy nem szoveges chatfeladonal nincs nevkiegeszites es cache-iras. Lua 5.1 regresszio ellenorizve; jatekbeli proba meg szukseges.

Open the separate English/Hungarian guide with /palias help or /paliashelp.
A külön angol és magyar súgó a /palias help vagy /paliashelp paranccsal nyílik meg.

ElvUI PlayerAlias 0.2.0
WoTLK 3.3.5a (Interface 30300), ElvUI-WotLK 6.09

TELEPÍTÉS

1. Lépj ki a játékból.
2. A ZIP-ben található ElvUI_PlayerAlias mappát másold ide:
   World of Warcraft\Interface\AddOns\ElvUI_PlayerAlias
3. A karakterválasztó AddOns listájában engedélyezd az ElvUI PlayerAlias-t.
4. Belépés után nyisd meg: /ec -> PlayerAlias.

Frissítéskor a meglévő ElvUI_PlayerAlias mappa fájljait írd felül.
A korábbi ki/be kapcsolási és szkennelési beállítások megmaradnak.

VÁLTOZÁSOK A 0.2.0-BAN

- Az ElvUI saját AceConfig-kezelőjén keresztül frissül az állapot és a lista.
- Az eseménysorozatok nem tolják ki a feldolgozást vagy a 30 mp-es határt.
- Az időtúllépés és a hibás lekérés után a gomb ismét használható.
- Kézi leállítás; az előző sikeres lista újraszkennelés közben használható.
- Kereshető aliaslista, 20 soros lapozással és kézi/automatikus jelöléssel.
- Menthető egyedi aliasok és helyi mainfelülírás.

MŰKÖDÉS

Belépéskor és /reload után egyszer felépíti a memóriában az aliaslistát.
A guildlista megérkezésére vár; lassú válasznál néhányszor újra lekéri.
Ha a kliens a gyors ismételt lekérésre nem küld új eseményt, a helyi
guildlistát is kiolvassa. Legfeljebb 30 másodpercig vár; a határidőt
újabb guildesemény nem hosszabbítja meg. A korábbi sikeres lista a
szkennelés alatt, illetve sikertelen újraszkennelés után használható marad.
Az offline karakterek is szerepelnek a keresésben. A guildablak offline
szűrőjét és kijelölését a kiolvasás után visszaállítja.

Az Officer Note egészében keres guildben lévő karakternevet, teljes
szavakra illesztve. A számmal kitöltött DKP-mezőket kihagyja.
Például, ha Mortoize guildtag:

    Mortoize                  -> Mortoize
    N:590 B:610 Mortoize      -> Mortoize
    Main: Mortoize N:590      -> Mortoize
    N:590 B:610               -> eredeti karakternév

A MAIN szó a beszélgetésben helyettesítő név volt: az addon tényleges,
a rosterben megtalálható karakternevet keres, nem egy MAIN rangjelölőt.

Több különböző karaktertalálatnál, hibás vagy körbe mutató kötésnél az
eredeti név marad. Alt -> alt -> main láncot felold. Azonos nevű,
másik realmen játszó karakterre nem alkalmaz helyi aliast.

A chatben az aktuális karakter neve mellett zárójelben látszik a main:

    [Fostos (Mortoize)]: Sziasztok!

Main karakter vagy érvényes kötés hiányában csak az aktuális név látszik:

    [Mortoize]: Sziasztok!

Az egész név színe a beszélő karakter kasztszíne. A kattintás, whisper és
invite célja a valódi beszélő. Az üzenetek szövegében nem cserél neveket.

BEÁLLÍTÁSOK: /ec -> PlayerAlias

- PlayerAlias engedélyezése: a chat és a közös lekérdezés főkapcsolója.
- Aliasok a chatben: csak a chat megjelenítését kapcsolja.
- Automatikus szkennelés belépéskor: kikapcsolható; ekkor kézzel tölthető.
- Újraszkennelés: új guildlistát kér és az összes kötést újraépíti.
- Szkennelés leállítása: megszakítja a várakozást, megtartja a régi listát.
- Összes alias törlése: leállítja a betöltést és üríti a helyi listát.
- Kijelölt alias törlése: csak az adott alt kötését távolítja el.
- Állapot, aliasdarabszám, Officer Note jogosultság és chatillesztés.
- A beolvasott guildtagok száma és az aliasok száma külön látszik.
- Keresés karakterre/mainre és lapozható, tényleges szöveges aliaslista.

EGYEDI ALIAS / HELYI MAIN-FELÜLÍRÁS

/ec -> PlayerAlias -> Egyedi aliasok / helyi mainfelülírás

1. Aktuális karakter neve: Fostos
2. Main neve vagy saját alias: Mortoize (vagy például Laci)
3. Egyedi alias mentése.

A megjelenítés Fostos (Mortoize), illetve Fostos (Laci). Mentéskor azonnal
érvényesül, nincs szükség szkennelésre. A beírt alias lehet becenév vagy
olyan main neve is, amely nincs az aktuális guildben.

A kézi meghatározás elsőbbséget kap az Officer Note-ból olvasott kötés
felett, és újraszkennelés sem írja felül. A Mentett kézi beállítás
szerkesztése listából választható, módosítható és végleg törölhető.
Törlés után a betöltött automatikus kötés lép érvénybe, ha van.

Ezek a saját beállításaid, guildadatot nem módosítanak. Ugyanazon WoW-
account összes saját karakterén elérhetők, realmenként elkülönítve.
Guildtagság és Officer Note olvasási jogosultság nélkül is használhatók.
Az addon főkapcsolója és a chatkapcsoló a kézi aliasokra is érvényes.

A törlés a helyi, memóriában lévő listát érinti. Újraszkenneléskor vagy
a következő engedélyezett automatikus betöltéskor a note-ban még létező
kötés visszakerül. Az összes alias törlése után a normál guildesemények
nem töltik vissza maguktól a listát.
A mentett kézi beállításokat a cache törlése nem törli véglegesen.
Az újraszkennelés ismét alkalmazza őket; végleges eltávolításuk az
Egyedi aliasok külön törlőgombjával történik.

A beállítások karakterenként megmaradnak. Az aliaslistát minden belépés
után újra kell felépíteni. Játék közben nincs folyamatos szkennelés;
Officer Note módosítása után használd az Újraszkennelés gombot.

CHATPARANCSOK

    /palias                 állapot és parancssúgó
    /palias on              főkapcsoló be
    /palias off             főkapcsoló ki
    /palias refresh         újraszkennelés
    /palias cancel          szkennelés leállítása
    /palias clear           teljes helyi lista törlése
    /palias lookup Altnev   egy karakter feloldásának ellenőrzése

FELTÉTELEK ÉS ELSŐ JÁTÉKBELI PRÓBA

Az Officer Note tartalékforráshoz a bejelentkezett karakter olvasási joga
kell. A személyes aliasok és a GRM látható kapcsolatai e jog nélkül is
használhatók. A PlayerAlias a rostert és az elérhető kapcsolatokat olvassa.
Nem ír Officer Note-ot vagy DKP-adatot.

Az első próba során ellenőrizd egy ismert alttal:
1. /palias lookup Fostos -> Fostos (Mortoize) legyen az eredmény.
2. Egy friss guild/party/raid/whisper üzenetben Fostos (Mortoize) látszódjon.
3. A beszélő nevére kattintva az alt legyen a whisper célja.
4. A chatkapcsoló és a törlés az új üzenetekre azonnal hasson.
5. Újraszkennelés után a helyes alias ismét kerüljön vissza.

A már megjelent sorokat nem rajzolja újra. Az ElvUI mentett előzményeiben
a korábban mentett megjelenítési név is megmaradhat. Más chatátalakító,
amely ugyanezt az ElvUI-függvényt felülírja, további illesztést igényelhet.

ELLENŐRZÉS

Lua 5.1 alatt automatizáltan ellenőrizve: vegyes DKP-note, teljes nevek,
offline main, többértelmű note, lánc és körkötés, realmkezelés, belépéskori
várakozás, jogosultság, guildváltás, törlés, kapcsolók és a beállítási oldal
vezérlői. A játék kliensében és a tényleges ElvUI-felületen még nem tesztelt.
A tesztek a korábbi felületfrissítési hibát külön ElvUI- és normál
AceConfig-kezelővel reprodukálták. Ellenőrzött a 274 aliasos lista,
az események sűrű érkezése, a határidő, a megszakítás és a kézi mentés.

ELVUI-FEJLESZTŐI HASZNÁLAT

    local E = ElvUI[1]
    local alias = E:GetPlayerAlias("Altnev")
    local alias = E:GetPlayerAlias("Altnev", "Icecrown")

Az eredmény Altnev (Mainnev), ha létezik érvényes alt -> main kötés.
A közös E.PlayerAlias tábla is ugyanezt a megjelenítési formát tartalmazza.
Ismeretlen névnél vagy kikapcsolt főkapcsolónál az eredeti nevet adja.
Az E.PlayerAlias stabil, közös cache-tábla; a konfigurációt figyelembe vevő
megjelenítéshez a GetPlayerAlias lekérdezést használd. A cache kikapcsolt
állapotban is tartalmazhat korábbi kötéseket.

    E:RefreshPlayerAliases()
    E:RegisterPlayerAliasCallback(function(aliases, ready, enabled)
        -- Frissítsd a saját, aliast megjelenítő elemeidet.
    end)

A callback regisztráció nem hívja meg azonnal a függvényt. A kapott
aliases táblát olvasásra használd. A callbacket a megfelelő függvényreferenciával
az E:UnregisterPlayerAliasCallback(callback) hívással lehet eltávolítani.

Ebben a verzióban a chat van bekötve. A többi ElvUI-modul elérheti a közös
lekérdezést, de a saját névmegjelenítését külön kell ehhez hozzákapcsolni.

ILLLESZTÉSI REFERENCIÁK

ElvUI 6.09 megjelenítési név és eredeti player hyperlink elkülönítése:
https://github.com/ElvUI-WotLK/ElvUI/blob/6.09/ElvUI/Modules/Chat/Chat.lua

ElvUI 6.09 beállítási pluginregisztráció:
https://github.com/ElvUI-WotLK/ElvUI/blob/6.09/ElvUI/Libraries/LibElvUIPlugin-1.0/LibElvUIPlugin-1.0.lua

Az ElvUI saját AceConfigRegistry példányának használata:
https://github.com/ElvUI-WotLK/ElvUI/blob/master/ElvUI_OptionsUI/Core.lua

0.3.0-beta: GRM kapcsolat és választható chatmezők
A /ec → PlayerAlias → Chatnév mezői alatt külön kapcsolható a main/becenév,
a GearLensScore, a pontszámhoz tartozó spec, a szakmák és a mentett score jelölése.
A személyes alias után a GRM-kapcsolat következik, majd az Officer Note tartalék.
A GLScore és a szakmák a beszélő karakter adatai. Pontszámhoz GearLens 0.9.0
és InspectData 0.4.0, a GRM-kapcsolathoz a Mortoize's Guild Roster Manager 2.0 ajánlott.
Csak a már elérhető adatok látszanak. A chat nem kezdeményez inspectet és nem
számol pontot. A gyorsítótár legfeljebb 48 rövid megjelenítési kiegészítést tart.
