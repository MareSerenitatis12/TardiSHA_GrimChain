# TardiSHA Installers

Final preserved installer line: **26.18.47.78**

Installer contact: **witchofalways@gmail.com**

All platform builds use the finalized runtime in `TardiSHA/ChatGPT_Plans_and_Scripts/TardiSHA/`. The preservation notebook remains the authority and installer builds do not modify it.

## Platform artifacts

- `linux_ubuntu/dist/` — Python wheel/source release and direct Ubuntu/Debian `.deb`
- `linux_ubuntu/launchpad/` — Launchpad source-package set
- `windows/26.18.47.78/` — Windows x64 NSIS installer
  - Build verified; code signing pending. The previous Windows installer is retained until the new package is signed.
- `mac/26.18.47.78/` — macOS universal installer package

## Ubuntu

Install the direct package:

```sh
sudo apt install ./linux_ubuntu/dist/tardisha_26.18.47.78-1_amd64.deb
```

Remove it:

```sh
sudo apt remove tardisha
```

The Ubuntu package installs the TardiSHA font corpus directly at `/usr/local/share/fonts/tardisha/` and refreshes the fontconfig cache after installation. No compatibility symlink is created.

On removal the package removes the TardiSHA font directory and compatibility symlink, then refreshes the fontconfig cache before finishing.

## Preservation contract

The installer line preserves the exact TardiSHA runtime and the exact 38-font runtime corpus. Windows retains its Windows Fonts behavior. macOS retains its `/Library/Fonts/` behavior.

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

