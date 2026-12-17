# ElvUI7 candidate compatibility

This feature candidate belongs to cohort **2026.12.16-Mortoize-ElvUI7-RC1**.
It targets original WotLK 3.3.5a (12340 / Interface 30300), Lua 5.1 and LuaJIT.

When using ElvUI, install all three directories from the same Mortoize ElvUI
package: `ElvUI`, `ElvUI_Libraries`, `ElvUI_Options`. Remove the obsolete
`ElvUI_OptionsUI` directory after a complete backup. Required Mortoize API: **1**.
Standalone products retain their standalone behavior.

Pinned source family:

- [ElvUI 7.01, BigTerrick 4f7e28a5](https://github.com/BigTerrick/ElvUI/commit/4f7e28a5a26c5f462e64d339c493cc5fa8229e87)
- [AddOnSkins 1.07, BigTerrick 9e11ca10](https://github.com/BigTerrick/ElvUI_AddOnSkins/commit/9e11ca1097472a1ae058306b474bd3e2505aad6c)
- [Enhanced 1.06, BigTerrick 973e3cd1](https://github.com/BigTerrick/ElvUI_Enhanced/commit/973e3cd1c3f84494aa4feb3265db6369bff98fb7)

Use the candidate cohort together; do not combine arbitrary old plugin ZIPs
with the new core. Exact installer and file SHA256 values are recorded in the
deployment receipt. Native upstream Version fields are retained in forks;
`X-Mortoize-Release` identifies the maintained fork candidate.

Profile conversion retains the first original ElvUI6 snapshot. RoleUISync
retains original templates/states and derives apply views. Its new export payload
uses schema2 (RUI1 transport and Graph1 storage remain unchanged). Older binaries
cannot read those new exports. Before any downgrade, restore the complete matching
addon package and its pre-upgrade WTF backup while the game is closed.

Offline source/installer verification and ingame acceptance are separate.
This is a feature-branch test candidate, not an accepted stable release.


## EC presentation candidate 0.3.12-RC1

Reviewed with Mortoize ElvUI 7.01, `2026.12.17-Mortoize-RC4`, source `690863b950af8e8dbc40f799b5273ffed6795882`. Install all three ElvUI roots from the same package. `optionsNavigation=1` is optional: deep routes retain the product tree; absent/partial core uses the original native route. Release labels are not runtime compatibility gates. Six non-inline tree pages and a clipped, single-select alias list preserve explicit selection, paging and deletion guards.

SavedVariables owners, GUID/snapshot freshness, inspect/score/Note guards, protocols and native operational panels are unchanged. Missing optional partners do not authorize a replacement data owner. Offline Lua5.1/LuaJIT and installer checks are separate from pending native font/scale/combat acceptance.


## Loaded aliases viewport correction - 0.3.12-RC2

Reviewed with core 2026.12.17-Mortoize-RC5 / 9ef2356d11283779c9fab5583c4fa99e3319e268. The list uses AceGUI resize callbacks and the native outer viewport height, not auto-sized content height. Visible slots alone have active keys/buttons; no partial bottom row or invisible hit region. Native scrollbar/wheel scrolling does not select or delete an alias. Pool release hides only its own tooltip. No SavedVariables/API/protocol/inspect/Note change. Native cursor/font/resize acceptance remains separate from the actual AceGUI/Flow/ZIP checks.

RC3 retains the RC2 layout and uses original-client Slider EnableMouse semantics; no Button-only Enable/Disable methods are assumed. Disabled scroll input is inert.
