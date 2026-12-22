# Settings & Preferences

This repository is a collection of all my OS, apps, and devices preferences.

## Repo Structure

```text
prefs/
├── README.md
├── apps/
│   ├── INSTALL.md
│   ├── alt-tab/
│   ├── hiddenbar/
│   ├── keyclu/
│   ├── linear/
│   ├── raycast/
│   └── vscode/
├── devices/
│   └── nuphy-air75-kbd/
└── system/
    └── macos/
        ├── INSTALL.md
        ├── apple-apps.sh
        └── osx-prefs.sh
```

- `apps/` - contains preferences and configuration files for third-party applications such as
  [Raycast](https://www.raycast.com/), [VS Code](https://code.visualstudio.com/), [AltTab](https://alt-tab.app),
  [Linear](https://linear.app), and more.
- `devices/` - contains preferences for external input devices. Currently includes layout settings and mappings for
  [my keyboard](https://nuphy.com/collections/in-stock-keyboards/products/air75-v2?variant=40635217674349).
- `system/` - contains system-specific preferences. Currently has system-level preferences for MacOS and Apple app
  configurations.

## Setup Guide

To apply these preferences to a brand new machine, follow the [system prefs setup steps](/system/macos/INSTALL.md) and
the [apps prefs guide](/apps/INSTALL.md).

## The Bigger Picture

They are part of my [System Environment Setup](https://github.com/amheklerior/sysenv) for quickly setting up new
machines.

## Credits

These settings automation scripts required a fair share of trial and error, insanity, and an embarassing number of
reboots. I'd have probably lost my will to live if it wasn't for [`plistwatch`](https://github.com/catilac/plistwatch).
Thanks ❤️

## License

Licensed under [MIT](LICENSE) © Andrea Amato 2026

_For information, see [TLDR Legal / MIT](https://www.tldrlegal.com/license/mit-license)_
