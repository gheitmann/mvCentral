# mvCentral

Music video catalog and player plugin for MediaPortal 1.39, based on the maintained fork `andrewjswan/mvcentral`. Titan skin files are included.

## Package

`dist/mvCentral-1.0.8.999.mpe1` (2,668,039 bytes, 62 package files) installs:

- `mvCentral.dll` and `mvCentral.dll.config` plus Cornerstone dependencies to `plugins\Windows`
- language files to `Language\mvCentral`
- Default, DefaultWide, Mustayaluca, StreamedMP, Titan and TitanPlayStart skin files to `Skin\...`

Install from MediaPortal Configuration via *Extensions -> File -> Install package*.

## Status

- Built against MediaPortal 1.39 with MSBuild: 0 errors; AnyCPU assembly version 1.0.8.999.
- `CompatibleVersion` set to 1.39.0.0; `$WCREV$` version placeholder replaced with 999.
- MPE1 static preflight: PASS (62 package files; six weak-named version differences accepted with note).
- Portable x64 client smoke: PASS (plugin DLL, Cornerstone and Cornerstone.MP loaded).
- x64 Titan window test: `mvCentral.GUI.MvGuiMain` initializes and renders `mvCentral | Artists` with header, empty content panes and `Empty DB` status; no `OnPageLoad` exception after null checks for the optional `GUIDialogOK` window 2002.
- Package omits `NLog.dll` because the 1.39 installation already ships NLog 1.0.0.505; `mvCentral.dll.config` is mapped as the config file (the upstream xmp2 mapped the DLL to that destination).
- x86 client smoke was not completed: the existing x86 test client aborts in MovingPictures due a missing Lucene.Net dependency, unrelated to mvCentral.
- Not tested: scanning/indexing a populated music video collection and playback.

## Building

See `mvCentral.sln` and `mvCentral/mvCentral.csproj` (.NET Framework 4.7.2, MediaPortal 1.39 references).

## Licence

GPL-3.0; see `LICENSE`. Origin: https://github.com/andrewjswan/mvcentral.
