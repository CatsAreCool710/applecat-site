# Where the versions differ

IRC itself, history, bouncers and scripts are the same everywhere, and so are nearly all commands and settings. A backup of one version opens in the others. This page has what is different, by the chapters of the guides. What isn't here works in the same way.

"The Linux desktop" is the version with windows, `applecat`. "The terminal" is `applecat-cli`, which is for Linux and the Mac.

## Getting started

- **Windows:** an installer, or a portable copy that runs from any folder. The other versions have no portable copy, but `--data FOLDER` keeps everything in a folder of your choice.
- **Mac:** a disk image. macOS refuses to open AppleCat the first time, as it isn't signed with a certificate from Apple. Go to Privacy & Security in System Settings and choose Open Anyway. You do that once.
- **Linux:** packages for Arch Linux, and archives to unpack for others. The desktop version and the terminal version are installed apart, and you can have both.
- **The terminal on a Mac:** Homebrew installs and updates it, with `brew install catsarecool710/applecat/applecat-cli`. It is apart from AppleCat for the Mac, and you can have both.
- **Checking a download:** the GitHub CLI can tell that a file was made by AppleCat's own workflow. The command for it is in Getting started for the Mac, the Linux desktop and the terminal, and in Updates and privacy for Windows.
- **The help:** F1 opens the guide on Windows, the Mac and the Linux desktop. The list of commands is on Shift+F1 on the Mac, Ctrl+Shift+/ on Windows and Ctrl+/ on the Linux desktop. In the terminal, F1 or `/guide` opens its guide, and `/help` lists the commands.
- **The first start:** a setup window on Windows, the Mac and the Linux desktop. The terminal asks for your nick, and whether you use a screen reader.
- **The guide on the Linux desktop** is shown in AppleCat when WebKitGTK is installed.
- **Starting by itself:** `/start_with_windows` on Windows, and `/start_at_login` on the Mac and the Linux desktop.

## Chatting

- **Terminal:** a new line in a message is Alt+Enter, and Shift+Enter elsewhere. `/topic` and Tab puts in the topic, so that you can change it. There is no menu for a message or a nick: everything in them is a command, such as `/reply`, `/react` and `/whois`.
- **Links and copying in the terminal:** go to a message with Alt+Up, or take the newest one. Alt+L opens its link, Alt+U copies the link, and Alt+C copies the message. Alt+M marks the first of several. Without a desktop to open a browser, the whole link is shown.
- **Where copied text goes in the terminal:** to the computer that you sit at, also over SSH, if its terminal allows that. On a text console of Linux, `/copy` puts it on Fenrir's own clipboard, and Fenrir+V pastes it.
- **Suggestions and spelling:** the terminal shows no suggestions while you type and doesn't check spelling. Tab completes nicks, commands, channels and emoji names. On the Linux desktop, spelling needs the hunspell dictionaries of your languages.
- **Buffers in the terminal** have numbers. Number 1 is there before any network, for what AppleCat itself says.
- **Questions in the terminal** about something risky want the whole word yes.
- **GNU Screen and tmux:** the terminal version goes on in them when you leave. `/set away_when_detached on` marks you as away meanwhile.

## With a screen reader

- **Windows:** NVDA, JAWS, Narrator, ZoomText and System Access.
- **Mac:** VoiceOver.
- **Linux desktop:** Orca and Cthulhu. With Orca 49 or later, or with Cthulhu, you also hear AppleCat while another program is in front.
- **Terminal:** Fenrir, Orca 49 or later and Cthulhu read what comes on the screen by themselves, so AppleCat leaves that to them. It only speaks while it isn't on the screen, such as in another window of tmux. `/set screen_reader on` leaves out what would be read again and again, such as the status bar. Of Fenrir, it speaks through the newer one, which is written in Go.
- **Terminal on a Mac:** VoiceOver reads what comes on the screen, and AppleCat leaves that to it.
- **Choosing one:** on Linux, Speak through in Settings or `/set speech_through` chooses the screen reader when several are running.

## Speech, sounds and notifications

- **The fallback voice** is one of Windows' own, one of the Mac's own, or that of Speech Dispatcher on Linux. It is off at first everywhere. On the Mac it only speaks while VoiceOver is off. In the terminal it also reads what comes on the screen.
- **Speech in the background** is turned on and off with Ctrl+F5, and with Option+F5 on the Mac. In the terminal, `/set speech_background` does it.
- **What plays sounds on Linux** is found by AppleCat itself. You can choose PipeWire, PulseAudio or ALSA instead.
- **Over SSH**, the sounds of the terminal version would play on the other computer. So your terminal's bell rings for mentions and private messages instead, and `/set ssh_sounds` changes that. Notifications go to your own terminal, if it can show them.
- **How many wait** is on the button in the taskbar, on the icon in the Dock on the Mac, and on Linux on the icon in the dock or panel, where the desktop can show it. The terminal shows the count in its title. The settings for it are `taskbar_count` and `flash_taskbar`, and `dock_count` and `dock_bounce` on the Mac.
- **Fenrir's notifications:** on Linux, mentions and private messages go into them too, and Fenrir+Control+N lists them. `/set fenrir_notifications` says when.
- **Replying in a notification** works on Windows and the Mac, and on Linux where the desktop has a box for it.

## How it looks

- **Terminal:** the size of the text and the font are those of your terminal. Colors and color themes are the same as elsewhere, in as many colors as your terminal has. There is no background picture, no pictures of people and no tabs. Pictures in messages are links.
- **The top line in the terminal** has the topic, or the name of the buffer where there is no topic. `/set topic_bar_parts` says what else is in it, such as who is typing.
- **Splits** show several buffers at once in every version. Windows, the Mac and the Linux desktop have up to four, and the terminal as many as fit. In the terminal, `/buffer split` makes one and F6 goes to the next. There are no splits if you chose the plain layout with `/set terminal_layout plain`. Elsewhere F6 goes through the parts of the window, and Ctrl+F6, or Command+F6, from one split to the next.
- **A window of its own** for a buffer is there on Windows, the Mac and the Linux desktop.
- **Always on top** is there on Windows and the Mac. On Linux, the desktop does that.
- **Menu bar:** only Windows lets you hide it with `/set show_menubar off`. Alt or F10 brings it back.
- **Title bar:** on Linux it has the colors of your theme only where the desktop leaves it to programs, as GNOME does.
- **Contrast:** AppleCat follows a contrast theme of Windows, and Increase contrast on the Mac. Every version has a high contrast of its own too.
- **Graphics card:** the Mac always draws with it. On Windows and Linux it can be turned off. On Linux that counts from the next start.
- **Where windows open:** on the Linux desktop, windows come back in their size, and the desktop chooses the place.
- **Buttons below the message box:** on the Mac, Tab reaches them when Keyboard navigation is on in System Settings.

## Networks

- **Lists and forms** are windows on Windows, the Mac and the Linux desktop. In the terminal, `/network`, `/server` and `/channel` add, change and remove everything. They work in the other versions too.

## Encryption and files

- **Off-the-Record** comes with AppleCat on Windows. On the Mac and on Linux it needs libotr, such as `brew install libotr` with Homebrew, or the package of your distribution.
- **Files that people send you** are marked as coming from others on Windows and the Mac, so the system warns you before a program among them opens. Linux has no such mark.

## Making it your own

- **Keys on the Mac:** Command in place of Ctrl, and Option in place of Alt. Some belong to macOS, so a few are others. The [Mac's own list](../mac/keys/) has all of them.
- **Keys in the terminal** are a list of their own, since a terminal doesn't pass on all keys. They have Ctrl and Alt on a Mac too, where Alt is Option once the terminal's own settings say so. The line you type in also has the keys of your shell, and those in `~/.inputrc`.
- **Keys of the two Linux versions** are kept apart, so changing one in the terminal leaves the desktop's alone.
- **Writing scripts in the terminal:** it has no editor for them. `/script new` makes one and says where the file is.
- **Running programs:** `/exec` uses the Command Prompt or PowerShell on Windows, and `/bin/sh` elsewhere.
- **Plugins** can be for some systems only, and say so. Scripts work everywhere, unless theirs says something else.
- **Windows of a script or plugin** are numbered lines in the terminal. Type a number to choose one.

## Updates and privacy

- **Windows and the Mac:** AppleCat looks for updates and installs them when you say so. On the Mac, macOS can want you to allow App Management in Privacy & Security for that.
- **Linux, and the terminal on a Mac:** your package manager updates AppleCat, or you download the new one. On the Mac that is Homebrew. Scripts and plugins are updated in AppleCat everywhere.
- **Settings and history** are in `%APPDATA%\AppleCat` on Windows, in `~/Library/Application Support/AppleCat` on the Mac, and in `~/.local/share/applecat` on Linux. On Linux, the desktop and the terminal version share them, and one of them runs at a time. On a Mac, the terminal version has its own in `~/Library/Application Support/applecat-cli`, and both can run at once.
- **Passwords** are encrypted by Windows, or with a key that is in the Mac's keychain or in the keyring of your Linux desktop. On a Linux computer without a keyring, systemd protects the key, from its version 256 on. If that isn't there either, AppleCat asks where to save them: in its folder, there and locked with a password of your own, or nowhere. In a portable copy on Windows and in the terminal of a Mac, the key is in AppleCat's folder at first. In all of these, except for AppleCat installed on Windows and the Mac app, `/set secret_storage` changes that later.

## History and logs

- **Importing old logs** is a window in the Tools menu on Windows, the Mac and the Linux desktop. In the terminal, `/import_log` does it, and at first only says what is in the log.

## Keyboard shortcuts

- **Exit:** Alt+F4 on Windows, Command+Q on the Mac, and Ctrl+Q on the Linux desktop. In the terminal, `/quit` leaves AppleCat. In the other versions, `/quit` only leaves the network.
- **Read as text:** Ctrl+Shift+Y on Windows and the Linux desktop, and Shift+F4 on the Mac.
- **Reopen the closed buffer:** Ctrl+Shift+T, or Command+Shift+T on the Mac, and `/reopen` in the terminal. On the Mac, Command+W in a buffer's own window puts it back in the main window. In the main window it closes the buffer, or the window if you chose that in Settings. What Ctrl+W does is a choice on Windows and the Linux desktop too. In the terminal, it deletes a word.
- **Redo:** Ctrl+Y on Windows, Ctrl+Shift+Z on the Linux desktop, and Command+Shift+Z on the Mac.
- **Tabs in Settings:** Ctrl+Tab on Windows and the Linux desktop. On the Mac, Control+Tab, or Command+Shift and a bracket.
- **Last private chat:** Ctrl+Q on Windows, Ctrl+D on the Linux desktop, Command+D on the Mac, and Alt+Q in the terminal. Pressed again, it goes to the one before, and after the last one back to where you were.
- **The next buffer:** Ctrl+Tab, or Control+Tab on the Mac, and Alt+Right in the terminal.
- **The last ten messages:** Ctrl, or Command on the Mac, and a number. In the terminal, Alt+Up and Alt+Down read message by message. With Ctrl+Shift, or Option+Shift on the Mac, the number copies the message in the other format, goes to it when pressed twice, and opens its link when pressed three times.
- **Buffers 11 to 20:** Alt+Shift and a number on Windows and the Linux desktop, Command+Option and a number on the Mac. Use 1 for buffer 11 and 0 for buffer 20. For later ones, use Go to buffer or type `/21` and so on.
