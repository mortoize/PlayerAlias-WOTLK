"""Compare current resolver with immutable RC3 on valid/invalid graphs and long chains."""
from pathlib import Path
import json
import random
import zipfile
from lupa.lua51 import LuaRuntime

REPO = Path(__file__).resolve().parents[1]
SOURCE = REPO / 'Source/ElvUI_PlayerAlias'
ARCHIVE = REPO.parent.parent / 'ElvUI_PlayerAlias/Package/ElvUI_PlayerAlias_v0.3.5_RC3.zip'


def runtime(source):
    vm = LuaRuntime(unpack_returned_tuples=True)
    vm.execute('''
        SlashCmdList={};ElvUI={{}};A={}
        function GetRealmName()return 'Realm' end
        function CreateFrame()return {RegisterEvent=function()end,SetScript=function()end}end
    ''')
    vm.eval('function(s)return assert(loadstring(s))("ElvUI_PlayerAlias",A)end')(source)
    return vm


def resolve(vm, rows, overrides=None):
    vm.globals().rows = vm.table_from([vm.table_from(r) for r in rows])
    vm.globals().overrides = vm.table_from(overrides or {})
    result, instructions = vm.execute('''
        ElvUIPlayerAliasOverridesDB={realms={realm={}}}
        A.hidden={}
        for name,alias in pairs(overrides)do
            A:Overrides()[A:Key(name)]={name=name,alias=alias}
        end
        local instructions=0
        debug.sethook(function()instructions=instructions+100 end,'',100)
        A:BuildSnapshot(rows)
        debug.sethook()
        local out={}
        for key,value in pairs(A.byKey)do out[key]=value end
        return out,instructions
    ''')
    return dict(result), instructions


def main():
    with zipfile.ZipFile(ARCHIVE) as z:
        old = runtime(z.read('ElvUI_PlayerAlias/Core.lua').decode('utf-8-sig'))
    new = runtime((SOURCE / 'Core.lua').read_text('utf-8-sig'))
    cases = [
        [{'name': 'Alpha', 'note': 'Main: Bravo'}, {'name': 'Bravo', 'note': 'N:100 B:200'}],
        [{'name': 'Alpha', 'note': 'Bravo'}, {'name': 'Bravo', 'note': 'Alpha'},
         {'name': 'Charlie', 'note': 'Alpha'}],
        [{'name': 'Alpha', 'note': 'Bravo Charlie'}, {'name': 'Bravo', 'note': ''},
         {'name': 'Charlie', 'note': 'Charlie'}, {'name': 'Delta', 'note': 'Alpha'}],
        [{'name': 'Alpha', 'note': 'Bravo-OtherRealm'}, {'name': 'Bravo', 'note': ''}],
    ]
    rng = random.Random(20261130)
    for _ in range(80):
        names = ['Member' + str(i) for i in range(120)]
        rows = []
        for name in names:
            choices = rng.choices(names, k=rng.choice([0, 1, 1, 1, 2]))
            rows.append({'name': name, 'note': 'N:123 B:456 Main: ' + ' '.join(choices)})
        cases.append(rows)
    checks = 0
    for rows in cases:
        for manual in [None, {rows[0]['name']: 'Personal nickname'}]:
            previous, _ = resolve(old, rows, manual)
            current, _ = resolve(new, rows, manual)
            assert current == previous
            checks += 1
    rows = [{'name': 'Member' + str(i), 'note': 'Member' + str(i + 1) if i < 749 else ''}
            for i in range(750)]
    previous, old_instructions = resolve(old, rows)
    current, new_instructions = resolve(new, rows)
    assert current == previous
    assert new_instructions * 10 < old_instructions
    result = {'passed': True, 'equivalence_cases': checks + 1, 'chain_members': len(rows),
              'released_instruction_estimate': old_instructions,
              'current_instruction_estimate': new_instructions,
              'instruction_reduction_percent': round(100 * (1 - new_instructions / old_instructions), 2),
              'measurement': 'Lua VM instruction samples every 100 instructions; not FPS or live timing',
              'runtime': 'Lua 5.1', 'live_client': False}
    (REPO / 'Development/ALIAS_RESOLUTION_RESULTS.json').write_text(
        json.dumps(result, indent=2) + '\n', encoding='utf-8')
    print(json.dumps(result))


if __name__ == '__main__':
    main()
