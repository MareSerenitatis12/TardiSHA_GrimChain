# TardiSHA Installers

Current installer line: **26.18.47.91**

Installer contact: **witchofalways@gmail.com**

All platform builds package the runtime in `TardiSHA/`. The preservation notebook `TardiSHA_IPYNB/TardiSHA_LIVE_STACK.ipynb` is synchronized with the current `TardiSHA/living_alphabet.py`, including the three space-free directional compound entries.

## Platform artifacts

- `linux_ubuntu/dist/` — Python wheel/source release and direct Ubuntu/Debian `.deb`
- `linux_ubuntu/launchpad/` — Launchpad source-package set
- `windows/26.18.47.91/` — Windows x64 NSIS installer
  - Build completed and signed using the configured installer signing certificate.
- `mac/26.18.47.91/` — macOS universal installer package

## Ubuntu

Install the direct package:

```sh
sudo apt install ./linux_ubuntu/dist/tardisha_26.18.47.91-1_amd64.deb
```

Remove it:

```sh
sudo apt remove tardisha
```

The Ubuntu package preserves the TardiSHA font corpus under `/usr/share/tardisha/font-bundle/` for packaging. It does not install a duplicate copy into `/usr/local/share/fonts/` or modify the existing system font directories.

On removal, Debian removes its package-owned font bundle; the system font directories remain untouched.

## Preservation contract

The installer line packages the current TardiSHA runtime and preserves the existing font corpus. Windows retains its Windows Fonts behavior. macOS retains its `/Library/Fonts/` behavior.

The documentation sanctuary is user-owned and intentionally deletable without affecting the GrimChain runtime:

- Linux/macOS: `~/.grimchain/`
- Windows: `%USERPROFILE%\.grimchain\`

Top-level release documents remain top-level in the sanctuary. The original `docs/` corpus remains a distinct `docs/` directory beneath it; the two bodies are not flattened into one another.

No installer build writes Python bytecode into the preserved source tree. Local build logs, checksum witnesses, validation records, and diff reports are kept under `.build_records/` rather than mixed with release artifacts.
## Standalone font installers

The preserved 38-font corpus is also available independently of TardiSHA:

- `linux_ubuntu/install_fonts_standalone/`
- `windows/install_fonts_standalone/`
- `mac/install_fonts_standalone/`

These installers do not install or remove TardiSHA.

