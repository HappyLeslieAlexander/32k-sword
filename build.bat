@echo off
setlocal

set "ROOT=%~dp0"
set "DIST=%ROOT%dist"
set "OUT=%DIST%\32k_sword_16392_infinite_durability.mcaddon"

if not exist "%DIST%" mkdir "%DIST%"
if exist "%OUT%" del /f /q "%OUT%"

powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; $root=$env:ROOT; $out=$env:OUT; $tmp=Join-Path $env:TEMP ('32k_addon_' + [guid]::NewGuid().ToString()); New-Item -ItemType Directory -Path $tmp | Out-Null; Copy-Item -Path (Join-Path $root 'TwoPower256Sword_BP') -Destination $tmp -Recurse; Copy-Item -Path (Join-Path $root 'TwoPower256Sword_RP') -Destination $tmp -Recurse; if(Test-Path (Join-Path $root 'README.txt')){Copy-Item (Join-Path $root 'README.txt') $tmp}; if(Test-Path (Join-Path $root 'BUILD_AND_INSTALL.md')){Copy-Item (Join-Path $root 'BUILD_AND_INSTALL.md') $tmp}; Compress-Archive -Path (Join-Path $tmp '*') -DestinationPath $out -Force; Remove-Item $tmp -Recurse -Force; Write-Host ('Built: ' + $out)"

pause
