# Testing

Python 3.13 and the Lupa Lua 5.1 backend are used for portable checks.

```text
python -m pip install -r requirements-ci.txt
python Development/publication.py dependencies
python Development/publication.py ci
```

CI checks explicit publication inputs, installer roots, original-client TOCs, XML closure, Lua 5.1 syntax, deterministic/immutable archives and the behavioral commands declared in release-manifest.json. Cross-addon inputs are pinned by commit. Dependencies are checked out beside this repository under their canonical addon names.

Historical/native suites may additionally need the original WotLK ElvUI/FrameXML, old archives or private external data; these inputs are not bundled. Native UI cursor/render, protected combat behavior, cold login and raid/FPS acceptance remain separate checks. The publication workflow does not claim these from mocks.

## Documentation and localization

`python Development/localization.py --check` requires complete catalogs and guides for all ten locales and verifies generated runtime files. `python Development/test_localization.py` exercises auto/legacy/manual selection, lookup, fallback, UTF-8 search, the EC reader and the Markdown compiler in Lua 5.1.

Optional local native-reader check: `python Development/test_native_help.py`. It requires the sibling AutoFlood UI fixture and the actual ElvUI Registry/Dialog at the documented local client path. It reads those files without modifying or launching the client. A successful native Lua reader check does not verify font glyphs, pointer/caret rendering or combat behavior inside WoW.

Local performance RC: `python -B -m unittest discover -s Development -p test_lazy_documentation.py` proves cold metadata-only help, ten-language content and package failure/combat states. Additional behavior suites are listed in release-manifest.json. No native render/FPS/taint/server acceptance is inferred.
