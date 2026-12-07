"""Optional local check using the actual original-WotLK ElvUI Registry/Dialog.

Requires the sibling AutoFlood UI fixture and a local ElvUI installation.
This verifies native Lua reader routes, not rendering or font glyph coverage.
"""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parent / 'Mortoizes_AutoFlood/Development'))
from harness import create_vm, CLIENT


def main() -> None:
    vm = create_vm(initialize=False)
    vm.execute('A={}')
    source = ROOT / 'Source/ElvUI_PlayerAlias'
    load = vm.eval('function(s)return assert(loadstring(s))("ElvUI_PlayerAlias",A)end')
    for line in (source / 'ElvUI_PlayerAlias.toc').read_text('utf-8-sig').splitlines():
        if line.strip() and not line.startswith('#'):
            load((source / line.strip()).read_text('utf-8-sig'))
    vm.execute((ROOT / 'Development/Fixtures/native_aceconfig.lua').read_text('utf-8'))
    paths = []
    for name in ['AceConfigRegistry', 'AceConfigDialog']:
        path = CLIENT / 'ElvUI_OptionsUI/Libraries/Ace3/AceConfig-3.0' / (name + '-3.0') / (name + '-3.0.lua')
        paths.append(path)
        vm.execute(path.read_text('utf-8-sig'))
    checks = vm.execute('''
        local E=ElvUI[1]
        E.Libs.AceConfigRegistry=HELP_REGISTRY;E.Libs.AceConfigDialog=HELP_DIALOG
        E.Options.args={};A:InsertOptions()
        HELP_REGISTRY:RegisterOptionsTable('ElvUI',E.Options)
        local frame=HELP_GUI:Create('Frame');HELP_DIALOG.OpenFrames.ElvUI=frame
        local function read(id,expected)
            HELP_LABELS={}
            local path={'playerAlias','offlineHelp'};if id then path[3]=id end
            HELP_DIALOG:FeedGroup('ElvUI',E.Options,HELP_GUI:Create('SimpleGroup'),frame,path)
            local found=0
            for _,label in ipairs(HELP_LABELS) do
                if label.kind=='Label' and label.text==expected then found=found+1 end
            end
            assert(found==1,'Native reader must emit exactly one complete body: '..tostring(id))
        end
        local count=0
        for _,language in ipairs({'enUS','huHU','deDE','frFR','esES','esMX','ruRU','koKR','zhCN','zhTW'}) do
            assert(A.SetLanguage(language))
            local pages=A.HelpPages()
            read(nil,pages[1].text);count=count+1
            for _,page in ipairs(pages) do read(page.id,page.text);count=count+1 end
        end
        return count
    ''')
    result = {'native_reader_routes': checks, 'native_files': {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in paths}, 'live_client_tested': False}
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
