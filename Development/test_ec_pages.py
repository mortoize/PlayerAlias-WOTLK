"""Actual PlayerAlias pages, paged selection and native AceGUI widget lifetime."""
from pathlib import Path
import importlib.util,os,unittest
import test_localization as fixture
from test_ec_navigation import CORE,core
ROOT=Path(__file__).resolve().parents[1]

class AliasPages(unittest.TestCase):
 def test_actual_six_pages_are_scrollable_and_rebuild_has_no_implicit_selection(self):
  for engine in [core.Lua51,core.LuaJIT]:
   fixture.LuaRuntime=engine
   v=fixture.runtime('huHU',complete=True)
   v.execute('''
    A:InsertOptions();local root=ElvUI[1].Options.args.playerAlias
    for _,key in ipairs({'general','display','scan','manage','custom','offlineHelp'})do assert(not root.args[key].inline)end
    local options=root.args.manage.args
    A.records={};A.sources={}
    for i=1,45 do local key=string.format('Character%02d',i);A.automatic[A:Key(key)]={name=key,main='Main'}end
    A:RebuildAliases()
    local function count(t)local n=0;for _ in pairs(t)do n=n+1 end;return n end
    assert(count(options.alias.values())==20 and options.alias.get()==nil and options.remove.disabled())
    options.alias.set(nil,'Character01');assert(options.alias.get()=='Character01'and not options.remove.disabled())
    A:InsertOptions();options=ElvUI[1].Options.args.playerAlias.args.manage.args
    assert(options.alias.get()=='Character01')
    options.next.func();assert(options.alias.get()==nil and count(options.alias.values())==20 and options.remove.disabled())
    options.alias.set(nil,'Character01');assert(options.alias.get()==nil)
    options.alias.set(nil,'Character21');assert(options.alias.get()=='Character21')
    options.search.set(nil,'Character45');assert(count(options.alias.values())==1 and options.alias.get()==nil)
    options.alias.set(nil,'Character45');options.remove.func();assert(A.records.Character45==nil and A.records.Character01=='Main')
    actualRoot=ElvUI[1].Options.args.playerAlias
   ''')
   # Rehost the actual product table in the current core reader boundary.
   actual=v.globals().actualRoot
   v.execute((CORE/'Development/Fixtures/options_reader.lua').read_text('utf-8-sig'))
   v.execute('''
    local original=GUI.Create
    function GUI:Create(kind)
     local widget=original(self,kind)
     widget.text={GetWidth=function()return 100 end,SetFontObject=function()end}
     return widget
    end
   ''')
   for n in ['AceConfigRegistry','AceConfigDialog']:
    v.execute((CORE/f'ElvUI_Libraries/Core/Ace3/AceConfig-3.0/{n}-3.0/{n}-3.0.lua').read_text('utf-8-sig'))
   for n in ['Base','OptionsNavigation']:v.execute((CORE/f'ElvUI/Core/Mortoize/{n}.lua').read_text('utf-8-sig'))
   v.globals().actualRoot=actual
   v.execute('''
    E.Options.args.playerAlias=actualRoot;REG:RegisterOptionsTable('ElvUI',E.Options)
    for _,key in ipairs({'general','display','scan','manage','custom','offlineHelp'})do
     assert(E.Mortoize:SelectOptionsPath('playerAlias',key));RenderOptions()
     assert(Created('TreeGroup','playerAlias')and Created('ScrollFrame'))
    end
   ''')

 def test_actual_widget_pool_callbacks_disable_and_foreign_tooltip_ownership(self):
  spec=importlib.util.spec_from_file_location('playeralias_native_widgets',CORE/'Development/own_widgets.py')
  native=importlib.util.module_from_spec(spec);spec.loader.exec_module(native)
  for engine in [core.Lua51,core.LuaJIT]:
   v=native.load(engine)
   v.execute('''
    local methods=getmetatable(UIParent).__index
    -- AceGUI clears Lua .width/.height metadata on release; native frame
    -- dimensions persist independently. Keep that distinction in this host.
    function methods:SetWidth(value)self.physicalWidth=value;self.width=value end
    function methods:SetHeight(value)self.physicalHeight=value;self.height=value end
    function methods:GetWidth()return self.physicalWidth or self.width or 300 end
    function methods:GetHeight()return self.physicalHeight or self.height or 100 end
    function methods:LockHighlight()self.locked=true end;function methods:UnlockHighlight()self.locked=false end
    function methods:GetOwner()return self.owner end;function methods:SetOwner(owner)self.owner=owner end
    A.records={First='Main',Second='Other'};A.sources={First='manual'}
    function A:DisplayName(key)return key end;function A.Translate(en,hu)return hu or en end
   ''')
   v.execute((ROOT/'Source/ElvUI_PlayerAlias/AliasList.lua').read_text('utf-8-sig'),'ElvUI_PlayerAlias',v.globals().A)
   v.execute('''
    local kind=A:AliasListControl();local widget=GUI:Create(kind)
    widget:SetWidth(600);widget:SetList({First='First (Main)',Second='Second (Other)'})
    widget:SetValue('Second');assert(widget.rows[2].locked and not widget.rows[1].locked)
    local selected;widget:SetCallback('OnValueChanged',function(_,_,key)selected=key end)
    widget:SetDisabled(true);widget.rows[1]:GetScript('OnClick')(widget.rows[1]);assert(selected==nil)
    widget:SetDisabled(false);widget.rows[1]:GetScript('OnClick')(widget.rows[1]);assert(selected=='First')
    for _,header in ipairs(widget.headers)do header.GetStringHeight=function()return 38 end end
    widget:Reflow();assert(widget.rowHeight==42 and widget.rows[1]:GetHeight()==42)
    assert(widget.rows[1].labels[1]:GetHeight()==38)
    widget:SetList({Second='Second (Other)'});assert(#widget.order==1 and not widget.rows[2]:IsShown())
    local foreign=CreateFrame('Frame');GameTooltip:SetOwner(foreign);GameTooltip:Show()
    GUI:Release(widget);assert(GameTooltip:IsShown()and GameTooltip:GetOwner()==foreign)
    local reused=GUI:Create(kind);assert(reused==widget and reused.value==nil and #reused.order==0)
    reused:SetList({First='First (Main)'});GameTooltip:SetOwner(reused.rows[1]);GameTooltip:Show()
    GUI:Release(reused);assert(not GameTooltip:IsShown())
   ''')

if __name__=='__main__':unittest.main()
