# PlayerAlias-WOTLK

> Documentation for local development candidate `0.3.8-RC5`. The published installer remains `0.3.7-RC3`; newer language/help features described here are not yet in that download.


Read-only player-name aliases and optional score display integrations.

**Original World of Warcraft 3.3.5a · build 12340 · Interface 30300 · Lua 5.1.**
Published version: **0.3.7-RC3** (prerelease).

<!-- installer-download:start -->
**Download the installable ZIP:** [PlayerAlias-WOTLK-0.3.7-RC3.zip](https://github.com/mortoize/PlayerAlias-WOTLK/releases/download/v0.3.7-RC3/PlayerAlias-WOTLK-0.3.7-RC3.zip)

[Release notes and SHA256 checksums](https://github.com/mortoize/PlayerAlias-WOTLK/releases/tag/v0.3.7-RC3). This is an RC/beta prerelease. The ZIP is a permanent release asset and downloads without an account. GitHub's `releases/latest` shortcut excludes prereleases; use the links above. The automatic **Source code (zip)** download is the development source, not the installer.
<!-- installer-download:end -->

## Install and update

Download the installer ZIP from [Releases](https://github.com/mortoize/PlayerAlias-WOTLK/releases). Extract its addon folders directly into `Interface/AddOns`. Keep existing WTF/SavedVariables. Close WoW completely before replacing files and restart afterward.
The automatic GitHub source archive is a development checkout; it is not the installer.

Required dependencies: ElvUI.
Install the matching WotLK versions of dependencies separately. Optional integrations are documented in the actual TOCs; they are not all mandatory.

Installer folders: `ElvUI_PlayerAlias`.

## Documentation and languages

[Complete user guide](docs/README.md) · [English](docs/enUS/README.md) · [Magyar](docs/huHU/README.md).

The local development candidate provides ten selectable languages and defaults to the client language. Saved manual choices are preserved. Help lives in `/ec -> PlayerAlias -> Help`; `/palias help` opens it. See the guide for every display field, alias source, permission, command and recovery behavior.

This working source contains local documentation/localization changes. The download above remains the last published installer; no updated release has been published.

## Source and validation

Runtime sources: `Source/`. Portable test/build helpers: `Development/`.
See [TESTING.md](TESTING.md), [CONTRIBUTING.md](CONTRIBUTING.md), [CHANGELOG.md](CHANGELOG.md) and [the Hungarian guide](https://github.com/mortoize/PlayerAlias-WOTLK/blob/main/docs/README.hu.md).
CI validates original Lua 5.1, the explicit TOC/XML/asset manifest and selected behavioral regressions. Native rendering, combat/taint and FPS/raid acceptance are reported separately.

## License and credits

Original Mortoize code and publication tooling use MIT. Inherited code, data, fonts, media and bundled libraries retain their own notices and terms. See [LICENSE](LICENSE) and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). This is not a blanket relicensing of third-party components.

Report reproducible issues without posting account data or complete private saved variables. See [SUPPORT.md](SUPPORT.md).

## Support development

If these addons help you, you can support their development on [Buy Me a Coffee](https://buymeacoffee.com/mortoize). Thank you! Donations are optional.

[![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-Support-ffdd00?logo=buymeacoffee&logoColor=000)](https://buymeacoffee.com/mortoize)
