## 0.3.12-RC3 - 2026-12-17

- Use original-client Slider EnableMouse semantics and keep disabled wheel/drag changes inactive.
- Includes the visible-slot, resize, scrollbar and tooltip fixes from RC2.

## 0.3.12-RC2 - 2026-12-17

- Fix Loaded aliases resizing through the real AceGUI OnWidthSet/OnHeightSet callbacks.
- Reuse only complete visible row slots; prevent hover/click outside the list and outer EC viewport.
- Add a scrollbar and row-aligned wheel scrolling. Preserve selection, source data and deletion guards.

## 0.3.12-RC1 - 2026-12-17

- Adapt EC navigation and topic pages to ElvUI 7; retain setting owners and operational controls.
- Reviewed core: 2026.12.17-Mortoize-RC4; capability-based fallback. Native acceptance pending.

## 0.3.11-RC1

ElvUI7 cohort adapters and compatibility documentation. Ingame acceptance pending.

## 0.3.10-RC1 - 2026-12-14

Adds mandatory Lua 5.1 and LuaJIT 2.1 compiler checks for installer Lua and inline XML scripts, with separate per-function constant budgets and required compiler backends. Existing gameplay behavior, data ownership and runtime compatibility contracts are preserved. This release carries the accepted compatibility task's build safeguards; no new native raid/server or quantitative performance acceptance is claimed.

## 0.3.9 - 2026-12-09

Stable release of the latest maintained 0.3.8-RC10 candidate, with audited documentation and installer metadata. Original-WotLK APIs, storage ownership, protocols and optional capability contracts are preserved; addon release labels may differ. Required interoperability and product regressions are rerun for this release. Native server/raid/render acceptance is documented separately.

## 0.3.8-RC10 (local candidate)

Unified product display colors in configuration, runtime headings and addon labels; preserve original names, locales and profile fonts.

Validation: portable Lua 5.1 and product CI; native-client rendering remains separate.

## 0.3.8-RC9 — 2026-12-09 (local RC)

Hungarian terminology and help corrections; preserve English WoW terms and multilingual aliases. Bound addon-owned button captions without changing the profile font. Existing gameplay/data/protocol contracts remain unchanged. Offline checks and native-client acceptance are separate.

## 0.3.8-RC8 - 2026-12-07 (local, unpublished)



Cold startup retains help chapter metadata; complete help bodies load on first read from an optional addon. All ten languages, saved choices, search and EC help remain supported. Message tables instantiate only on first access per locale. Keep all installer folders together.

## 0.3.8-RC5 — local locale display fix

## 0.3.8-RC7 — 2026-12-07

README and visual identity RC for original WoW 3.3.5a.

- Product-specific gold/blue logo and wordmark, with light/dark artwork and local PNG/SVG assets.
- Centered README header with live CI, prerelease version, client, language, issue and support badges.
- Short features and quick start, direct installer links, ten-language manual navigation and collapsible folder/developer details.
- Existing original screenshots, accepted emblems and upstream credits are retained. The complete logo assets accompany the installable documentation.

This is an RC prerelease. This revision changes documentation, artwork and release-version metadata; gameplay behavior, saved-data schemas and integration ownership are unchanged. Existing localization and searchable EC help are retained. No additional native-client acceptance or live installation is claimed.


## 0.3.8-RC6 — 2026-12-07

Documentation and localization RC for original WoW 3.3.5a.

- Ten selectable UI/help languages: enUS, deDE, frFR, esES, esMX, ruRU, koKR, zhCN, zhTW and huHU; enGB uses enUS. New installations follow the client language and manual choices persist.
- Complete Markdown manuals and chapter-based help inside the native ElvUI /ec tree, with a language selector and cross-chapter search.
- Language names follow the selected UI language and include stable locale codes. This avoids foreign-script-only labels in the selector.
- Addon identities remain unchanged in every language. Hungarian retains English WoW names and established game terminology.
- Buy Me a Coffee support link in the documentation and generated in-game guide: https://buymeacoffee.com/mortoize.
- Existing character/guild data, native client locale, user font settings and integration ownership are preserved. No new automatic financial action is introduced.

This remains an RC prerelease. Additional language catalogs contain machine translation and welcome native-speaker review. Asian-language content requires appropriate font coverage; readable language labels alone do not provide CJK/Hangul glyphs. Native renderer/combat/server acceptance is separate from offline CI. Close WoW, back up your own SavedVariables, install every addon folder from the ZIP, and restart the entire client. Do not copy someone else's WTF files.


Language names follow the selected UI language and include ASCII locale IDs. Addon names and colored version headers retain their original English identity in every locale. No font/profile, GetLocale, protocol or SavedVariables change.

## 0.3.8-RC4 — local documentation packaging

Bundle all public root Markdown referenced by the manual. Repository source/license links remain usable from the installer. Previous unpublished candidate archives are retained. Runtime behavior is unchanged.

# Unreleased local development

## 0.3.8-RC3 — local, unpublished

- Added all original WotLK client locales plus Hungarian, automatic client matching and manual selection.
- Added complete multilingual Markdown guides and EC chapter/search readers.
- Kept native data, player text, original dependencies and English WoW terminology in Hungarian.
- Offline verification and local packages only; no GitHub publication or live deployment.

- Ten selectable languages with automatic client-language default and retained legacy choices.
- Versioned Markdown guides and generated EC help in all ten locales.
- UTF-8-safe Hungarian/Cyrillic search; localized status and editing feedback.
- No GitHub publication or live deployment in this work.

# Changelog

## 0.3.7-RC3 — 2026-12-06

Publication packaging release: documented source, explicit installer manifest, component notices, portable regression checks and automatic prereleases. Existing gameplay behavior and saved-data ownership are preserved.

# Changelog

## 0.3.7-RC2 — 2026-12-03

RC2 release coordination; runtime behavior remains the validated predecessor behavior. Package: `ElvUI_PlayerAlias_v0.3.7_RC2.zip`. Validation and release proof: `_Knowledge/RC2Repairs_20261203/REPORT_HU.md` in the canonical collection. This RC2 package is not automatically deployed. Earlier dated reports below retain their original scope.

## 0.3.6-RC1 — 2026-11-30

RC1 promotion after the user reported successful client testing of 0.3.5-RC6. New patch version and package; runtime behavior unchanged. Version identifiers and current release documentation updated. No live deployment; previous versioned archives preserved.

## 2026-11-30 — 0.3.5-RC5

Beépített natív ElvUI súgó, egy kereső/nyelv/olvasó, arany szakaszok és saját fókuszos natív inputpool. A megjelenítés és szkennelés meglévő vezérlői címzett szakaszokba kerültek. Alias-, chat-, realm-, cache-, mentés- és dependency-szerződés változatlan; az RC4 gráfoptimalizálása megmarad.

## 2026-11-30 — 0.3.5-RC4

Memoize main/alt graph suffixes during each roster build, including cycles and ambiguous paths. Manual overrides, realm checks, public table identities, chat targets and scalar cache behavior are preserved. Runtime guide arrows use ASCII. The existing separate guide remains a documented design migration item.

Verification: `python Development/test_alias_resolution.py` compares 169 cases against the unchanged RC3 ZIP, including a 750-member chain. Sampled Lua instructions fall by 92.6% for that synthetic long chain; this is not an FPS measurement. Existing chat regression and the scoped ecosystem suite are recorded in `_Knowledge/GeneralAudit_20261130`. Offline only; no deployment.

## 2026-11-24 — Development source migration

- Established the GitHub-ready source repository from the current `0.3.5-RC3` working tree.
- Added repository documentation, Git ignore/attribute rules and editor defaults.
- Preserved runtime source bytes, assets, original release notes and existing attribution.
- No addon release or runtime change was made by this migration.

Earlier release history remains in the original documentation under `Source/`.

## 2026-11-24 — Tests included

Moved existing development tests and helpers beside Source, retained compatibility paths, documented prerequisites and excluded large local-only research inputs from Git.

## 0.3.5-RC6 — 2026-11-30

Collection audit repairs and install-only runtime packaging. Data ownership and prior archives preserved; see the collection repair report for exact behavior and verification.
