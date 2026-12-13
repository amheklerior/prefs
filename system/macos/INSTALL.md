# MacOS Settings

This guide walks you through setting up macOS system preferences and Apple apps on a new machine. Most settings are
automated via shell scripts; a handful of manual steps are required for accounts, security features, and individual
Apple app configuration.

## System Preferences

A good deal of system-wide preferences has been automated into the
[`system/macos/osx-prefs.sh` script](/system/macos/osx-prefs.sh). The script will:

- set language, region, and timezone settings
- set automatic download of system updates
- set automatic installation of critical updates
- set power management settings
- set UI and appearance preferences
- set screens, keyboard, mouse, trackpad, and other device settings
- set audio and sounds settings
- disable unused systems like Siri, Spotlight indexing, etc
- ensure the Dock never appears
- set other quality of life niceties

To apply all these macos preferences, run the following command in a shell:

```sh
source <this-repo-path>/system/macos/osx-prefs.sh
```

Then restart the system, to make sure all settings are applied.

After this, a few manual steps remain...

- Connect my personal and _optionally_ work accounts (`System Settings` > `Internet Accounts`)
- Enable FileVault disk encryption (`System Settings` > `Privacy & Security` > `FileVault`)
- Enable and configure Apple Intelligence (`System Settings` > `Apple Intelligence & Siri`)
- Set an appropriate display resolution (`Settings` > `Displays`)
- Set a cool wallpaper (`Settings` > `Wallpaper`)
- Disable screen saver (`Settings` > `Screen Saver`)
- Enable color dimming ― second notch grayscale color filter (`Settings` > `Accessibility` > `Display`)
- Set system and apps notifications (`Settings` > `Notification`)

Additionally, on laptop devices:

- Setup Touch-ID (`System Settings` > `Touch ID & Password`)
- Register my payment cards and enable `hide-my-email` for payments (via the Apple _Wallet_ app)

## Apple Apps Preferences

First,
[disable System Integrity Protection (SIP)](/system/macos/INSTALL.md#enablingdisabling-sip-system-integrity-protection-on-macos)
(This is necessary to be able to setup Apple apps preferences via scripts).

Then, open a new terminal window and run the following shell command:

```sh
source <this-repo-path>/system/macos/apple-apps.sh
```

Then, [re-enable the SIP](/system/macos/INSTALL.md#enablingdisabling-sip-system-integrity-protection-on-macos) and
restart.

After that, the following manual steps remain...

- Open the **Mail**, **Notes**, **Photos**, and **Messages** apps and sync all content from iCloud

**on Mail**:

- sync all emails from mailboxes
- order the mail boxes as: _main_ - _secondary_ - _work_
- move the _Newsletter_ mail folder within the favorites list
- go to `Settings` > `Fonts & colors` and opt for warmer tones (Cantalupe / Salmon / Honeydew)

**on Notes**:

- sync all notes from iCloud
- set gallery view over list view
- go to `Settings` and set to sort notes by title
- go to `Settings` and uncheck to automatically sort checked items in a list
- go to `Settings` and enable touch-id to unlock notes (if applies)

**on Calendar**:

- select the wanted calendars
- go to `Settings` > `General` and set _start-time_ to _8:00_ and _end-time_ to _22:00_
- go to `Settings` > `General` and set the view to a _14 hours_ window
- go to `Settings` > `Alerts` and set to NOT show invitation messages in notification center
- go to `Settings` > `Alerts` and remove all default alerts (making sure it's the same for all calendars)
- go to `Settings` > `Advanced` and set to show events in year view
- go to `Settings` > `Advanced` and set to show week numbers

**on Safari**:

- open **Safari** and make sure the start-page does not have the _recently closed tabs_, _suggestions_, and _privacy
  report_ sections.

**on Finder**:

- go to `Settings` > `Sidebar` and remove _recent_, _applications_, and add the _home dir_
- go to `Settings` > `Tags` and delete all tags
- from the sidebar, add _Inbox_, _Resources_, and _Archive_ iCloud dirs
- from the sidebar, set the following order: _home_, _desktop_, _iCloud dirs_, _downloads_, _airdrop_

**on Contacts**:

- go to `Settings` > `General` and make sure the address format is set to "Italy"
- go to `Settings` > `Template` and add _Nickname_ and _Job Title_, and remove _Pronouns_ and _External links_

**on Photos**:

- sync all photos from iCloud

**on Messages**:

- sync all messages from iCloud

## Enabling/Disabling SIP (System Integrity Protection) on MacOS

To disable SIP, reboot the machine in recovery mode and run `csrutil disable` from a terminal window.

To reenable SIP, reboot the machine in recovery mode and run `csrutil enable` from a terminal window.

> [!NOTE]
>
> To [reboot the machine in recovery mode](https://support.apple.com/en-gb/guide/mac-help/mchl82829c17/mac), completely
> shut down the machine, then hold the power button until you see "loading options..." on screen. Then select "recovery
> mode".
