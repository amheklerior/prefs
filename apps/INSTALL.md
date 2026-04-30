# Setting Apps Preferences

- [Raycast](#raycast)
- [Ghostty](#ghostty)
- [AltTab](#alttab)
- [KeyClu](#keyclu)
- [Hidden Bar](#hidden-bar)
- [VSCode](#vscode)
- [Telegram](#telegram)
- [Todoist](#todoist)
- [Notion](#notion)
- [Linear](#linear)

## Raycast

[Raycast](https://www.raycast.com/) preferences are exported in `<date>-backup.rayconfig` files under the [`/apps/raycast/`](/apps/raycast/).

To setup **Raycast** app, open it up and complete the welcome journey, making sure to:

- not install any extension (as they'll be imported later)
- set it to open at login
- set it to replace the macos emoji picker
- grant it full access to _calendar_ / _contacts_ / _file system_ / _accessibility_

Then import raycast settings, going to `settings (⌘ + ,)` > `Advanced` > `Import/Export`, and selecting the [backup file](/apps/raycast/backup.rayconfig).

Lastly, go to `Settings` > `Keyboard` > `Keyboard Shortcuts...` > `Spotlight` and remove the shortcut for Spotlight.

## Ghostty

The [Ghostty](https://ghostty.org/) terminal emulator reads its preferences from a `$XDG_CONFIG_HOME/ghostty/config` file, which gets symlinked alongside all other dotfiles.

Hence, no action required.

## AltTab

The [Alt-tab](https://alt-tab-macos.netlify.app/) app reads its preferences from the `/Library/Preferences/com.lwouis.alt-tab-macos.plist` file (associated with the `com.lwouis.alt-tab-macos` domain).

The [`alt-tab-settings.sh`](/apps/alt-tab/alt-tab-settings.sh) script sets `alt-tab` preferences by updating directly the plist file using the `defaults` command.

To apply `alt-tab` settings, simply source the script:

```sh
source <this-repo-path>/apps/alt-tab/alt-tab-settings.sh
```

Then open the app, and grant it accessibility access rights only (no screen recording).

## Keyclu

The [KeyClu](https://github.com/Anze/KeyCluCask) app reads its preferences from the  `/Library/Preferences/com.0804Team.KeyClu.plist` file (associated with the `com.0804Team.KeyClu` domain).

The [`keyclu-settings.sh`](/apps/keyclu/keyclu-settings.sh) script sets `keyclu` preferences by updating directly the plist file using the `defaults` command.

To apply `keyclu` settings, simply source the script:

```sh
source <this-repo-path>/apps/keyclu/keyclu-settings.sh
```

Then, open the app and grant it accessibility access rights.

It might be worth also to download and import the [keyclu extensions](https://github.com/Anze/KeyCluExtensions/tree/main).

## Hidden Bar

The [HiddenBar](https://github.com/dwarvesv/hidden) app reads its preferences from the  `Library/Containers/com.dwarvesv.minimalbar/Data/Library/Preferences/com.dwarvesv.minimalbar.plist` file (associated with the `com.dwarvesv.minimalbar` domain).

The [`hiddenbar-settings.sh`](/apps/hiddenbar/hiddenbar-settings.sh) script sets `hiddenbar` preferences by updating directly the plist file using the `defaults` command.

To apply `hiddenbar` settings, simply source the script:

```sh
source <this-repo-path>/apps/hiddenbar/hiddenbar-settings.sh
```

Then, open the app and declutter the system bar.

## VSCode

Visual Studio Code reads user preferences from the `settings.json` file, user's specific key bindings from the `keybindings.json` file, and user's specified snippets from the `snippets` dir, under the `$HOME/Library/Application Support/Code/User/` directory.

All three files are defined under the [`/vscode`](/apps/vscode/) directory. To load them, run the following shell commands:

```sh
# first remove current settings if present
VSCODE_PREFS_PATH="$HOME/Library/Application Support/Code/User"
[[ -e $VSCODE_PREFS_PATH/snippets ]] && rm -rf $VSCODE_PREFS_PATH/snippets
[[ -e $VSCODE_PREFS_PATH/keybindings.json ]] && rm $VSCODE_PREFS_PATH/keybindings.json
[[ -e $VSCODE_PREFS_PATH/settings.json ]] && rm $VSCODE_PREFS_PATH/settings.json

# then, symlink the preferences directory of this repository:
stow -d <this-repo-path>/apps/vscode -t $VSCODE_PREFS_PATH -S .
```

## Telegram

[Telegram](https://telegram.org) preferences should be set manually. Open the app and log in with QR code via the iPhone, and then set the following preferences:

- Enable mic and cam access
- Go to `Settings` > `General` and disable large emoji
- Go to `Settings` > `Notifications` and set to not include channels in notification badge
- Go to `Settings` > `Data & storage` and enable adult content
- Go to `Settings` > `Appearance` and set theme from _night accent_ to _system_
- Go to `Settings` > `Appearance` and set app icon to _flat B/W_

## Todoist

[Todoist](https://www.todoist.com)'s settings are stored in cloud. Hence, no action required.

## Notion

[Notion](https://www.notion.com)'s settings are stored in cloud. Hence, no action required.

## Linear

[Linear](https://linear.app)'s preferences are stored in cloud. Hence, no action required.

However, just in case the custom color theme gets lost, it is saved in [`apps/linear/theme.json`](/apps/linear/theme.json).

To apply it, open the app, go to `preferences` > `interface and theme` > `sharing`. Then, click `import theme` and paste the content of the backup file.
