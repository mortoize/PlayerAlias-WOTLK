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
