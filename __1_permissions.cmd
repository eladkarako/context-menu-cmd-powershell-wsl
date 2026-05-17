::@echo off
chcp 65001 1>nul 2>nul

pushd "%~sdp0"


goto MAIN


::---------------------------------------------------------------------------------------------------
:PROCEDURE_SET_OWNER_AND_PERMISSIONS
  set "OBJECT_NAME=%~1"
  "PsExec64.exe" -accepteula -nobanner -w "%CD%" -s "%CD%\SetACL.exe" -on "%OBJECT_NAME%" -ot reg -actn setowner -ownr "n:Administrators" -rec cont_obj
  timeout /t 1 1>nul 2>nul
  "PsExec64.exe" -accepteula -nobanner -w "%CD%" -s "%CD%\SetACL.exe" -on "%OBJECT_NAME%" -ot reg -actn ace -ace "n:Administrators;p:full" -rec cont_obj
  timeout /t 1 1>nul 2>nul
  echo.
  echo.
  goto :eof
::---------------------------------------------------------------------------------------------------


::---------------------------------------------------------------------------------------------------
:MAIN
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKLM\SOFTWARE\Classes\Directory\shell\cmd"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKLM\SOFTWARE\Classes\Directory\background\shell\cmd"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKLM\SOFTWARE\Classes\Drive\shell\cmd"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCU\SOFTWARE\Classes\Directory\shell\cmd"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCU\SOFTWARE\Classes\Directory\background\shell\cmd"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCU\SOFTWARE\Classes\Drive\shell\cmd"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCR\Directory\shell\cmd"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCR\Directory\background\shell\cmd"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCR\Drive\shell\cmd"

  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKLM\SOFTWARE\Classes\Directory\shell\cmd2"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKLM\SOFTWARE\Classes\Directory\background\shell\cmd2"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKLM\SOFTWARE\Classes\Drive\shell\cmd2"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCU\SOFTWARE\Classes\Directory\shell\cmd2"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCU\SOFTWARE\Classes\Directory\background\shell\cmd2"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCU\SOFTWARE\Classes\Drive\shell\cmd2"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCR\Directory\shell\cmd2"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCR\Directory\background\shell\cmd2"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCR\Drive\shell\cmd2"

  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKLM\SOFTWARE\Classes\Directory\shell\Powershell"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKLM\SOFTWARE\Classes\Directory\background\shell\Powershell"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKLM\SOFTWARE\Classes\Drive\shell\Powershell"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCU\SOFTWARE\Classes\Directory\shell\Powershell"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCU\SOFTWARE\Classes\Directory\background\shell\Powershell"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCU\SOFTWARE\Classes\Drive\shell\Powershell"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCR\Directory\shell\Powershell"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCR\Directory\background\shell\Powershell"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCR\Drive\shell\Powershell"
  
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKLM\SOFTWARE\Classes\Directory\shell\WSL"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKLM\SOFTWARE\Classes\Directory\background\shell\WSL"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKLM\SOFTWARE\Classes\Drive\shell\WSL"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCU\SOFTWARE\Classes\Directory\shell\WSL"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCU\SOFTWARE\Classes\Directory\background\shell\WSL"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCU\SOFTWARE\Classes\Drive\shell\WSL"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCR\Directory\shell\WSL"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCR\Directory\background\shell\WSL"
  call :PROCEDURE_SET_OWNER_AND_PERMISSIONS "HKCR\Drive\shell\WSL"


echo DONE.
timeout /t 10

