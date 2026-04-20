@echo off
chcp 65001 1>nul 2>nul
pushd "%~sdp0"

"reg.exe" import "%CD%\cleanup_cmd.reg"
"reg.exe" import "%CD%\cleanup_powershell.reg"
"reg.exe" import "%CD%\cleanup_wsl.reg"

echo DONE.

timeout /t 5