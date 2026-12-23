@echo off
REM Adds a "Pixel Mirror" Start menu shortcut for scrcpy. Writes the result to shortcut-log.txt.
cd /d "%~dp0"
set "EXE=%LOCALAPPDATA%\Microsoft\WinGet\Packages\Genymobile.scrcpy_Microsoft.Winget.Source_8wekyb3d8bbwe\scrcpy-win64-v5.0.1\scrcpy.exe"
set "LNK=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Pixel Mirror.lnk"
echo EXE=%EXE% > shortcut-log.txt
if exist "%EXE%" (echo scrcpy.exe found >> shortcut-log.txt) else (echo scrcpy.exe NOT FOUND >> shortcut-log.txt)
powershell -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut($env:LNK); $s.TargetPath=$env:EXE; $s.Arguments='--window-title PixelMirror --stay-awake'; $s.WorkingDirectory=(Split-Path $env:EXE); $s.Save()" >> shortcut-log.txt 2>&1
if exist "%LNK%" (echo Shortcut created: Pixel Mirror >> shortcut-log.txt) else (echo Shortcut FAILED >> shortcut-log.txt)
type shortcut-log.txt
pause
