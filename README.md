# Pixel Mirror

Mirror and control an Android phone (tested with a Pixel) from a Windows laptop, using [scrcpy](https://github.com/Genymobile/scrcpy) and adb.

## Set up
1. On the phone, turn on **Developer options → USB debugging** and connect it by USB.
2. Double-click `setup-phone-control.bat`. It installs scrcpy with winget, checks the connection and opens the mirror window. Approve the prompt on the phone.
3. Optional: double-click `add-start-menu-shortcut.bat` to add **Pixel Mirror** to the Start menu.

The shortcut script points at scrcpy v5.0.1. After an update, change the version in its `EXE` line.

Turn USB debugging off when you aren't using it. Anyone at a computer the phone trusts can control it.
