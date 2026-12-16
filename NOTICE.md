# Origin and licence

This repository contains a MediaPortal 1.39 port based on the maintained fork of **mvCentral** (original authors Trevor / Gup / ajs) at https://github.com/andrewjswan/mvcentral.

The original project is licensed under the GNU General Public License version 3 (see `LICENSE`); these port changes are distributed under the same licence.

Changes for this port:
- `CompatibleVersion` updated to 1.39.0.0; `.NET Framework 4.7.2` target confirmed
- `$WCREV$` placeholder set to 999 for assembly/file version 1.0.8.999
- xmp2 manifest: `mvCentral.dll.config` source path corrected, bundled NLog removed in favour of the MediaPortal 1.39 NLog, Titan skin selected
- null checks for `GUIDialogOK` (window 2002) in `DebugMsg`/`UserMessage` to avoid an OnPageLoad NullReferenceException when the dialog window is unavailable
