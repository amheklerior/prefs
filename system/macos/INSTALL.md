# MacOS System Settings

This guide walks through setting up macOS system preferences and Apple apps on a new machine. Most settings are automated via shell scripts; a handful of manual steps are required for accounts, security features, and individual Apple app configuration.

## System Preferences

A good deal of system-wide preferences has been automated into the [`system/macos/defaults.sh` script](/system/macos/defaults.sh). The script will set:

- set language, region, and timezone settings
- set automatic download of system updates
- set automatic installation of critical updates
- set power management settings
- set UI and appearence preferences
- set screens, keyboard, mouse, trackpad, and other devide settings
- set audio and sounds settings
- disables unused systems like Siri, Spotlight indexing, etc
- ensure the Dock never appears
- set other quality of life niceties

To apply all these macos preferences, run the following command in a shell:

```sh
source <this-repo-path>/system/macos/osx-prefs.sh
```

Then restart the system, to make sure all settings are applied.

After this, a few manual steps remains...

### Connect internet accounts

Go to `System Settings` > `Internet Accounts` and add the following accounts:

- my main personal google account for email and calendar
- my secondary yahoo account for emails only
- (optionally) my work account for emails and calendar

### Setup touch id

Go to `System Settings` > `Touch ID & Password`, and register 3 alternative fingerprints.

### Setup Apple Wallet

Open the Apple Wallet app and register all payment cards, one by one.

Make sure to enable `hide-my-email` for payments via Apple Wallet.  

⚠️ _**NOTE**. This is only relevant on laptop devices._

### Enable FileVault disk encryption

Go to `System Settings` > `Privacy & Security` > `FileVault`, and turn it on.

Make sure to encrypt and save the recovery-key on the [secrets repository](https://github.com/Amheklerior/secrets).

### Final Touches

- Enable and configure **Apple Intelligence**
- Go to `Settings` > `Displays` and set an appropriate display resolution (_more space_ on macbook air)
- Go to `Settings` > `Wallpaper`, add the wallpaper directory and set wallpaper rotation.
- Go to `Settings` > `Screen Saver` and disable screen saver.
- Go to `Settings` > `Accessibility` > `Display` and enable grayscale color filtering (second notch).
- Go to `Settings` > `Notification` and set system and apps notifications.

## Apple Apps Preferences

First, [disable System Integrity Protection (SIP)](/system/macos/INSTALL.md#enablingdisabling-sip-system-integrity-protection-on-macos) (This is necessary to be able to setup Apple apps preferences via scripts).

Then, open a new terminal window and run the following shell command:

```sh
source <this-repo-path>/system/macos/apple-apps.sh
```

Then, [re-eneble the SIP](/system/macos/INSTALL.md#enablingdisabling-sip-system-integrity-protection-on-macos) and restart.

After that, the following manual steps remains...

### Mail

Open **Apple Mail** app to connect with the accounts and sync all mails. Then, do the following:

- Order the mail boxes as: _main_ - _secondary_ - _work_
- Move the _Newsletter_ mail folder within the favorites list
- Go to `Settings` > `Fonts & colors` and opt for warmer tones (Cantalupe / Salmon / Honeydew)

### Notes

Open **Apple Notes** app to sync all notes from iCloud. Then do the following:

- Set gallery view over list view
- Go to `Settings` and set to sort notes by title
- Go to `Settings` and uncheck to automatically sort checked items in a list
- Go to `Settings` and enable touch-id to unlock notes (if applies)

### Calendar

Open **Apple Calendar** app to connect with the accounts. Then do the following:

- Select the wanted calendars
- Go to `Settings` > `General` and set _start-time_ to _8:00_ and _end-time_ to _22:00_
- Go to `Settings` > `General` and set the view to a _14 hours_ window
- Go to `Settings` > `Alerts` and set to NOT show invitation messages in notification center
- Go to `Settings` > `Alerts` and remove all default alerts (making sure it's the same for all calendars)
- Go to `Settings` > `Advanced` and set to show events in year view
- Go to `Settings` > `Advanced` and set to show week numbers

### Safari

Open **Apple Safari** browser and make sure the start-page does not have the _recently closed tabs_, _suggestions_, and _privacy report_ sections.

### Finder

Open a **Finder** window and do the following:

- Go to `Settings` > `Sidebar` and remove _recent_, _applications_, and add the _home dir_
- Go to `Settings` > `Tags` and delete all tags
- From the sidebar, add _Inbox_, _Recources_, and _Archive_ iCloud dirs
- From the sidebar, set the following order: _home_, _desktop_, _documents_, _downloads_, _airdrop_

### Contacts

Open **Apple Contact** app to sync all contacts from iCloud. Then do the following:

- Go to `Settings` > `General` and make sure the address format is set to "Italy"
- Go to `Settings` > `Template` and add _Nickname_ and _Job Title_, and remove _Pronouns_ and _External links_

### Messages

Open **Apple Messages** app to sync all messages from iCloud.

### Photos

Open **Apple Photos** app to sync all photos from iCloud.

## Enabling/Disabling SIP (System Integrity Protection) on MacOS

To disable SIP, reboot the machine in recovery mode and run `csrutil disable` from a terminal window.

To reenable SIP, reboot the machine in recovery mode and run `csrutil enable` from a terminal window.

_**NOTE**. To [reboot the machine in recovery mode](https://support.apple.com/en-gb/guide/mac-help/mchl82829c17/mac), completely shut down the machine, then hold the power button until you see "loading options..." on screen. Then select "recovery mode"._