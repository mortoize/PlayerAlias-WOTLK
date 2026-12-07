-- Shared native AceConfig test adapter, derived from AutoFlood test_config.py.

    function wipe(t) for k in pairs(t) do t[k]=nil end;return t end
    table.wipe=wipe
    function geterrorhandler() return function(message) error(message) end end
    NORMAL_FONT_COLOR={r=1,g=1,b=1};StaticPopupDialogs={};ACCEPT='Accept';CANCEL='Cancel'
    GameFontHighlightSmall=GameFontHighlight;GameFontHighlightLarge=GameFontHighlight
    HELP_WIDGETS={};HELP_LABELS={};local widget={};local function nop() end
    function widget:SetUserData(k,v) self.userdata[k]=v end
    function widget:GetUserData(k) return self.userdata[k] end
    function widget:GetUserDataTable() return self.userdata end
    function widget:SetCallback(k,v) self.callbacks[k]=v end
    function widget:AddChild(c) self.children[#self.children+1]=c end
    function widget:ReleaseChildren() self.children={} end
    function widget:SetText(t) self.text=t;HELP_LABELS[#HELP_LABELS+1]={kind=self.type,text=t} end
    function widget:SetTree(t) self.tree=t end
    function widget:SetStatusTable(s) self.status=s end
    function widget:SelectByValue(v) self.value=v;self.callbacks.OnGroupSelected(self,'OnGroupSelected',v) end
    function widget:SetTabs(t) self.tabs=t end
    function widget:SelectTab(v) self.callbacks.OnGroupSelected(self,'OnGroupSelected',v) end
    function widget:SetWidth(v) self.width=v end
    function widget:SetHeight(v) self.height=v end
    function widget:GetWidth() return self.width or 800 end
    function widget:GetHeight() return self.height or 600 end
    HELP_GUI={}
    function HELP_GUI:Create(kind)
      local f=setmetatable({type=kind,userdata={},callbacks={},children={},frame=CreateFrame('Frame'),content=CreateFrame('Frame'),text=CreateFrame('FontString')},{__index=function(_,k) return widget[k] or nop end})
      HELP_WIDGETS[#HELP_WIDGETS+1]=f;return f
    end
    function HELP_GUI:Release() end
    function HELP_GUI:GetWidgetVersion() return 999 end
    HELP_REGISTRY={RegisterCallback=nop};HELP_DIALOG={};local original=LibStub
    LibStub=setmetatable({NewLibrary=function(_,name) return name=='AceConfigRegistry-3.0-ElvUI' and HELP_REGISTRY or HELP_DIALOG end},{__call=function(_,name,...)
      if name=='AceGUI-3.0' then return HELP_GUI end
      if name=='AceConfigRegistry-3.0-ElvUI' then return HELP_REGISTRY end
      if name=='CallbackHandler-1.0' then return {New=function() return {Fire=nop} end} end
      return original(name,...)
    end})
    