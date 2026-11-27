# CurveTrace third-party sources

Third-party library sources, license notices, and build/run information for
CurveTrace's Windows desktop application.

## Downloads

[Qt / Qt for Python 6.11.1 source release](https://github.com/Dancingbrushlabs/curvetrace-third-party/releases/tag/qt-6.11.1-windows-x64)

The release provides unchanged upstream source archives for:

- Qt Base 6.11.1 (Core, Gui, Network, Widgets and related support)
- Qt SVG 6.11.1
- Qt Image Formats 6.11.1
- Qt for Python / PySide6 / Shiboken 6.11.1

Download the archives and verify them using `SHA256SUMS.txt`. Original upstream
URLs, hashes and observed runtime details are in [source-manifest.json](source-manifest.json).
Large archives are release attachments, not Git LFS pointers or application installers.

## Licensing and use

Each upstream component retains its own copyright and license. Source archives
include their original license files and third-party source/notices. Copies of
the collected LGPL/GPL and other Qt legal texts are in [notices](notices/).
No single license in this repository overrides those upstream licenses.

CurveTrace uses shared Qt/PySide6/Shiboken libraries under the applicable LGPLv3
option. [Open-source component terms](OPEN_SOURCE_TERMS.txt) preserve the rights
granted by component licenses. This repository does not relicense CurveTrace's
application code or grant access to its private license/signing keys.

## Build and run information

See [BUILD_AND_RUN.md](BUILD_AND_RUN.md) for source build guidance, ABI/toolchain
facts and how to prepare a separate writable runtime using
[prepare_library_workspace.ps1](prepare_library_workspace.ps1).

The intended runtime is Windows x64, shared release Qt 6.11.1, MSVC 2022,
PySide6/Shiboken 6.11.1 and Python 3.13.7 (binding stable ABI built for Python 3.10+).
The manifest records hashes of the referenced release runtime's libraries.

## Validation limits

A diagnostic-marker modification to a copied Qt DLL loaded in CurveTrace;
startup, icons, panel control and synthetic PNG import were checked. This was
not an independent Qt source compilation or full application workflow test.
Original vendor wheel CMakeCache/build logs are not available here, and the
guidance is not a bit-for-bit reproduction guarantee or legal compliance opinion.
Store-installed access/run paths and any additional installation information
must remain practical for recipients; a publisher rebuild alone does not
establish that. No instruction requires changing Windows security or obtaining
the publisher's signing key.

Contact: **support.curvetrace@gmail.com**
