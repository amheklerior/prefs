# App Preferences Setup

- [1Password](#1password)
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

## 1Password

[1Password](https://1password.com) preferences must be set manually. Open the app, login, and set the following:

- Go to `Settings` > `General` and disable "warn when cannot autofil"
- Go to `Settings` > `Appearance` and set the _compact_ style
- Go to `Settings` > `Security` and enable _touchID_, unlock with mac password (for 8h), require account password after
  30 days
- Go to `Settings` > `Security` and enable autolock on _sleep_ or after _1h_ of inactivity
- Go to `Settings` > `Browser` and disable browser integration
- Go to `Settings` > `Autofil` and disable it
- Go to `Settings` > `Developer` and enable 1password cli integration
- Go to `Settings` > `Developer` and enable using 1password as SSH agent (display key names, ask for approval on
  _applications_, and remember it until it locks, and select _Ghostty_ as terminal for opening SSH URLs)

## Raycast

[Raycast](https://www.raycast.com/) preferences are exported into the `raycast-settings-export` document of my personal
1Password _Private_ vault, along with the passphrase they're encrypted with (`export passphrase` field).

To setup **Raycast** app, open it up and complete the welcome journey, making sure to:

- not install any extension (as they'll be imported later)
- set it to open at login
- set it to replace the macos emoji picker
- grant it full access to _calendar_ / _contacts_ / _file system_ / _accessibility_

Then download the latest export from 1Password:

```sh
op document get raycast-settings-export --vault Private --out-file ~/Downloads/raycast.rayconfig
```

And import it, going to `settings (⌘ + ,)` > `Advanced` > `Import/Export`, selecting the downloaded file, and entering
the `export passphrase` from the same 1Password document. Then delete the downloaded file.

Lastly, go to `Settings` > `Keyboard` > `Keyboard Shortcuts...` > `Spotlight` and remove the shortcut for Spotlight.

## Ghostty

The [Ghostty](https://ghostty.org/) terminal emulator reads its preferences from the
`$XDG_CONFIG_HOME/ghostty/config.ghostty` file, which gets symlinked alongside all other dotfiles.

Hence, no action required.

## AltTab

The [Alt-tab](https://alt-tab-macos.netlify.app/) app reads its preferences from the
`/Library/Preferences/com.lwouis.alt-tab-macos.plist` file (associated with the `com.lwouis.alt-tab-macos` domain).

The [`alt-tab-settings.sh`](/apps/alt-tab/alt-tab-settings.sh) script sets `alt-tab` preferences by updating directly
the plist file using the `defaults` command.

To apply `alt-tab` settings, simply source the script:

```sh
source <this-repo-path>/apps/alt-tab/alt-tab-settings.sh
```

Then open the app, and grant it accessibility access rights only (no screen recording).

## Keyclu

The [KeyClu](https://github.com/Anze/KeyCluCask) app reads its preferences from the
`/Library/Preferences/com.0804Team.KeyClu.plist` file (associated with the `com.0804Team.KeyClu` domain).

The [`keyclu-settings.sh`](/apps/keyclu/keyclu-settings.sh) script sets `keyclu` preferences by updating directly the
plist file using the `defaults` command.

To apply `keyclu` settings, simply source the script:

```sh
source <this-repo-path>/apps/keyclu/keyclu-settings.sh
```

Then, open the app and grant it accessibility access rights.

It might be worth also to download and import the
[keyclu extensions](https://github.com/Anze/KeyCluExtensions/tree/main).

## Hidden Bar

The [HiddenBar](https://github.com/dwarvesv/hidden) app reads its preferences from the
`Library/Containers/com.dwarvesv.minimalbar/Data/Library/Preferences/com.dwarvesv.minimalbar.plist` file (associated
with the `com.dwarvesv.minimalbar` domain).

The [`hiddenbar-settings.sh`](/apps/hiddenbar/hiddenbar-settings.sh) script sets `hiddenbar` preferences by updating
directly the plist file using the `defaults` command.

To apply `hiddenbar` settings, simply source the script:

```sh
source <this-repo-path>/apps/hiddenbar/hiddenbar-settings.sh
```

Then, open the app and declutter the system bar.

## VSCode

Visual Studio Code reads user preferences from `$HOME/Library/Application Support/Code/User/settings.json`.

The [`/vscode/settings.json`](/apps/vscode/settings.json) file holds only the settings worth keeping. The live file is
**not** symlinked: VS Code and its extensions write to it all the time, so it stays a regular, machine-local file.

To apply the settings, run:

```sh
bash <this-repo-path>/apps/vscode/vscode-settings.sh
```

- If the live `settings.json` doesn't exist, it is created from the repo file.
- Otherwise the repo settings are deep-merged into it. Repo values win, and settings that exist only locally are kept.

Running the script again is safe. To keep a setting you changed in VS Code, copy it into the repo file by hand.

> [!NOTE]
>
> Keep the repo file strict JSON (no comments or trailing commas).

## Telegram

[Telegram](https://telegram.org) preferences must be set manually. Open the app and log in with QR code via the iPhone,
and then set the following preferences:

- Enable mic and cam access
- Go to `Settings` > `General` and disable large emoji
- Go to `Settings` > `Notifications` and set to not include channels in notification badge
- Go to `Settings` > `Appearance` and set theme from _night accent_ to _system_
- Go to `Settings` > `Appearance` and set app icon to _flat B/W_

## Todoist

[Todoist](https://www.todoist.com)'s settings are stored in cloud. Hence, no action required.

## Notion

[Notion](https://www.notion.com)'s settings are stored in cloud. Hence, no action required.

## Linear

[Linear](https://linear.app)'s preferences are stored in cloud. Hence, no action required.

However, just in case the custom color theme gets lost, it is saved in
[`apps/linear/theme.json`](/apps/linear/theme.json).

To apply it, open the app, go to `Preferences` > `Interface and Theme` > `Sharing`. Then, click `import theme` and paste
the content of the backup file.
