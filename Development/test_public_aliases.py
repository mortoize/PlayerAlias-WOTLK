import unittest
from test_alias_resolution import runtime,resolve,SOURCE
class AliasContractTests(unittest.TestCase):
 def env(self):return runtime((SOURCE/'Core.lua').read_text('utf-8-sig'))
 def test_valid_main_chain_has_explicit_display_aliases(self):
  rows=[{'name':'Alpha','note':'Main: Bravo'},{'name':'Bravo','note':'N:100 B:200'}]
  self.assertEqual({'bravo-realm':'Bravo','alpha-realm':'Alpha (Bravo)'},resolve(self.env(),rows)[0])
 def test_cycles_preserve_native_names_and_empty_roster_clears_old_aliases(self):
  vm=self.env();rows=[{'name':'Alpha','note':'Bravo'},{'name':'Bravo','note':'Alpha'}]
  self.assertEqual({'bravo-realm':'Bravo','alpha-realm':'Alpha'},resolve(vm,rows)[0])
  self.assertEqual({},resolve(vm,[])[0])
if __name__=='__main__':unittest.main()
