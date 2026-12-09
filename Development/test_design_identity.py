"""PlayerAlias's original private configuration keeps its product identity."""
import unittest
from test_localization import runtime
EXPECTED="|cff76b8e7Mortoize's|r |cffd7b56dPlayerAlias|r"
class DesignIdentityTests(unittest.TestCase):
    def test_product_identity_survives_language_switch_and_tree_rebuild(self):
        vm=runtime(complete=True);vm.globals().expected=EXPECTED
        vm.execute("""A:InsertOptions();local root=ElvUI[1].Options.args.playerAlias
        for _,code in ipairs({'enUS','huHU','deDE','frFR','esES','esMX','ruRU','koKR','zhCN','zhTW'})do
          A.SetLanguage(code);A:InsertOptions();root=ElvUI[1].Options.args.playerAlias
          local name=type(root.name)=='function'and root.name()or root.name;assert(name==expected)
        end""")
if __name__=='__main__':unittest.main()
