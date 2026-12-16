"""Locale/guide behavior in the shipped Lua 5.1 files; no live WoW access."""
from __future__ import annotations

import json
import tempfile
import unittest
from pathlib import Path

from lupa.lua51 import LuaRuntime
from localization import compile_files

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'Source/ElvUI_PlayerAlias'
LOCALES = ['enUS', 'huHU', 'deDE', 'frFR', 'esES', 'esMX', 'ruRU', 'koKR', 'zhCN', 'zhTW']
CHAPTERS = ['start', 'resolution', 'access', 'fields', 'metrics', 'professions', 'manual', 'roster', 'architecture', 'commands']


def runtime(client: str = 'enUS', selection: str | None = None, complete: bool = False) -> LuaRuntime:
    vm = LuaRuntime(unpack_returned_tuples=True)
    vm.execute('''
        A={};SlashCmdList={};frames={};printed={};combat=false
        ElvUI={{Options={type="group",name="ElvUI",args={}},Libs={}}}
        local E=ElvUI[1]
        function E:GetModule() return nil end
        function LibStub() return nil end
        function GetLocale() return clientLocale end
        nativeGetLocale=GetLocale
        function GetRealmName()return "Realm" end
        function GetTime()return 100 end
        function CanViewOfficerNote()return false end
        function InCombatLockdown()return combat end
        DEFAULT_CHAT_FRAME={AddMessage=function(_,text)printed[#printed+1]=text end}
        function CreateFrame()
            local f={events={},scripts={}}
            function f:RegisterEvent(event)self.events[event]=true end
            function f:SetScript(kind,callback)self.scripts[kind]=callback end
            frames[#frames+1]=f;return f
        end
        function E:MortoizeOpenOptions()
            self.toggleCount=(self.toggleCount or 0)+1
            self.Libs.AceConfigDialog={OpenFrames={ElvUI={}},SelectGroup=function(_,...)E.lastGroup={...}end}
        end
        E.Libs.AceConfigRegistry={NotifyChange=function()E.notifications=(E.notifications or 0)+1 end}
    ''')
    vm.globals().clientLocale = client
    vm.globals().ElvUI_PlayerAliasLanguage = selection
    load = vm.eval('function(s)return assert(loadstring(s))("ElvUI_PlayerAlias",A)end')
    def load_documentation(name):
        vm.execute('documentationLoads=(documentationLoads or 0)+1')
        path=SOURCE.parent/str(name)/'GuideData.lua'
        if not path.is_file():return False,'MISSING'
        vm.execute(path.read_text('utf-8-sig'));return True
    vm.globals().LoadAddOn=load_documentation
    names = ['Localization.lua', 'Messages.lua', 'Guide.lua']
    if complete:
        names = [s.strip() for s in (SOURCE / 'ElvUI_PlayerAlias.toc').read_text('utf-8-sig').splitlines() if s.strip() and not s.startswith('#')]
    for name in names:
        load((SOURCE / name).read_text('utf-8-sig'))
    return vm


class LocalizationTests(unittest.TestCase):
    def test_auto_follows_native_client_but_manual_choice_is_retained(self):
        vm = runtime('deDE')
        a = vm.globals().A
        self.assertEqual(('auto', 'deDE'), (a.GetSelection(), a.GetLanguage()))
        vm.globals().clientLocale = 'ruRU'
        self.assertEqual('ruRU', a.GetLanguage())
        self.assertTrue(a.SetLanguage('huHU'))
        vm.globals().clientLocale = 'zhCN'
        self.assertEqual(('huHU', 'huHU', 'zhCN'), (a.GetSelection(), a.GetLanguage(), vm.globals().GetLocale()))
        self.assertTrue(vm.eval('GetLocale==nativeGetLocale'))

    def test_original_client_locales_and_enGB_alias_resolve(self):
        for code in LOCALES[:-1]:
            with self.subTest(case=code):
                self.assertEqual(code, runtime(code).globals().A.GetLanguage())
        self.assertEqual('enUS', runtime('enGB').globals().A.GetLanguage())
        self.assertEqual('enUS', runtime('unknown').globals().A.GetLanguage())

    def test_legacy_selections_migrate_without_changing_their_language(self):
        for saved, expected in [('hu', 'huHU'), ('HU', 'huHU'), ('en', 'enUS'), ('EN', 'enUS'), ('enGB', 'enUS'), ('frFR', 'frFR')]:
            with self.subTest(case=saved):
                vm = runtime('ruRU', saved)
                self.assertEqual(expected, vm.globals().ElvUI_PlayerAliasLanguage)
                self.assertEqual(expected, vm.globals().A.GetLanguage())

    def test_invalid_manual_choice_is_rejected_without_writing(self):
        vm = runtime('deDE', 'huHU')
        self.assertFalse(vm.globals().A.SetLanguage('ptBR'))
        self.assertEqual('huHU', vm.globals().ElvUI_PlayerAliasLanguage)
        self.assertTrue(vm.globals().A.SetLanguage('auto'))
        self.assertEqual(('auto', 'deDE'), (vm.globals().ElvUI_PlayerAliasLanguage, vm.globals().A.GetLanguage()))

    def test_catalog_uses_selected_language_and_formats_arguments(self):
        vm = runtime('enUS', 'ruRU')
        a = vm.globals().A
        self.assertEqual('Справка', a.Translate('Help', 'Súgó'))
        self.assertEqual('Результаты: 21 | Страница: 2/3', a.TextID('RESULTS_PAGE', 21, 2, 3))
        self.assertEqual('Saved: Laci', runtime('enUS').globals().A.TextID('SAVED_ALIAS', 'Laci'))

    def test_missing_and_invalid_format_translation_fall_back_to_english(self):
        vm = runtime('deDE')
        vm.execute('A.Locale.catalogs.deDE.RESULTS_PAGE=nil;A.Locale.catalogs.deDE.SAVED_ALIAS="%d"')
        a = vm.globals().A
        self.assertEqual('Results: 9 | Page: 1/2', a.TextID('RESULTS_PAGE', 9, 1, 2))
        self.assertEqual('Saved: Laci', a.TextID('SAVED_ALIAS', 'Laci'))
        self.assertTrue(vm.eval('A.Locale.missing.deDE.RESULTS_PAGE'))

    def test_utf8_search_preserves_text_and_folds_hungarian_and_cyrillic(self):
        locale = runtime().globals().A.Locale
        self.assertEqual('arviz привет 漢字', locale.Fold(locale, 'Árvíz ПРИВЕТ 漢字'))
        self.assertTrue(locale.Contains(locale, 'Újraszkennelés', 'UJRaSZKENNELES'))
        self.assertTrue(locale.Contains(locale, 'РУЧНЫЕ ПСЕВДОНИМЫ', 'ручные'))
        self.assertTrue(locale.Contains(locale, '手動別名', '別名'))
        self.assertFalse(locale.Contains(locale, '手動別名', '角色'))
        self.assertTrue(locale.Contains(locale, '100% [manual]', '% ['))

    def test_all_ten_languages_have_the_same_ordered_nonempty_guide(self):
        for code in LOCALES:
            with self.subTest(case=code):
                a = runtime(selection=code).globals().A
                pages = list(a.HelpPages().values())
                self.assertEqual(CHAPTERS, [p['id'] for p in pages])
                self.assertTrue(all(p['title'] and len(p['text']) > 100 for p in pages))
        self.assertEqual('Назначение и первый запуск', runtime(selection='ruRU').globals().A.HelpPages()[1]['title'])
        self.assertEqual('用途與首次使用', runtime(selection='zhTW').globals().A.HelpPages()[1]['title'])

    def test_missing_chapter_falls_back_without_losing_its_identity(self):
        vm = runtime(selection='zhCN')
        vm.execute('A.Guide.locales.zhCN.manual=nil')
        page = vm.globals().A.HelpPages()[7]
        self.assertEqual(('manual', 'Personal overrides'), (page['id'], page['title']))

    def test_ec_parent_leaf_language_and_search_share_the_reader(self):
        vm = runtime('deDE', complete=True)
        vm.execute('A:InsertOptions();root=ElvUI[1].Options.args.playerAlias.args.offlineHelp')
        root = vm.globals().root
        self.assertEqual('tree', root['childGroups'])
        self.assertEqual('Hilfe', root['name']())
        parent = root['args']['sectionReader']['args']['content']['name']()
        self.assertEqual(vm.globals().A.HelpPages()[1]['text'], parent)
        for chapter in CHAPTERS:
            controls = root['args'][chapter]['args']['sectionSearch']['args']
            self.assertEqual('auto', controls['language']['get']())
            self.assertEqual(set(LOCALES + ['auto']), set(controls['language']['values']()))
            self.assertEqual('', controls['search']['get']())
        controls['search']['set'](None, 'nichts_passendes_123')
        self.assertEqual('noResults', vm.globals().A.HelpTopic())
        self.assertEqual('Leere die Suche, um alle Kapitel anzuzeigen.', root['args']['noResults']['args']['sectionReader']['args']['content']['name']())

    def test_help_open_keeps_open_ec_and_defers_during_combat(self):
        vm = runtime(complete=True)
        vm.execute('A.OpenHelp("manual");A.OpenHelp("manual")')
        e = vm.globals().ElvUI[1]
        self.assertEqual(1, e['toggleCount'])
        self.assertEqual(['ElvUI', 'playerAlias', 'offlineHelp', 'manual'], list(e['lastGroup'].values()))
        vm.execute('combat=true;A.OpenHelp("roster")')
        self.assertTrue(vm.globals().A.pendingHelp)
        self.assertEqual('manual', e['lastGroup'][4])
        vm.execute('combat=false;A.helpEvent.scripts.OnEvent()')
        self.assertFalse(vm.globals().A.pendingHelp)
        self.assertEqual('roster', e['lastGroup'][4])
        self.assertEqual(1, e['toggleCount'])

    def test_language_change_does_not_modify_aliases_or_character_settings(self):
        vm = runtime(complete=True)
        vm.execute('ElvUIPlayerAliasDB={enabled=false,chat=true};ElvUIPlayerAliasOverridesDB={realms={realm={test={name="Fostos",alias="Laci"}}}};A:InsertOptions();A.SetLanguage("koKR")')
        self.assertFalse(vm.globals().ElvUIPlayerAliasDB['enabled'])
        self.assertTrue(vm.globals().ElvUIPlayerAliasDB['chat'])
        self.assertEqual('Laci', vm.globals().ElvUIPlayerAliasOverridesDB['realms']['realm']['test']['alias'])
        self.assertEqual('koKR', vm.globals().A.GetLanguage())


class DocumentationCompilerTests(unittest.TestCase):
    def fixture(self, path: Path) -> None:
        docs = path / 'docs'
        docs.mkdir()
        catalog = {'locales': LOCALES, 'messages': {'TEST_VALUE': {code: code + ': Value: %s' for code in LOCALES}}}
        (docs / 'messages.json').write_text(json.dumps(catalog), 'utf-8')
        (docs / 'guide-index.json').write_text(json.dumps({'locales': LOCALES, 'chapters': [{'id': 'first'}]}), 'utf-8')
        for code in LOCALES:
            (docs / code).mkdir()
            (docs / code / 'first.md').write_text('# First ' + code + '\n\nUse **bold** and `code`.\n\n## Next\n\n[Link](https://example.com)\n\nLocale: ' + code + '\n', 'utf-8')

    def test_compiler_preserves_exact_rendered_content_catalog_and_chapter_id(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory)
            self.fixture(path)
            generated = compile_files(path)
            self.assertTrue({'Messages.lua','Guide.lua','../ElvUI_PlayerAlias_Documentation/GuideData.lua'}.issubset(generated))
            vm = LuaRuntime(unpack_returned_tuples=True)
            vm.execute('A={Locale={catalogs={}}}')
            load = vm.eval('function(s)assert(loadstring(s))("ElvUI_PlayerAlias",A)end')
            for name,text in generated.items():
                if name.endswith('.lua'):load(text)
            self.assertEqual(['first'], list(vm.globals().A.Guide['order'].values()))
            for code in LOCALES:
                expected = {'title': 'First ' + code, 'text': 'Use bold and code.\n\n|cffd7b56dNext|r\n\nLink (https://example.com)\n\nLocale: ' + code}
                page=vm.globals().A.Guide['locales'][code]['first']
                self.assertEqual(expected['text'],page['text'])
                self.assertEqual(expected, dict(page))
                self.assertEqual({'TEST_VALUE': code + ': Value: %s'}, dict(vm.globals().A.Locale['catalogs'][code]))
            self.assertEqual({'enUS: Value: %s': 'TEST_VALUE'}, dict(vm.globals().A.Locale['englishIndex']))

    def test_incomplete_guide_and_changed_format_placeholders_are_rejected(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory)
            self.fixture(path)
            chapter = path / 'docs/ruRU/first.md'
            original = chapter.read_text('utf-8')
            chapter.unlink()
            with self.assertRaisesRegex(ValueError, 'Untranslated guide chapters: ruRU/first'):
                compile_files(path)
            chapter.write_text(original, 'utf-8')
            catalog_path = path / 'docs/messages.json'
            catalog = json.loads(catalog_path.read_text('utf-8'))
            catalog['messages']['TEST_VALUE']['ruRU'] = 'Value: %d'
            catalog_path.write_text(json.dumps(catalog), 'utf-8')
            with self.assertRaisesRegex(ValueError, 'Changed format placeholders: ruRU/TEST_VALUE'):
                compile_files(path)


if __name__ == '__main__':
    unittest.main(verbosity=2)
