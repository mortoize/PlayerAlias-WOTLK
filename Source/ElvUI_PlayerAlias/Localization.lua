-- Addon-local localization; original WoW 3.3.5a / Lua 5.1. MIT.
-- No shared locale globals, network access, timers or SavedVariables ownership.
local L={catalogs={},englishIndex={},missing={},supported={
 enUS=true,deDE=true,frFR=true,esES=true,esMX=true,ruRU=true,koKR=true,zhCN=true,zhTW=true,huHU=true}}
L.order={"auto","enUS","deDE","frFR","esES","esMX","ruRU","koKR","zhCN","zhTW","huHU"}
local aliases={en="enUS",EN="enUS",enGB="enUS",hu="huHU",HU="huHU"}
local localeNames={
["enUS"]={["enUS"]="English",["huHU"]="Hungarian",["deDE"]="German",["frFR"]="French",["esES"]="Spanish (Spain)",["esMX"]="Spanish (Latin America)",["ruRU"]="Russian",["koKR"]="Korean",["zhCN"]="Chinese (Simplified)",["zhTW"]="Chinese (Traditional)"},
["huHU"]={["enUS"]="Angol",["huHU"]="Magyar",["deDE"]="Német",["frFR"]="Francia",["esES"]="Spanyol (Spanyolország)",["esMX"]="Spanyol (Latin-Amerika)",["ruRU"]="Orosz",["koKR"]="Koreai",["zhCN"]="Kínai (egyszerűsített)",["zhTW"]="Kínai (hagyományos)"},
["deDE"]={["enUS"]="Englisch",["huHU"]="Ungarisch",["deDE"]="Deutsch",["frFR"]="Französisch",["esES"]="Spanisch (Spanien)",["esMX"]="Spanisch (Lateinamerika)",["ruRU"]="Russisch",["koKR"]="Koreanisch",["zhCN"]="Chinesisch (vereinfacht)",["zhTW"]="Chinesisch (traditionell)"},
["frFR"]={["enUS"]="Anglais",["huHU"]="Hongrois",["deDE"]="Allemand",["frFR"]="Français",["esES"]="Espagnol (Espagne)",["esMX"]="Espagnol (Amérique latine)",["ruRU"]="Russe",["koKR"]="Coréen",["zhCN"]="Chinois (simplifié)",["zhTW"]="Chinois (traditionnel)"},
["esES"]={["enUS"]="Inglés",["huHU"]="Húngaro",["deDE"]="Alemán",["frFR"]="Francés",["esES"]="Español (España)",["esMX"]="Español (Latinoamérica)",["ruRU"]="Ruso",["koKR"]="Coreano",["zhCN"]="Chino (simplificado)",["zhTW"]="Chino (tradicional)"},
["esMX"]={["enUS"]="Inglés",["huHU"]="Húngaro",["deDE"]="Alemán",["frFR"]="Francés",["esES"]="Español (España)",["esMX"]="Español (Latinoamérica)",["ruRU"]="Ruso",["koKR"]="Coreano",["zhCN"]="Chino (simplificado)",["zhTW"]="Chino (tradicional)"},
["ruRU"]={["enUS"]="Английский",["huHU"]="Венгерский",["deDE"]="Немецкий",["frFR"]="Французский",["esES"]="Испанский (Испания)",["esMX"]="Испанский (Латинская Америка)",["ruRU"]="Русский",["koKR"]="Корейский",["zhCN"]="Китайский (упрощённый)",["zhTW"]="Китайский (традиционный)"},
["koKR"]={["enUS"]="영어",["huHU"]="헝가리어",["deDE"]="독일어",["frFR"]="프랑스어",["esES"]="스페인어 (스페인)",["esMX"]="스페인어 (라틴아메리카)",["ruRU"]="러시아어",["koKR"]="한국어",["zhCN"]="중국어 (간체)",["zhTW"]="중국어 (번체)"},
["zhCN"]={["enUS"]="英语",["huHU"]="匈牙利语",["deDE"]="德语",["frFR"]="法语",["esES"]="西班牙语 (西班牙)",["esMX"]="西班牙语 (拉丁美洲)",["ruRU"]="俄语",["koKR"]="韩语",["zhCN"]="简体中文",["zhTW"]="繁体中文"},
["zhTW"]={["enUS"]="英文",["huHU"]="匈牙利文",["deDE"]="德文",["frFR"]="法文",["esES"]="西班牙文 (西班牙)",["esMX"]="西班牙文 (拉丁美洲)",["ruRU"]="俄文",["koKR"]="韓文",["zhCN"]="簡體中文",["zhTW"]="繁體中文"},
}
local addonTitles={["Mortoize's ElvUI_CarboniteRevisited"]=true,["Mortoize's MortoizeStabilityMonitor"]=true,["Mortoize's Mortoizes_RaidCooldowns"]=true,["Mortoize's Mortoizes_WhisperHelper"]=true,["Mortoize MortoizeStabilityMonitor"]=true,["Mortoize ElvUI_CarboniteRevisited"]=true,["Mortoize Mortoizes_WhisperHelper"]=true,["Mortoize Mortoizes_RaidCooldowns"]=true,["Mortoize's Mortoizes_RaidHelper"]=true,["Mortoize's Guild Roster Manager"]=true,["Mortoize's Mortoizes_RaidFails"]=true,["Mortoize's Mortoizes_AutoFlood"]=true,["Mortoize's Carbonite Revisited"]=true,["Mortoize Guild Roster Manager"]=true,["Mortoize's Mortoizes_Auctions"]=true,["Mortoize's GuildRosterManager"]=true,["Mortoize Mortoizes_RaidHelper"]=true,["Mortoize's ElvUI_PlayerAlias"]=true,["Mortoize's ElvUI_InspectData"]=true,["Mortoize Mortoizes_RaidFails"]=true,["Mortoize Carbonite Revisited"]=true,["Mortoize's Stability Monitor"]=true,["Mortoize Mortoizes_AutoFlood"]=true,["Mortoize GuildRosterManager"]=true,["Mortoize's StabilityMonitor"]=true,["Mortoize Mortoizes_Auctions"]=true,["Mortoize's DataStore-WOTLK"]=true,["Mortoize ElvUI_InspectData"]=true,["Mortoize Stability Monitor"]=true,["Mortoize ElvUI_PlayerAlias"]=true,["Mortoize StabilityMonitor"]=true,["Mortoize's Raid Cooldowns"]=true,["Mortoize's ElvUI_GearLens"]=true,["Mortoize's DeathRoll Mate"]=true,["Mortoize's Whisper Helper"]=true,["Mortoize's ElvUI_GuildDKP"]=true,["Mortoize DataStore-WOTLK"]=true,["Mortoize's RaidCooldowns"]=true,["MortoizeStabilityMonitor"]=true,["Mortoize's WhisperHelper"]=true,["ElvUI_CarboniteRevisited"]=true,["Mortoize's DeathRollMate"]=true,["Mortoize Raid Cooldowns"]=true,["Mortoize ElvUI_GuildDKP"]=true,["Mortoize ElvUI_GearLens"]=true,["Mortoize Whisper Helper"]=true,["Mortoize's Role UI Sync"]=true,["Mortoize DeathRoll Mate"]=true,["Mortoize's Inspect Data"]=true,["Mortoizes_RaidCooldowns"]=true,["Mortoize's Player Alias"]=true,["Mortoizes_WhisperHelper"]=true,["Mortoize's PlayerAlias"]=true,["Mortoize's Raid Helper"]=true,["Mortoize RaidCooldowns"]=true,["Mortoize's InspectData"]=true,["Mortoize DeathRollMate"]=true,["Mortoize WhisperHelper"]=true,["Mortoize's RoleUISync"]=true,["Mortoize Player Alias"]=true,["Mortoize's RaidHelper"]=true,["Mortoize Role UI Sync"]=true,["Mortoize Inspect Data"]=true,["Mortoize's Raid Fails"]=true,["Mortoize's Auto Flood"]=true,["Mortoize PlayerAlias"]=true,["Mortoizes_RaidHelper"]=true,["Mortoize Raid Helper"]=true,["Mortoize's RaidFails"]=true,["Mortoize's ElvUI_GRM"]=true,["Mortoize's DataStore"]=true,["Mortoize's Carbonite"]=true,["Guild Roster Manager"]=true,["Mortoize InspectData"]=true,["Mortoize's AutoFlood"]=true,["Mortoize's Auctions"]=true,["Carbonite Revisited"]=true,["Mortoize RoleUISync"]=true,["Mortoizes_AutoFlood"]=true,["Mortoize's GuildDKP"]=true,["Mortoize's GearLens"]=true,["Mortoize Auto Flood"]=true,["Mortoize Raid Fails"]=true,["Mortoizes_RaidFails"]=true,["Mortoize RaidHelper"]=true,["GuildRosterManager"]=true,["Mortoize RaidFails"]=true,["Mortoizes_Auctions"]=true,["Mortoize Carbonite"]=true,["Mortoize AutoFlood"]=true,["Mortoize DataStore"]=true,["Mortoize ElvUI_GRM"]=true,["Mortoize GearLens"]=true,["Mortoize GuildDKP"]=true,["Stability Monitor"]=true,["ElvUI_InspectData"]=true,["ElvUI_PlayerAlias"]=true,["Mortoize Auctions"]=true,["StabilityMonitor"]=true,["DataStore-WOTLK"]=true,["ElvUI_GuildDKP"]=true,["DeathRoll Mate"]=true,["Mortoize's GRM"]=true,["Raid Cooldowns"]=true,["ElvUI_GearLens"]=true,["Whisper Helper"]=true,["RaidCooldowns"]=true,["WhisperHelper"]=true,["DeathRollMate"]=true,["Player Alias"]=true,["Mortoize GRM"]=true,["Inspect Data"]=true,["Role UI Sync"]=true,["PlayerAlias"]=true,["Raid Helper"]=true,["InspectData"]=true,["Auto Flood"]=true,["RaidHelper"]=true,["RoleUISync"]=true,["Raid Fails"]=true,["RaidFails"]=true,["DataStore"]=true,["Carbonite"]=true,["AutoFlood"]=true,["ElvUI_GRM"]=true,["GuildDKP"]=true,["GearLens"]=true,["Auctions"]=true,["GRM"]=true}
-- Names use the selected UI language, not scripts absent from its font.
-- Locale IDs stay ASCII and selectable even with an unsuitable profile font.
function L:LocaleName(code)
 local names=localeNames[self:Language()]or localeNames.enUS
 return names[code]or localeNames.enUS[code]or tostring(code)
end
function L:IsAddonTitle(value)
 if type(value)~="string"then return false end
 local text=value:gsub("|c%x%x%x%x%x%x%x%x",""):gsub("|r","")
 text=text:gsub("^ElvUI%s+",""):gsub("%s+$","")
 text=text:gsub("%s*|%s*$",""):gsub("%s*·%s*v$",""):gsub("%s+v$",""):gsub("%s+$","")
 return addonTitles[text]or false
end
function L:Normalize(value,allowAuto)
 value=aliases[value] or value
 if value=="auto" and allowAuto then return value end
 if self.supported[value] then return value end
end
function L:Resolve(selection)
 selection=self:Normalize(selection,true) or "auto"
 if selection~="auto" then return selection end
 return self:Normalize(GetLocale and GetLocale() or "enUS") or "enUS"
end
function L:Selection()
 return self:Normalize(self.getSelection and self.getSelection(),true) or "auto"
end
function L:Language() return self:Resolve(self:Selection()) end
function L:TextID(key,language,...)
 language=self:Resolve(language or self:Selection())
 local catalog=self.catalogs[language] or {}
 local english=self.catalogs.enUS or {}
 local value=catalog[key]
 if self:IsAddonTitle(english[key])then value=english[key]end
 if type(value)~="string" or value=="" then
  value=english[key]
  if language~="enUS" then self.missing[language]=self.missing[language] or {};self.missing[language][key]=true end
 end
 if type(value)~="string" then return tostring(key or "") end
 if select("#",...)==0 then return value end
 local ok,result=pcall(string.format,value,...)
 if ok then return result end
 local fallback=english[key]
 if fallback and fallback~=value then
  ok,result=pcall(string.format,fallback,...);if ok then return result end
 end
 return value
end
-- Compatibility bridge for existing English/Hungarian call sites. Message IDs
-- and all translations live in the generated catalog; user text is never scanned.
function L:Text(english,hungarian,language)
 if self:IsAddonTitle(english)then return english end
 if self:Resolve(language or self:Selection())=="huHU"and self.hungarianGameTerms and self.hungarianGameTerms[english]then return english end
 local key=self.englishIndex[english]
 if key then return self:TextID(key,language) end
 if self:Resolve(language or self:Selection())=="huHU" and type(hungarian)=="string" then return hungarian end
 return english
end
function L:Values()
 local values={}
 for code in pairs(self.supported)do
  local name=self:LocaleName(code)
  values[code]=name:sub(-1)==")"and(name:sub(1,-2)..", "..code..")")or(name.." ("..code..")")
 end
 local native=self:Resolve("auto")
 values.auto=self:TextID("LANGUAGE_AUTO").." ("..self:LocaleName(native)..", "..native..")"
 return values
end
local folded={}
local function characters(s)
 local result={};for c in s:gmatch("[%z\1-\127\194-\244][\128-\191]*") do result[#result+1]=c end;return result
end
local function map(from,to)
 local a,b=characters(from),characters(to)
 for i,c in ipairs(a) do folded[c]=b[i] end
end
map("ÁÀÂÄÃÅĀĂĄáàâäãåāăą","aaaaaaaaaaaaaaaaaa")
map("ÉÈÊËĒĖĘéèêëēėę","eeeeeeeeeeeeee")
map("ÍÌÎÏĪíìîïī","iiiiiiiiii")
map("ÓÒÔÖÕŐŌóòôöõőō","oooooooooooooo")
map("ÚÙÛÜŰŪúùûüűū","uuuuuuuuuuuu")
map("ÇĆČçćč","cccccc");map("ÑŃñń","nnnn");map("ÝŸýÿ","yyyy")
map("АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ","абвгдеёжзийклмнопрстуфхцчшщъыьэюя")
folded["ß"]="ss"
function L:Fold(value)
 local result=tostring(value or ""):gsub("[%z\1-\127\194-\244][\128-\191]*",function(c)
  if folded[c] then return folded[c] end
  local byte=c:byte()
  if #c==1 and byte>=65 and byte<=90 then return string.char(byte+32) end
  return c
 end)
 return result
end
function L:Contains(value,query) return self:Fold(value):find(self:Fold(query),1,true)~=nil end
local _,A=...
A.Locale=L
L.getSelection=function() return ElvUI_PlayerAliasLanguage end
ElvUI_PlayerAliasLanguage=L:Normalize(ElvUI_PlayerAliasLanguage,true) or "auto"
function A.GetSelection() return L:Selection() end
function A.GetLanguage() return L:Language() end
function A.Translate(en,hu) return L:Text(en,hu) end
function A.TextID(key,...) return L:TextID(key,nil,...) end
function A.SetLanguage(value)
 value=L:Normalize(value,true);if not value then return false end
 ElvUI_PlayerAliasLanguage=value
 if A.RefreshOptions then A:RefreshOptions() end
 return true
end
function A.HelpPages(metadataOnly)
 local pages={};local language=L:Language()
 for _,id in ipairs(A.Guide.order) do
  local p=A.Guide.locales[language][id] or A.Guide.locales.enUS[id]
  pages[#pages+1]={id=id,title=p.title,text=not metadataOnly and p.text or nil}
 end
 return pages
end

-- Exact game terms are static UI vocabulary, never a user-text filter.
L.hungarianGameTerms=L.hungarianGameTerms or{}
for _,term in ipairs({"Agility","Alt","Armor Penetration","Armor penetration","Attack power","Block","Block rating","Block value","Buff","Build","Class","Cooldown","Critical strike rating","DPS","Debuff","Defense","Defense rating","Dodge","Dodge rating","Dungeon","Enchant","Expertise","Expertise rating","Glyph","Guild","Guild Note","Haste","Haste rating","Healer","Hit","Hit rating","Intellect","Loot","Main","Mana / 5 sec","Melee","Officer","Officer Note","Parry","Parry rating","Party","Premade","Quest","Raid","Ranged","Resilience","Spec","Spell","Spell power","Spellbook","Spirit","Stamina","Strength","Talent","Tank","agility","alt","armor penetration","attack power","block","block rating","block value","buff","build","class","cooldown","critical strike rating","debuff","defense","defense rating","dodge","dodge rating","dps","dungeon","enchant","expertise","expertise rating","glyph","guild","guild note","haste","haste rating","healer","hit","hit rating","intellect","loot","main","mana / 5 sec","melee","officer","officer note","parry","parry rating","party","premade","quest","raid","ranged","resilience","spec","spell","spell power","spellbook","spirit","stamina","strength","talent","tank"})do L.hungarianGameTerms[term]=true end
