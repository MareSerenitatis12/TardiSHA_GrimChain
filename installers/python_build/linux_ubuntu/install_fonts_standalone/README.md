# GrimChain Fonts — Ubuntu/Debian

Standalone GrimChain/TardiSHA font installer.

Install:

```sh
sudo apt install ./grimchain-fonts_26.18.47.91-1_all.deb
```

This package installs every file from `fonts/runtime/` directly into the system font directory `/usr/share/fonts/tardisha/`. It does not install fonts into `/usr/local/share/fonts/` and it does not use a `truetype` subdirectory. Fontconfig is refreshed after installation.

Uninstall:

```sh
sudo apt remove grimchain-fonts
```

Removal removes the package-owned font files from `/usr/share/fonts/tardisha/` and refreshes fontconfig. This installer does not install or remove the TardiSHA application.
