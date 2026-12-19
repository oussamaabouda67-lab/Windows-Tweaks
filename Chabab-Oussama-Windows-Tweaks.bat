@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Chabab Oussama - Windows Tweaks
color 0B

:: ============================================================
::  Chabab Oussama - Windows Tweaks
::  Author : Chabab Oussama
::  GitHub : https://github.com/oussamaabouda67-lab
::  License: MIT
:: ============================================================

set "AUTHOR=Chabab Oussama"
set "GITHUB=https://github.com/oussamaabouda67-lab"
set "VERSION=1.0.0"

:: ---------- Administrator check ----------
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo   Requesting Administrator privileges...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

cd /d "%~dp0"

:: ---------- Logging ----------
set "LOGDIR=%~dp0logs"
if not exist "%LOGDIR%" mkdir "%LOGDIR%" >nul 2>&1
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd"') do set "TODAY=%%i"
set "LOG=%LOGDIR%\tweaks_%TODAY%.log"
>>"%LOG%" echo ===== Session started %TODAY% %time% - v%VERSION% =====

:: ============================================================
:MENU
cls
call :banner
echo    [1]  Full Auto Optimization      - recommended
echo    [2]  Clean junk and temp files
echo    [3]  Repair Windows              - SFC + DISM + disk scan
echo    [4]  Performance tweaks
echo    [5]  Privacy and debloat tweaks
echo    [6]  Fix network problems
echo    [7]  Optimize drive              - TRIM or defrag
echo    [8]  Reset Windows Update components
echo    [9]  Create restore point
echo    [0]  Undo tweaks - restore defaults
echo    [S]  System information
echo    [G]  Open author GitHub
echo    [X]  Exit
echo.
choice /c 1234567890SGX /n /m "   Select an option: "
set "C=%errorlevel%"

if "%C%"=="1"  goto AUTO
if "%C%"=="2"  ( call :do_clean   & goto DONE )
if "%C%"=="3"  ( call :do_repair  & goto DONE )
if "%C%"=="4"  ( call :do_perf    & goto DONE )
if "%C%"=="5"  ( call :do_privacy & goto DONE )
if "%C%"=="6"  ( call :do_network & goto DONE )
if "%C%"=="7"  ( call :do_disk    & goto DONE )
if "%C%"=="8"  ( call :do_wureset & goto DONE )
if "%C%"=="9"  ( call :do_restore & goto DONE )
if "%C%"=="10" ( call :do_undo    & goto DONE )
if "%C%"=="11" ( call :do_info    & goto DONE )
if "%C%"=="12" ( start "" "%GITHUB%" & goto MENU )
if "%C%"=="13" goto EXIT
goto MENU

:DONE
echo.
echo   ------------------------------------------------------------
echo   Finished. Details saved in: %LOG%
echo   ------------------------------------------------------------
pause
goto MENU

:: ============================================================
:AUTO
cls
call :banner
echo   Full Auto Optimization will:
echo     - Create a restore point
echo     - Clean junk files
echo     - Apply performance tweaks
echo     - Apply privacy and debloat tweaks
echo     - Flush network caches
echo     - Optimize the system drive
echo.
choice /c YN /n /m "   Continue? [Y/N]: "
if errorlevel 2 goto MENU

call :do_restore
call :do_clean
call :do_perf
call :do_privacy
call :do_network_light
call :do_disk

echo.
choice /c YN /n /m "   Also run deep repair - SFC and DISM, 10-30 min? [Y/N]: "
if errorlevel 2 goto AUTO_END
call :do_repair

:AUTO_END
echo.
echo   ============================================================
echo   All done. A restart is recommended to apply every change.
echo   ============================================================
choice /c YN /n /m "   Restart now? [Y/N]: "
if errorlevel 2 goto MENU
shutdown /r /t 5 /c "Chabab Oussama Windows Tweaks - restarting"
exit /b

:: ============================================================
::  CLEANUP
:: ============================================================
:do_clean
echo.
call :step "Cleaning user temp files"
del /f /s /q "%TEMP%\*" >nul 2>&1
for /d %%D in ("%TEMP%\*") do rd /s /q "%%D" >nul 2>&1

call :step "Cleaning Windows temp files"
del /f /s /q "%SystemRoot%\Temp\*" >nul 2>&1
for /d %%D in ("%SystemRoot%\Temp\*") do rd /s /q "%%D" >nul 2>&1

call :step "Clearing thumbnail cache"
del /f /q "%LocalAppData%\Microsoft\Windows\Explorer\thumbcache_*.db" >nul 2>&1

call :step "Clearing Windows Update download cache"
net stop wuauserv >nul 2>&1
net stop bits >nul 2>&1
del /f /s /q "%SystemRoot%\SoftwareDistribution\Download\*" >nul 2>&1
for /d %%D in ("%SystemRoot%\SoftwareDistribution\Download\*") do rd /s /q "%%D" >nul 2>&1
net start bits >nul 2>&1
net start wuauserv >nul 2>&1

call :step "Clearing error reports and crash dumps"
del /f /s /q "%ProgramData%\Microsoft\Windows\WER\ReportQueue\*" >nul 2>&1
del /f /s /q "%ProgramData%\Microsoft\Windows\WER\ReportArchive\*" >nul 2>&1
del /f /q "%SystemRoot%\Minidump\*" >nul 2>&1
del /f /q "%SystemRoot%\MEMORY.DMP" >nul 2>&1

call :step "Emptying Recycle Bin"
powershell -NoProfile -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue" >nul 2>&1

call :step "Flushing DNS cache"
ipconfig /flushdns >nul 2>&1
exit /b

:: ============================================================
::  REPAIR
:: ============================================================
:do_repair
echo.
call :step "DISM - restoring component store health, please wait"
DISM /Online /Cleanup-Image /RestoreHealth
call :step "SFC - scanning and repairing system files, please wait"
sfc /scannow
call :step "DISM - cleaning superseded components"
DISM /Online /Cleanup-Image /StartComponentCleanup
call :step "Online disk scan - read only"
chkdsk %SystemDrive% /scan
exit /b

:: ============================================================
::  PERFORMANCE
:: ============================================================
:do_perf
echo.
call :step "Activating High Performance power plan"
powercfg /setactive SCHEME_MIN >nul 2>&1
if errorlevel 1 (
    for /f "tokens=4" %%G in ('powercfg -duplicatescheme 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c 2^>nul') do powercfg /setactive %%G >nul 2>&1
)

call :step "Disabling transparency and window animations"
call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0
call :reg "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0
call :reg "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 50

call :step "Removing startup delay"
call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Serialize" /v StartupDelayInMSec /t REG_DWORD /d 0

call :step "Disabling Game DVR background recording"
call :reg "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0
call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 0

call :step "Disabling background apps"
call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v GlobalUserDisabled /t REG_DWORD /d 1

call :step "Faster shutdown timeouts"
call :reg "HKLM\SYSTEM\CurrentControlSet\Control" /v WaitToKillServiceTimeout /t REG_SZ /d 5000
call :reg "HKCU\Control Panel\Desktop" /v WaitToKillAppTimeout /t REG_SZ /d 5000
call :reg "HKCU\Control Panel\Desktop" /v HungAppTimeout /t REG_SZ /d 4000

call :step "Improving foreground responsiveness"
call :reg "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v SystemResponsiveness /t REG_DWORD /d 10

call :step "Optimizing NTFS - disabling last access timestamps"
fsutil behavior set disablelastaccess 1 >nul 2>&1

echo.
echo   Note: High Performance plan uses more battery on laptops.
echo   Use option [0] to go back to the Balanced plan.
exit /b

:: ============================================================
::  PRIVACY / DEBLOAT
:: ============================================================
:do_privacy
echo.
call :step "Disabling advertising ID and tailored experiences"
call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v Enabled /t REG_DWORD /d 0
call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\Privacy" /v TailoredExperiencesWithDiagnosticDataEnabled /t REG_DWORD /d 0

call :step "Disabling suggestions, tips and silent app installs"
set "CDM=HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager"
call :reg "%CDM%" /v SubscribedContent-338388Enabled /t REG_DWORD /d 0
call :reg "%CDM%" /v SubscribedContent-338389Enabled /t REG_DWORD /d 0
call :reg "%CDM%" /v SubscribedContent-353694Enabled /t REG_DWORD /d 0
call :reg "%CDM%" /v SubscribedContent-353696Enabled /t REG_DWORD /d 0
call :reg "%CDM%" /v SilentInstalledAppsEnabled /t REG_DWORD /d 0
call :reg "%CDM%" /v SystemPaneSuggestionsEnabled /t REG_DWORD /d 0
call :reg "%CDM%" /v SoftLandingEnabled /t REG_DWORD /d 0
call :reg "%CDM%" /v RotatingLockScreenOverlayEnabled /t REG_DWORD /d 0
call :reg "%CDM%" /v OemPreInstalledAppsEnabled /t REG_DWORD /d 0
call :reg "%CDM%" /v PreInstalledAppsEnabled /t REG_DWORD /d 0

call :step "Reducing telemetry"
call :reg "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0
sc config DiagTrack start= disabled >nul 2>&1
sc stop DiagTrack >nul 2>&1
sc config dmwappushservice start= disabled >nul 2>&1
sc stop dmwappushservice >nul 2>&1

call :step "Disabling web results in Start search"
call :reg "HKCU\Software\Policies\Microsoft\Windows\Explorer" /v DisableSearchBoxSuggestions /t REG_DWORD /d 1
exit /b

:: ============================================================
::  NETWORK
:: ============================================================
:do_network
echo.
call :step "Flushing DNS and re-registering"
ipconfig /flushdns >nul 2>&1
ipconfig /registerdns >nul 2>&1
call :step "Resetting Winsock"
netsh winsock reset >nul 2>&1
call :step "Resetting TCP/IP stack"
netsh int ip reset >nul 2>&1
call :step "Resetting TCP auto-tuning to normal"
netsh int tcp set global autotuninglevel=normal >nul 2>&1
echo.
echo   Restart the PC to finish the network reset.
exit /b

:do_network_light
echo.
call :step "Flushing DNS and ARP caches"
ipconfig /flushdns >nul 2>&1
arp -d * >nul 2>&1
exit /b

:: ============================================================
::  DISK
:: ============================================================
:do_disk
echo.
call :step "Optimizing %SystemDrive% - TRIM for SSD, defrag for HDD"
defrag %SystemDrive% /O
exit /b

:: ============================================================
::  WINDOWS UPDATE RESET
:: ============================================================
:do_wureset
echo.
call :step "Stopping update services"
net stop wuauserv >nul 2>&1
net stop cryptSvc >nul 2>&1
net stop bits >nul 2>&1
net stop msiserver >nul 2>&1
call :step "Renaming update cache folders"
if exist "%SystemRoot%\SoftwareDistribution.bak" rd /s /q "%SystemRoot%\SoftwareDistribution.bak" >nul 2>&1
if exist "%SystemRoot%\System32\catroot2.bak" rd /s /q "%SystemRoot%\System32\catroot2.bak" >nul 2>&1
ren "%SystemRoot%\SoftwareDistribution" SoftwareDistribution.bak >nul 2>&1
ren "%SystemRoot%\System32\catroot2" catroot2.bak >nul 2>&1
call :step "Starting update services"
net start msiserver >nul 2>&1
net start bits >nul 2>&1
net start cryptSvc >nul 2>&1
net start wuauserv >nul 2>&1
exit /b

:: ============================================================
::  RESTORE POINT
:: ============================================================
:do_restore
echo.
call :step "Creating system restore point"
powershell -NoProfile -Command "try { Enable-ComputerRestore -Drive $env:SystemDrive -ErrorAction Stop; Checkpoint-Computer -Description 'ChababOussama_WindowsTweaks' -RestorePointType MODIFY_SETTINGS -ErrorAction Stop; Write-Host '   Restore point created.' } catch { Write-Host '   Could not create restore point - Windows allows one per 24h or protection is off.' }"
exit /b

:: ============================================================
::  UNDO
:: ============================================================
:do_undo
echo.
call :step "Restoring Balanced power plan"
powercfg /setactive SCHEME_BALANCED >nul 2>&1

call :step "Restoring visual effects and timeouts"
call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 1
call :reg "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 1
call :reg "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 400
call :reg "HKLM\SYSTEM\CurrentControlSet\Control" /v WaitToKillServiceTimeout /t REG_SZ /d 5000
call :reg "HKCU\Control Panel\Desktop" /v WaitToKillAppTimeout /t REG_SZ /d 20000
call :reg "HKCU\Control Panel\Desktop" /v HungAppTimeout /t REG_SZ /d 5000
call :reg "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v SystemResponsiveness /t REG_DWORD /d 20
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Serialize" /v StartupDelayInMSec /f >nul 2>&1

call :step "Restoring Game DVR and background apps"
call :reg "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 1
call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v GlobalUserDisabled /f >nul 2>&1

call :step "Restoring privacy defaults"
call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v Enabled /t REG_DWORD /d 1
call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\Privacy" /v TailoredExperiencesWithDiagnosticDataEnabled /t REG_DWORD /d 1
set "CDM=HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager"
call :reg "%CDM%" /v SystemPaneSuggestionsEnabled /t REG_DWORD /d 1
call :reg "%CDM%" /v SoftLandingEnabled /t REG_DWORD /d 1
call :reg "%CDM%" /v SilentInstalledAppsEnabled /t REG_DWORD /d 1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /f >nul 2>&1
reg delete "HKCU\Software\Policies\Microsoft\Windows\Explorer" /v DisableSearchBoxSuggestions /f >nul 2>&1

call :step "Restoring telemetry services"
sc config DiagTrack start= auto >nul 2>&1
sc start DiagTrack >nul 2>&1
sc config dmwappushservice start= demand >nul 2>&1

call :step "Restoring NTFS last access behavior"
fsutil behavior set disablelastaccess 2 >nul 2>&1

echo.
echo   Defaults restored. Restart the PC to apply everything.
exit /b

:: ============================================================
::  SYSTEM INFO
:: ============================================================
:do_info
echo.
powershell -NoProfile -Command "$o=Get-CimInstance Win32_OperatingSystem; $c=Get-CimInstance Win32_Processor; $d=Get-PSDrive C; 'OS   : '+$o.Caption+' '+$o.Version; 'CPU  : '+$c.Name; 'RAM  : '+[math]::Round($o.TotalVisibleMemorySize/1MB,1)+' GB total, '+[math]::Round($o.FreePhysicalMemory/1MB,1)+' GB free'; 'Disk : '+[math]::Round($d.Free/1GB,1)+' GB free on C:'"
exit /b

:: ============================================================
::  HELPERS
:: ============================================================
:banner
echo.
echo   ============================================================
echo      CHABAB OUSSAMA  -  WINDOWS TWEAKS            v%VERSION%
echo      Optimize  .  Repair  .  Stabilize
echo   ------------------------------------------------------------
echo      GitHub: %GITHUB%
echo   ============================================================
echo.
exit /b

:step
echo   [*] %~1
>>"%LOG%" echo [%time%] %~1
exit /b

:reg
reg add %* /f >nul 2>&1
if errorlevel 1 (>>"%LOG%" echo    [FAIL] reg add %*) else (>>"%LOG%" echo    [ OK ] reg add %*)
exit /b

:EXIT
>>"%LOG%" echo ===== Session ended %time% =====
endlocal
exit /b
