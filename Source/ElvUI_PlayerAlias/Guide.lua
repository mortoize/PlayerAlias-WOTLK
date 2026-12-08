-- Generated help index. Body strings are in the optional documentation addon.
local _,A=...
local L=A.Locale
_G["ElvUI_PlayerAlias_DocumentationLocale"]=L
L.guide={order={"start","resolution","access","fields","metrics","professions","manual","roster","architecture","commands"},locales={}}
L.guideDataAddon="ElvUI_PlayerAlias_Documentation"
L.guideState="not-ready"
A.Guide=L.guide
function L:EnsureGuide()
 if self.guideDataReady then self.guideState="ready";return true end
 if self.guideState=="loading"or self.guideState=="error"then return false end
 if InCombatLockdown and InCombatLockdown()then return false end
 self.guideState="loading"
 local ok,reason
 if LoadAddOn then
  local success,value,err=pcall(LoadAddOn,self.guideDataAddon)
  ok=success and value;reason=success and err or value
 end
 if ok and self.guideDataReady then self.guideState="ready";self.guideError=nil;return true end
 self.guideState="error";self.guideError=tostring(reason or"MISSING");return false
end
local function page(code,id,title)
 return setmetatable({title=title},{__index=function(t,key)
  if key~="text"then return end
  if not L:EnsureGuide()then
   return (L.TextID and L:TextID("HELP")or"Help")..": "..L.guideDataAddon.." ("..tostring(L.guideError or"combat")..")"
  end
  local selected=L.guideBodies[code]or{}
  local value=selected[id]or(L.guideBodies.enUS or{})[id]or""
  rawset(t,"text",value);return value
 end})
end
L.guide.locales["enUS"]={
 ["start"]=page("enUS","start","Purpose and first use"),
 ["resolution"]=page("enUS","resolution","Alias source order"),
 ["access"]=page("enUS","access","Guild permissions and GRM"),
 ["fields"]=page("enUS","fields","Choose chat name fields"),
 ["metrics"]=page("enUS","metrics","Score and spec sources"),
 ["professions"]=page("enUS","professions","Profession names and ranks"),
 ["manual"]=page("enUS","manual","Personal overrides"),
 ["roster"]=page("enUS","roster","Roster refresh and clearing"),
 ["architecture"]=page("enUS","architecture","Memory and ElvUI integration"),
 ["commands"]=page("enUS","commands","Commands and troubleshooting"),
}
L.guide.locales["huHU"]={
 ["start"]=page("huHU","start","Cél és első használat"),
 ["resolution"]=page("huHU","resolution","A névfeloldás sorrendje"),
 ["access"]=page("huHU","access","Guildjogosultságok és GRM"),
 ["fields"]=page("huHU","fields","A chatnév mezőinek beállítása"),
 ["metrics"]=page("huHU","metrics","A score és a spec forrása"),
 ["professions"]=page("huHU","professions","Szakmanevek és rangok"),
 ["manual"]=page("huHU","manual","Saját kézi aliasok"),
 ["roster"]=page("huHU","roster","Rosterfrissítés és törlés"),
 ["architecture"]=page("huHU","architecture","Memória és ElvUI-illesztés"),
 ["commands"]=page("huHU","commands","Parancsok és hibaelhárítás"),
}
L.guide.locales["deDE"]={
 ["start"]=page("deDE","start","Zweck und erster Einsatz"),
 ["resolution"]=page("deDE","resolution","Reihenfolge der Aliasquellen"),
 ["access"]=page("deDE","access","Gildenrechte und GRM"),
 ["fields"]=page("deDE","fields","Felder des Chatnamens wählen"),
 ["metrics"]=page("deDE","metrics","Quellen von Wertung und Spezialisierung"),
 ["professions"]=page("deDE","professions","Berufe und Fertigkeitsränge"),
 ["manual"]=page("deDE","manual","Persönliche Aliase"),
 ["roster"]=page("deDE","roster","Gildenliste aktualisieren und leeren"),
 ["architecture"]=page("deDE","architecture","Speicher und ElvUI-Anbindung"),
 ["commands"]=page("deDE","commands","Befehle und Fehlerbehebung"),
}
L.guide.locales["frFR"]={
 ["start"]=page("frFR","start","Objectif et première utilisation"),
 ["resolution"]=page("frFR","resolution","Ordre des sources d’alias"),
 ["access"]=page("frFR","access","Permissions de guilde et GRM"),
 ["fields"]=page("frFR","fields","Choisir les champs du nom"),
 ["metrics"]=page("frFR","metrics","Sources du score et de la spécialisation"),
 ["professions"]=page("frFR","professions","Métiers et rangs de compétence"),
 ["manual"]=page("frFR","manual","Alias personnels"),
 ["roster"]=page("frFR","roster","Actualiser et vider la liste"),
 ["architecture"]=page("frFR","architecture","Mémoire et intégration ElvUI"),
 ["commands"]=page("frFR","commands","Commandes et dépannage"),
}
L.guide.locales["esES"]={
 ["start"]=page("esES","start","Propósito y primer uso"),
 ["resolution"]=page("esES","resolution","Orden de las fuentes de alias"),
 ["access"]=page("esES","access","Permisos de hermandad y GRM"),
 ["fields"]=page("esES","fields","Elegir los campos del nombre"),
 ["metrics"]=page("esES","metrics","Fuentes de puntuación y especialización"),
 ["professions"]=page("esES","professions","Profesiones y rangos"),
 ["manual"]=page("esES","manual","Alias personales"),
 ["roster"]=page("esES","roster","Actualizar y vaciar la lista"),
 ["architecture"]=page("esES","architecture","Memoria e integración con ElvUI"),
 ["commands"]=page("esES","commands","Comandos y solución de problemas"),
}
L.guide.locales["esMX"]={
 ["start"]=page("esMX","start","Propósito y primer uso"),
 ["resolution"]=page("esMX","resolution","Orden de las fuentes de alias"),
 ["access"]=page("esMX","access","Permisos de hermandad y GRM"),
 ["fields"]=page("esMX","fields","Elegir los campos del nombre"),
 ["metrics"]=page("esMX","metrics","Fuentes de puntuación y especialización"),
 ["professions"]=page("esMX","professions","Profesiones y rangos"),
 ["manual"]=page("esMX","manual","Alias personales"),
 ["roster"]=page("esMX","roster","Actualizar y vaciar la lista"),
 ["architecture"]=page("esMX","architecture","Memoria e integración con ElvUI"),
 ["commands"]=page("esMX","commands","Comandos y solución de problemas"),
}
L.guide.locales["ruRU"]={
 ["start"]=page("ruRU","start","Назначение и первый запуск"),
 ["resolution"]=page("ruRU","resolution","Порядок источников псевдонима"),
 ["access"]=page("ruRU","access","Права гильдии и GRM"),
 ["fields"]=page("ruRU","fields","Поля имени в чате"),
 ["metrics"]=page("ruRU","metrics","Источники оценки и специализации"),
 ["professions"]=page("ruRU","professions","Профессии и уровни навыка"),
 ["manual"]=page("ruRU","manual","Личные псевдонимы"),
 ["roster"]=page("ruRU","roster","Обновление и очистка списка"),
 ["architecture"]=page("ruRU","architecture","Память и интеграция ElvUI"),
 ["commands"]=page("ruRU","commands","Команды и устранение неполадок"),
}
L.guide.locales["koKR"]={
 ["start"]=page("koKR","start","목적 및 처음 사용하기"),
 ["resolution"]=page("koKR","resolution","별칭 정보의 우선순위"),
 ["access"]=page("koKR","access","길드 권한 및 GRM"),
 ["fields"]=page("koKR","fields","대화 이름 표시 항목 선택"),
 ["metrics"]=page("koKR","metrics","점수와 특성 정보의 출처"),
 ["professions"]=page("koKR","professions","전문 기술 이름과 숙련도"),
 ["manual"]=page("koKR","manual","개인 별칭"),
 ["roster"]=page("koKR","roster","길드원 목록 갱신 및 비우기"),
 ["architecture"]=page("koKR","architecture","메모리와 ElvUI 연동"),
 ["commands"]=page("koKR","commands","명령어와 문제 해결"),
}
L.guide.locales["zhCN"]={
 ["start"]=page("zhCN","start","用途与首次使用"),
 ["resolution"]=page("zhCN","resolution","别名来源优先级"),
 ["access"]=page("zhCN","access","公会权限与GRM"),
 ["fields"]=page("zhCN","fields","选择聊天名称字段"),
 ["metrics"]=page("zhCN","metrics","评分与专精的数据来源"),
 ["professions"]=page("zhCN","professions","专业技能名称与等级"),
 ["manual"]=page("zhCN","manual","个人手动别名"),
 ["roster"]=page("zhCN","roster","刷新与清空公会名单"),
 ["architecture"]=page("zhCN","architecture","内存与ElvUI集成"),
 ["commands"]=page("zhCN","commands","命令与故障排除"),
}
L.guide.locales["zhTW"]={
 ["start"]=page("zhTW","start","用途與首次使用"),
 ["resolution"]=page("zhTW","resolution","別名來源優先順序"),
 ["access"]=page("zhTW","access","公會權限與GRM"),
 ["fields"]=page("zhTW","fields","選擇聊天名稱欄位"),
 ["metrics"]=page("zhTW","metrics","評分與專精的資料來源"),
 ["professions"]=page("zhTW","professions","專業技能名稱與等級"),
 ["manual"]=page("zhTW","manual","個人手動別名"),
 ["roster"]=page("zhTW","roster","重新整理與清空公會名單"),
 ["architecture"]=page("zhTW","architecture","記憶體與ElvUI整合"),
 ["commands"]=page("zhTW","commands","命令與疑難排解"),
}
