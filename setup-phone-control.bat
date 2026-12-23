@echo off
REM Phone-control setup: installs scrcpy (includes adb) and checks the Pixel connection.
cd /d "%~dp0"
echo === Installing scrcpy (includes adb) from the winget community source ===
echo If winget asks you to agree to source terms, read them and answer yourself.
winget install --exact --id Genymobile.scrcpy --source winget

set "LINKS=%LOCALAPPDATA%\Microsoft\WinGet\Links"
set "PATH=%LINKS%;%PATH%"

echo. > setup-log.txt
echo === scrcpy version === >> setup-log.txt
scrcpy --version >> setup-log.txt 2>&1
echo === adb version === >> setup-log.txt
adb version >> setup-log.txt 2>&1
echo === connected devices (phone must show "device", not "unauthorized") === >> setup-log.txt
adb devices -l >> setup-log.txt 2>&1
echo === phone model / Android version === >> setup-log.txt
adb shell getprop ro.product.model >> setup-log.txt 2>&1
adb shell getprop ro.build.version.release >> setup-log.txt 2>&1

type setup-log.txt
echo.
echo Starting phone mirror window (close it any time to stop)...
start "" scrcpy --window-title "Pixel mirror" --stay-awake
pause
