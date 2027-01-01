# mvCentral

## Original project

- Original repository: https://github.com/andrewjswan/mvcentral
- Original author(s): Trevor, Gup, ajs
- Licence: GPL-3.0 (see LICENSE).
- This repository is an unofficial MediaPortal 1.39 port maintained by the
  Mediaportal-Plugin-Team. All credit for the original work remains with its authors.

Music video catalog and player plugin for MediaPortal 1.39, based on the maintained fork `andrewjswan/mvcentral`.

## Package

`dist/mvCentral-1.1.0.0.mpe1` (546,313 bytes, 8 package files) installs:

- `mvCentral.dll` and `mvCentral.dll.config` plus Cornerstone dependencies to `plugins\Windows`
- language files to `Language\mvCentral`

Install from MediaPortal Configuration via *Extensions -> File -> Install package*.

## Skins

The package ships only the plugin payload and no `%Skin%` files. The maintained
MediaPortal 1.39 skins carry this plugin's layouts and media.

## Status

- Built against MediaPortal 1.39 with MSBuild: 0 errors; AnyCPU assembly version 1.0.8.999.
- `CompatibleVersion` set to 1.39.0.0; `$WCREV$` version placeholder replaced with 999.
- MPE1 static preflight: PASS (62 package files; six weak-named version differences accepted with note).
- Portable x64 client smoke: PASS (plugin DLL, Cornerstone and Cornerstone.MP loaded).
- x64 Titan window test: `mvCentral.GUI.MvGuiMain` initializes and renders `mvCentral | Artists` with header, empty content panes and `Empty DB` status; no `OnPageLoad` exception after null checks for the optional `GUIDialogOK` window 2002.
- Package omits `NLog.dll` because the 1.39 installation already ships NLog 1.0.0.505; `mvCentral.dll.config` is mapped as the config file (the upstream xmp2 mapped the DLL to that destination).
- x86 client smoke was not completed: the existing x86 test client aborts in MovingPictures due a missing Lucene.Net dependency, unrelated to mvCentral.
- Not tested: scanning/indexing a populated music video collection and playback.
- 1.1.0.0: the package no longer ships skin files; the maintained MediaPortal 1.39 skin packages own the mvCentral layouts and media.

## Building

See `mvCentral.sln` and `mvCentral/mvCentral.csproj` (.NET Framework 4.7.2, MediaPortal 1.39 references).

## Licence

GPL-3.0; see `LICENSE`. Origin: https://github.com/andrewjswan/mvcentral.

<!-- final-verification-screenshots -->
## Screenshots

Curated fullscreen screenshots from the MediaPortal 1.39 end-to-end verification (mvCentral, x64, 1920x1080, seeded test data):

| Skin | View | Screenshot |
| --- | --- | --- |
| Apollo | Interaction state | ![mvCentral - Apollo - Interaction state](docs/screenshots/x64-Apollo-interact-02.png) |
| Apollo | Main window | ![mvCentral - Apollo - Main window](docs/screenshots/x64-Apollo-main-01.png) |
| Ares | Interaction state | ![mvCentral - Ares - Interaction state](docs/screenshots/x64-Ares-interact-02.png) |
| Ares | Main window | ![mvCentral - Ares - Main window](docs/screenshots/x64-Ares-main-01.png) |
