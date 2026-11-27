# Library source and local rebuild/run instructions

## Isolated replacement test — 2026-11-27 KST

**Result: a modified DLL was loaded by the frozen application and startup/image
import worked. This is NOT an independent Qt source rebuild or legal clearance.**

- Added reproducible `packaging/test_library_replacement.py`. It changes only
  the equal-length compiler-description bytes `by MSVC 2022` -> `by MSVC TEST`
  in a COPY of Qt6Core.dll. No executable instructions/Qt API version change.
  This validates replacement/loading of a modified file, not meaningful functional
  changes compiled from source. A pre-existing DLL signature is not preserved;
  no Windows trust, Defender, MSIX signature, or security settings were changed.
- The existing helper created `dist/library-replacement-20261127/`, separate
  from the known review onedir and installed 1.0.3.0 Store package. The original
  Qt6Core.dll remained byte-for-byte unchanged.
- Original SHA-256:
  `65fe6224b6c47a15b058738031d31dce9928c4d7a58e1b8db6434f6f5cddd702`
- Modified SHA-256:
  `89486e95e4fc772aa42a77e9f69280d9f18ce4da7b139358057ead9c235c4e17`
- A separate binding probe reported Qt 6.11.1 with `MSVC TEST` from the test
  folder. Raw local evidence is `build/library-replacement-20261127/probe.json`;
  its UI field describes the probe stage, not the later manual UI confirmation.
- The actual frozen CurveTrace process (observed PID 17040) also loaded Qt6Core,
  Qt6Gui, Qt6Widgets, Qt6Svg, cv2.pyd and both SVG plugins from that test folder;
  module paths were inspected independently of the binding probe. Its main
  window responded, toolbar SVG icons rendered, F11 panel toggling worked, and a
  generated 400x800 PNG containing a red sine curve and gray grid opened normally.
- No source compilation was performed: cl/CMake/Ninja were not available in the
  current command environment and no compiler installation was attempted.
- Full digitizing, save/reopen, exports, alternate Qt patch-version compatibility,
  a source-built functional modification, and copying from a recipient's installed
  MSIX have NOT passed this test. Those claims remain open; do not infer them
  from the modified compiler label or a responding window.
- No customer project was saved, no private key used, no package uploaded, and no
  original/installed DLL replaced. The temporary `Untitled` image project is only
  test data. Do not distribute the marker-patched DLL as a release library.

Reproduce in a NEW isolated output location (the script refuses existing output):

```powershell
.venv-build/Scripts/python.exe packaging/test_library_replacement.py --bundle dist/license-review/CurveTrace --tag anotherUniqueTestTag
```

The script creates/probes the workspace; UI launch verification is a separate step.

Preparation date: 2026-11-25 KST. The release uses Qt/PySide6/Shiboken 6.11.1,
Windows x64, shared release libraries, MSVC 2022 and Python 3.13.7. These are
observed runtime/build-environment facts, not a bit-for-bit reproduction claim.

## What a new publisher build does and does not solve

A publisher rebuild removes unwanted FFmpeg/GPL-only plugins and includes the
notices and open-source terms. It does not itself fulfill a recipient's right to
modify and run LGPL libraries. That can be addressed by providing the sources,
relevant build information and a runnable relinking/replacement route; the
application does not need to require editing protected WindowsApps files.

## Source archives

The prepared source kit contains unchanged archives for qtbase, qtsvg,
qtimageformats and pyside-setup 6.11.1, with download URLs and SHA-256 hashes.
The Qt for Python source archive also covers Shiboken. No local Qt/PySide source
patches were introduced by CurveTrace's packaging work. Included third-party
sources/licenses retain their own terms.

The unchanged source archives were published on 2026-11-27 KST at
https://github.com/Dancingbrushlabs/curvetrace-third-party/releases/tag/qt-6.11.1-windows-x64.
GitHub's recorded SHA-256 digests match SHA256SUMS.txt for all four archives.
Application notice sources link to this repository and release; revised package
installation and recipient workflow verification remain separate checks.
A source kit has no
CurveTrace private key, customer project, license file, signing certificate or
support history. It is not a copy of CurveTrace's proprietary application code.

## Build the covered libraries

Use the build instructions in the matching source trees and these upstream guides:

- https://doc.qt.io/qt-6.11/windows-building.html
- https://doc.qt.io/qtforpython-6.11/building_from_source/windows.html
- https://doc.qt.io/qtforpython-6.11/building_from_source/index.html

Use an x64 MSVC 2022 developer environment, a compatible Windows SDK, CMake,
Ninja, and Python headers. Use a short working path without spaces. Build shared
release libraries, not static libraries or debug-only DLLs. A compatible Qt
base build can be configured using its `configure.bat`, followed by
`cmake --build .` and `cmake --install .`; build qtsvg and qtimageformats against
that installation. PySide/Shiboken's `setup.py` accepts `--qtpaths` for that Qt
installation and `--standalone` for runtime bundling; follow the source version's
requirements, including Clang/libclang when rebuilding the bindings.

CurveTrace needs Core, Gui, Network, Svg and Widgets; the normal Windows and SVG
plugins must remain available. Match the Python stable ABI and MSVC architecture
when rebuilding the binding `.pyd` and Shiboken DLLs. Retain runtime dependencies
required by any changes. The original wheel vendors may use additional options;
no original vendor CMakeCache or complete wheel build logs were present locally.
Consequently a complete independent source rebuild remains a release validation
item; the commands above are orientation, not an asserted tested exact recipe.

## Run with modified compatible libraries, outside the Store installation

The supplied `prepare_library_workspace.ps1` creates a NEW writable application
copy. It does not need CurveTrace's source or publisher signing key, does not
change the Store installation, and does not change certificate trust/security.

1. Choose a copy of the full onedir payload. For an installed MSIX, obtain its
   payload path with `Get-AppxPackage -Name Choomboot.CurveTrace` and use the
   `InstallLocation` property **only if your Windows account can read it**. Do
   not take ownership, bypass access controls or disable security. If it is not
   readable, request a matching portable payload from the publisher.
2. Put your rebuilt libraries into an overlay directory matching the payload:

   ```text
   overlay/
     _internal/
       PySide6/
         Qt6Core.dll
         ... changed compatible DLLs/PYDs/plugins ...
       shiboken6/
         ... changed compatible DLLs/PYDs ...
   ```

3. Run in PowerShell, with your actual source/overlay paths and a NEW destination:

   ```powershell
   .\prepare_library_workspace.ps1 -Bundle 'C:\path\CurveTrace' -Destination 'C:\path\CurveTrace-local' -LibraryOverlay 'C:\path\overlay'
   ```

   Omitting `-LibraryOverlay` makes an unmodified baseline copy for comparison.
   Stop CurveTrace-local before changing that copy again. Keep the original
   installed app unchanged. Run `CurveTrace-local\CurveTrace.exe` directly.

4. Verify the changed DLL path/hash is the one loaded, then check startup,
   light/dark SVG icons, image import, digitizing, project save/reopen and exports.
   Local trial/license state may differ from Store-virtualized settings. The
   open-source rights do not require an additional publisher fee/signing key.

Creation of this writable-copy baseline is tested locally, but a user-modified Qt/PySide
source rebuild, the route on every Store user's machine and Store/terms
compatibility are not yet proven. No new MSIX is required for this direct-EXE
route; independently signing/repackaging a modified package is an alternative,
not something that can use the publisher's private key or preserve its signature.
