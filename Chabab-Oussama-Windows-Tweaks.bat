@echo off
setlocal EnableExtensions
title Administrator: Chabab Oussama - Windows Tweaks
color 07

:: ============================================================
::  Chabab Oussama - Windows Tweaks
::  Author : Chabab Oussama
::  GitHub : https://github.com/oussamaabouda67-lab
::  License: MIT
:: ============================================================

set "AUTHOR=Chabab Oussama"
set "GITHUB=https://github.com/oussamaabouda67-lab"
set "VERSION=1.2.0"

:: ---------- Administrator check ----------
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo   Requesting Administrator privileges...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

cd /d "%~dp0"

:: ---------- ANSI colors ----------
for /f %%a in ('echo prompt $E^| cmd') do set "ESC=%%a"
set "CY=%ESC%[96m"
set "GR=%ESC%[92m"
set "YL=%ESC%[93m"
set "RD=%ESC%[91m"
set "W=%ESC%[0m"

:: ---------- Logging ----------
set "LOGDIR=%~dp0logs"
if not exist "%LOGDIR%" mkdir "%LOGDIR%" >nul 2>&1
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd"') do set "TODAY=%%i"
set "LOG=%LOGDIR%\tweaks_%TODAY%.log"
>>"%LOG%" echo ===== Session started %TODAY% %time% - v%VERSION% =====

:: ============================================================
::  MAIN MENU
:: ============================================================
:MAIN
cls
call :banner
echo %GR%[0] Create Restore Point%W%
echo [1] Optimize OS
echo [2] Disk Tools
echo [3] Advanced Tools
echo [4] Repair OS
echo [5] Security ^& Privacy
echo [6] Drivers Manager ^(Updates ^& Backup^)
echo [7] Silent Apps Installer ^(Winget^)
echo [8] Windows Maintenance Tools
echo [9] User Accounts Manager
echo [10] Windows Tweaks ^(Performance ^& UI^)
echo [11] Windows ^& Office Licensing %GR%[NEW]%W%
echo.
echo [A] About
echo %RD%[E]%W% Exit
echo.
echo %CY%------------------------------------------------------------%W%
set "X="
set /p "X=%YL%Enter your choice: %W%"
if /i "%X%"=="0"  ( call :do_restore & pause & goto MAIN )
if /i "%X%"=="1"  goto M_OPT
if /i "%X%"=="2"  goto M_DISK
if /i "%X%"=="3"  goto M_ADV
if /i "%X%"=="4"  goto M_REPAIR
if /i "%X%"=="5"  goto M_SEC
if /i "%X%"=="6"  goto M_DRV
if /i "%X%"=="7"  goto M_APPS
if /i "%X%"=="8"  goto M_MAINT
if /i "%X%"=="9"  goto M_USERS
if /i "%X%"=="10" goto M_TWEAK
if /i "%X%"=="11" goto M_LIC
if /i "%X%"=="A"  goto ABOUT
if /i "%X%"=="E"  goto EXIT
goto MAIN

:: ============================================================
::  [1] OPTIMIZE OS
:: ============================================================
:M_OPT
cls
call :banner "Optimize OS"
echo [1] Full Auto Optimization - recommended
echo [2] Clean junk and temp files
echo [3] Performance tweaks
echo [4] Optimize drive - TRIM or defrag
echo [5] Undo performance and privacy tweaks
echo.
echo %RD%[B]%W% Back
echo.
echo %CY%------------------------------------------------------------%W%
set "X="
set /p "X=%YL%Enter your choice: %W%"
if /i "%X%"=="1" ( call :do_auto & goto M_OPT )
if /i "%X%"=="2" ( call :do_clean & pause & goto M_OPT )
if /i "%X%"=="3" ( call :do_perf & pause & goto M_OPT )
if /i "%X%"=="4" ( call :do_disk & pause & goto M_OPT )
if /i "%X%"=="5" ( call :do_undo & pause & goto M_OPT )
if /i "%X%"=="B" goto MAIN
goto M_OPT

:: ============================================================
::  [2] DISK TOOLS
:: ============================================================
:M_DISK
cls
call :banner "Disk Tools"
echo [1] Check disk - read only scan
echo [2] Check disk - fix errors, needs restart
echo [3] Optimize drive - TRIM or defrag
echo [4] Disk health status
echo [5] List volumes and free space
echo [6] Open Disk Cleanup
echo [7] Open Disk Management
echo.
echo %RD%[B]%W% Back
echo.
echo %CY%------------------------------------------------------------%W%
set "X="
set /p "X=%YL%Enter your choice: %W%"
if /i "%X%"=="1" ( call :step "Online disk scan" & chkdsk %SystemDrive% /scan & pause & goto M_DISK )
if /i "%X%"=="2" ( call :step "Scheduling chkdsk /f /r on next restart" & echo Y| chkdsk %SystemDrive% /f /r & pause & goto M_DISK )
if /i "%X%"=="3" ( call :do_disk & pause & goto M_DISK )
if /i "%X%"=="4" ( call :step "Disk health" & powershell -NoProfile -Command "Get-PhysicalDisk | Select-Object FriendlyName,MediaType,HealthStatus,OperationalStatus,@{n='SizeGB';e={[math]::Round($_.Size/1GB)}} | Format-Table -AutoSize" & pause & goto M_DISK )
if /i "%X%"=="5" ( powershell -NoProfile -Command "Get-Volume | Where-Object DriveLetter | Select-Object DriveLetter,FileSystemLabel,FileSystem,@{n='FreeGB';e={[math]::Round($_.SizeRemaining/1GB,1)}},@{n='SizeGB';e={[math]::Round($_.Size/1GB,1)}} | Format-Table -AutoSize" & pause & goto M_DISK )
if /i "%X%"=="6" ( start "" cleanmgr & goto M_DISK )
if /i "%X%"=="7" ( start "" diskmgmt.msc & goto M_DISK )
if /i "%X%"=="B" goto MAIN
goto M_DISK

:: ============================================================
::  [3] ADVANCED TOOLS
:: ============================================================
:M_ADV
cls
call :banner "Advanced Tools"
echo [1] System information
echo [2] Battery report - laptops
echo [3] Startup programs list
echo [4] Running services list
echo [5] Recent critical errors from Event Log
echo [6] Installed Windows features
echo [7] Network adapters and IP
echo [8] Open Task Manager
echo [9] Open Services
echo [10] Open Device Manager
echo.
echo %RD%[B]%W% Back
echo.
echo %CY%------------------------------------------------------------%W%
set "X="
set /p "X=%YL%Enter your choice: %W%"
if /i "%X%"=="1" ( call :do_info & pause & goto M_ADV )
if /i "%X%"=="2" ( powercfg /batteryreport /output "%~dp0battery-report.html" & start "" "%~dp0battery-report.html" & pause & goto M_ADV )
if /i "%X%"=="3" ( powershell -NoProfile -Command "Get-CimInstance Win32_StartupCommand | Select-Object Name,Command,Location | Format-Table -AutoSize -Wrap" & pause & goto M_ADV )
if /i "%X%"=="4" ( powershell -NoProfile -Command "Get-Service | Where-Object Status -eq 'Running' | Select-Object Name,DisplayName | Format-Table -AutoSize" & pause & goto M_ADV )
if /i "%X%"=="5" ( powershell -NoProfile -Command "Get-WinEvent -FilterHashtable @{LogName='System';Level=1,2;StartTime=(Get-Date).AddDays(-7)} -MaxEvents 25 -ErrorAction SilentlyContinue | Select-Object TimeCreated,ProviderName,Id | Format-Table -AutoSize" & pause & goto M_ADV )
if /i "%X%"=="6" ( dism /online /get-features /format:table & pause & goto M_ADV )
if /i "%X%"=="7" ( ipconfig /all & pause & goto M_ADV )
if /i "%X%"=="8" ( start "" taskmgr & goto M_ADV )
if /i "%X%"=="9" ( start "" services.msc & goto M_ADV )
if /i "%X%"=="10" ( start "" devmgmt.msc & goto M_ADV )
if /i "%X%"=="B" goto MAIN
goto M_ADV

:: ============================================================
::  [4] REPAIR OS
:: ============================================================
:M_REPAIR
cls
call :banner "Repair OS"
echo [1] Full repair - DISM + SFC + disk scan
echo [2] DISM - check health
echo [3] DISM - restore health
echo [4] SFC - scan and repair system files
echo [5] Reset Windows Update components
echo [6] Fix network problems - Winsock and TCP/IP
echo [7] Rebuild icon and thumbnail cache
echo [8] Reset Microsoft Store cache
echo [9] Re-register built-in apps
echo.
echo %RD%[B]%W% Back
echo.
echo %CY%------------------------------------------------------------%W%
set "X="
set /p "X=%YL%Enter your choice: %W%"
if /i "%X%"=="1" ( call :do_repair & pause & goto M_REPAIR )
if /i "%X%"=="2" ( call :step "DISM CheckHealth" & DISM /Online /Cleanup-Image /CheckHealth & DISM /Online /Cleanup-Image /ScanHealth & pause & goto M_REPAIR )
if /i "%X%"=="3" ( call :step "DISM RestoreHealth" & DISM /Online /Cleanup-Image /RestoreHealth & pause & goto M_REPAIR )
if /i "%X%"=="4" ( call :step "SFC scan" & sfc /scannow & pause & goto M_REPAIR )
if /i "%X%"=="5" ( call :do_wureset & pause & goto M_REPAIR )
if /i "%X%"=="6" ( call :do_network & pause & goto M_REPAIR )
if /i "%X%"=="7" ( call :do_iconcache & pause & goto M_REPAIR )
if /i "%X%"=="8" ( call :step "Resetting Store cache" & wsreset.exe & goto M_REPAIR )
if /i "%X%"=="9" ( call :step "Re-registering built-in apps" & powershell -NoProfile -Command "Get-AppxPackage -AllUsers | ForEach-Object { Add-AppxPackage -DisableDevelopmentMode -Register ($_.InstallLocation + '\AppXManifest.xml') -ErrorAction SilentlyContinue }" & pause & goto M_REPAIR )
if /i "%X%"=="B" goto MAIN
goto M_REPAIR

:: ============================================================
::  [5] SECURITY AND PRIVACY
:: ============================================================
:M_SEC
cls
call :banner "Security and Privacy"
echo [1] Defender - update signatures
echo [2] Defender - quick scan
echo [3] Defender - full scan
echo [4] Defender - status
echo [5] Firewall - status
echo [6] Firewall - turn ON for all profiles
echo [7] Apply privacy and debloat tweaks
echo [8] UAC status
echo [9] Open Windows Security
echo.
echo %RD%[B]%W% Back
echo.
echo %CY%------------------------------------------------------------%W%
set "X="
set /p "X=%YL%Enter your choice: %W%"
if /i "%X%"=="1" ( call :step "Updating Defender signatures" & powershell -NoProfile -Command "Update-MpSignature" & pause & goto M_SEC )
if /i "%X%"=="2" ( call :step "Defender quick scan" & powershell -NoProfile -Command "Start-MpScan -ScanType QuickScan" & echo Scan finished. & pause & goto M_SEC )
if /i "%X%"=="3" ( call :step "Defender full scan" & powershell -NoProfile -Command "Start-MpScan -ScanType FullScan" & echo Scan finished. & pause & goto M_SEC )
if /i "%X%"=="4" ( powershell -NoProfile -Command "Get-MpComputerStatus | Select-Object AMServiceEnabled,AntivirusEnabled,RealTimeProtectionEnabled,AntivirusSignatureLastUpdated | Format-List" & pause & goto M_SEC )
if /i "%X%"=="5" ( netsh advfirewall show allprofiles state & pause & goto M_SEC )
if /i "%X%"=="6" ( call :step "Enabling firewall" & netsh advfirewall set allprofiles state on & pause & goto M_SEC )
if /i "%X%"=="7" ( call :do_privacy & pause & goto M_SEC )
if /i "%X%"=="8" ( reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v EnableLUA & pause & goto M_SEC )
if /i "%X%"=="9" ( start "" windowsdefender: & goto M_SEC )
if /i "%X%"=="B" goto MAIN
goto M_SEC

:: ============================================================
::  [6] DRIVERS MANAGER
:: ============================================================
:M_DRV
cls
call :banner "Drivers Manager"
echo [1] List installed drivers
echo [2] Backup all drivers to folder Drivers_Backup
echo [3] Restore drivers from folder Drivers_Backup
echo [4] Scan for hardware changes
echo [5] List devices with problems
echo [6] Open Windows Update - optional driver updates
echo.
echo %RD%[B]%W% Back
echo.
echo %CY%------------------------------------------------------------%W%
set "X="
set /p "X=%YL%Enter your choice: %W%"
if /i "%X%"=="1" ( driverquery /v /fo table | more & pause & goto M_DRV )
if /i "%X%"=="2" ( call :step "Backing up drivers" & mkdir "%~dp0Drivers_Backup" >nul 2>&1 & pnputil /export-driver * "%~dp0Drivers_Backup" & pause & goto M_DRV )
if /i "%X%"=="3" ( call :step "Restoring drivers" & pnputil /add-driver "%~dp0Drivers_Backup\*.inf" /subdirs /install & pause & goto M_DRV )
if /i "%X%"=="4" ( pnputil /scan-devices & pause & goto M_DRV )
if /i "%X%"=="5" ( powershell -NoProfile -Command "Get-PnpDevice -PresentOnly | Where-Object Status -ne 'OK' | Select-Object Class,FriendlyName,Status | Format-Table -AutoSize" & pause & goto M_DRV )
if /i "%X%"=="6" ( start "" ms-settings:windowsupdate-optionalupdates & goto M_DRV )
if /i "%X%"=="B" goto MAIN
goto M_DRV

:: ============================================================
::  [7] SILENT APPS INSTALLER - WINGET
:: ============================================================
:M_APPS
cls
call :banner "Silent Apps Installer - Winget"
where winget >nul 2>&1
if errorlevel 1 (
    echo Winget was not found. Install App Installer from the Microsoft Store.
    pause
    goto MAIN
)
echo [1] Google Chrome            [8]  Notepad++
echo [2] Mozilla Firefox          [9]  Visual Studio Code
echo [3] 7-Zip                    [10] Git
echo [4] WinRAR                   [11] Python 3
echo [5] VLC Media Player         [12] Discord
echo [6] Adobe Acrobat Reader     [13] Telegram Desktop
echo [7] Java Runtime             [14] Visual C++ Redistributable AIO
echo.
echo [U] Upgrade all installed apps
echo %RD%[B]%W% Back
echo.
echo %CY%------------------------------------------------------------%W%
set "X="
set /p "X=%YL%Enter your choice: %W%"
if /i "%X%"=="1"  ( call :wg Google.Chrome & goto M_APPS )
if /i "%X%"=="2"  ( call :wg Mozilla.Firefox & goto M_APPS )
if /i "%X%"=="3"  ( call :wg 7zip.7zip & goto M_APPS )
if /i "%X%"=="4"  ( call :wg RARLab.WinRAR & goto M_APPS )
if /i "%X%"=="5"  ( call :wg VideoLAN.VLC & goto M_APPS )
if /i "%X%"=="6"  ( call :wg Adobe.Acrobat.Reader.64-bit & goto M_APPS )
if /i "%X%"=="7"  ( call :wg Oracle.JavaRuntimeEnvironment & goto M_APPS )
if /i "%X%"=="8"  ( call :wg Notepad++.Notepad++ & goto M_APPS )
if /i "%X%"=="9"  ( call :wg Microsoft.VisualStudioCode & goto M_APPS )
if /i "%X%"=="10" ( call :wg Git.Git & goto M_APPS )
if /i "%X%"=="11" ( call :wg Python.Python.3.12 & goto M_APPS )
if /i "%X%"=="12" ( call :wg Discord.Discord & goto M_APPS )
if /i "%X%"=="13" ( call :wg Telegram.TelegramDesktop & goto M_APPS )
if /i "%X%"=="14" ( call :wg abbodi1406.vcredist & goto M_APPS )
if /i "%X%"=="U"  ( call :step "Upgrading all apps" & winget upgrade --all --silent --accept-package-agreements --accept-source-agreements & pause & goto M_APPS )
if /i "%X%"=="B"  goto MAIN
goto M_APPS

:: ============================================================
::  [8] WINDOWS MAINTENANCE TOOLS
:: ============================================================
:M_MAINT
cls
call :banner "Windows Maintenance Tools"
echo [1] Clean junk and temp files
echo [2] Clear all Event Logs
echo [3] Rebuild performance counters
echo [4] Rebuild search index
echo [5] Clear font cache
echo [6] Restart Windows Explorer
echo [7] Windows Memory Diagnostic - restart
echo [8] Run Windows Update scan
echo [9] Reset Windows Update components
echo [10] Flush DNS and ARP caches
echo.
echo %RD%[B]%W% Back
echo.
echo %CY%------------------------------------------------------------%W%
set "X="
set /p "X=%YL%Enter your choice: %W%"
if /i "%X%"=="1" ( call :do_clean & pause & goto M_MAINT )
if /i "%X%"=="2" ( call :step "Clearing event logs" & for /f "tokens=*" %%G in ('wevtutil el') do wevtutil cl "%%G" >nul 2>&1 & echo Done. & pause & goto M_MAINT )
if /i "%X%"=="3" ( call :step "Rebuilding performance counters" & lodctr /r >nul 2>&1 & echo Done. & pause & goto M_MAINT )
if /i "%X%"=="4" ( call :step "Rebuilding search index" & net stop wsearch >nul 2>&1 & del /f /q "%ProgramData%\Microsoft\Search\Data\Applications\Windows\Windows.edb" >nul 2>&1 & net start wsearch >nul 2>&1 & echo Done. & pause & goto M_MAINT )
if /i "%X%"=="5" ( call :step "Clearing font cache" & net stop fontcache >nul 2>&1 & del /f /q "%WinDir%\ServiceProfiles\LocalService\AppData\Local\FontCache\*" >nul 2>&1 & net start fontcache >nul 2>&1 & echo Done. & pause & goto M_MAINT )
if /i "%X%"=="6" ( call :restart_explorer & goto M_MAINT )
if /i "%X%"=="7" ( start "" mdsched.exe & goto M_MAINT )
if /i "%X%"=="8" ( usoclient StartScan & start "" ms-settings:windowsupdate & goto M_MAINT )
if /i "%X%"=="9" ( call :do_wureset & pause & goto M_MAINT )
if /i "%X%"=="10" ( call :do_network_light & pause & goto M_MAINT )
if /i "%X%"=="B" goto MAIN
goto M_MAINT

:: ============================================================
::  [9] USER ACCOUNTS MANAGER
:: ============================================================
:M_USERS
cls
call :banner "User Accounts Manager"
echo [1] List local users
echo [2] Create a new user
echo [3] Change a user password
echo [4] Add user to Administrators
echo [5] Remove user from Administrators
echo [6] Enable or disable a user
echo [7] Delete a user
echo [8] Open classic User Accounts - netplwiz
echo.
echo %RD%[B]%W% Back
echo.
echo %CY%------------------------------------------------------------%W%
set "X="
set /p "X=%YL%Enter your choice: %W%"
if /i "%X%"=="1" ( net user & pause & goto M_USERS )
if /i "%X%"=="2" ( call :user_create & pause & goto M_USERS )
if /i "%X%"=="3" ( call :user_pass & pause & goto M_USERS )
if /i "%X%"=="4" ( call :user_admin add & pause & goto M_USERS )
if /i "%X%"=="5" ( call :user_admin delete & pause & goto M_USERS )
if /i "%X%"=="6" ( call :user_toggle & pause & goto M_USERS )
if /i "%X%"=="7" ( call :user_delete & pause & goto M_USERS )
if /i "%X%"=="8" ( start "" netplwiz & goto M_USERS )
if /i "%X%"=="B" goto MAIN
goto M_USERS

:: ============================================================
::  [10] WINDOWS TWEAKS - PERFORMANCE AND UI
:: ============================================================
:M_TWEAK
cls
call :banner "Windows Tweaks - Performance and UI"
echo [1] Performance tweaks
echo [2] Show file extensions
echo [3] Show hidden files
echo [4] Classic right-click menu - Windows 11
echo [5] Restore new right-click menu - Windows 11
echo [6] Taskbar icons to the left - Windows 11
echo [7] Taskbar icons to the center - Windows 11
echo [8] Dark mode ON
echo [9] Dark mode OFF
echo [10] Disable transparency effects
echo [11] Undo all performance and privacy tweaks
echo.
echo %RD%[B]%W% Back
echo.
echo %CY%------------------------------------------------------------%W%
set "X="
set /p "X=%YL%Enter your choice: %W%"
if /i "%X%"=="1" ( call :do_perf & pause & goto M_TWEAK )
if /i "%X%"=="2" ( call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v HideFileExt /t REG_DWORD /d 0 & call :restart_explorer & goto M_TWEAK )
if /i "%X%"=="3" ( call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v Hidden /t REG_DWORD /d 1 & call :restart_explorer & goto M_TWEAK )
if /i "%X%"=="4" ( reg add "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /ve /d "" /f >nul 2>&1 & call :restart_explorer & goto M_TWEAK )
if /i "%X%"=="5" ( reg delete "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}" /f >nul 2>&1 & call :restart_explorer & goto M_TWEAK )
if /i "%X%"=="6" ( call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAl /t REG_DWORD /d 0 & call :restart_explorer & goto M_TWEAK )
if /i "%X%"=="7" ( call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAl /t REG_DWORD /d 1 & call :restart_explorer & goto M_TWEAK )
if /i "%X%"=="8" ( call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v AppsUseLightTheme /t REG_DWORD /d 0 & call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v SystemUsesLightTheme /t REG_DWORD /d 0 & goto M_TWEAK )
if /i "%X%"=="9" ( call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v AppsUseLightTheme /t REG_DWORD /d 1 & call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v SystemUsesLightTheme /t REG_DWORD /d 1 & goto M_TWEAK )
if /i "%X%"=="10" ( call :reg "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 & goto M_TWEAK )
if /i "%X%"=="11" ( call :do_undo & pause & goto M_TWEAK )
if /i "%X%"=="B" goto MAIN
goto M_TWEAK

:: ============================================================
::  [11] WINDOWS AND OFFICE LICENSING
::  Only legitimate tools: edition switch, status checks and
::  activation with YOUR OWN genuine product key.
:: ============================================================
:M_LIC
cls
call :banner "Windows and Office Licensing"
echo %CY%WINDOWS%W%
echo [1] Show Windows activation status
echo [2] Show detailed license info
echo [3] Show OEM key embedded in BIOS - if any
echo [4] Change Windows edition - Home, Pro, Enterprise ...
echo [5] Enter my own Windows product key and activate
echo [6] Open Activation settings
echo.
echo %CY%OFFICE%W%
echo [7] Show Office license status
echo [8] Enter my own Office product key
echo [9] Activate Office with my installed key
echo [10] Remove an Office product key
echo.
echo %RD%[B]%W% Back
echo.
echo %CY%------------------------------------------------------------%W%
set "X="
set /p "X=%YL%Enter your choice: %W%"
if /i "%X%"=="1" ( cscript //nologo "%SystemRoot%\System32\slmgr.vbs" /dli & cscript //nologo "%SystemRoot%\System32\slmgr.vbs" /xpr & pause & goto M_LIC )
if /i "%X%"=="2" ( cscript //nologo "%SystemRoot%\System32\slmgr.vbs" /dlv & pause & goto M_LIC )
if /i "%X%"=="3" ( powershell -NoProfile -Command "$k=(Get-CimInstance SoftwareLicensingService).OA3xOriginalProductKey; if($k){'OEM key: '+$k}else{'No OEM key found in BIOS.'}" & pause & goto M_LIC )
if /i "%X%"=="4" goto M_EDITION
if /i "%X%"=="5" ( call :win_key & pause & goto M_LIC )
if /i "%X%"=="6" ( start "" ms-settings:activation & goto M_LIC )
if /i "%X%"=="7" ( call :office_run /dstatus & pause & goto M_LIC )
if /i "%X%"=="8" ( call :office_key & pause & goto M_LIC )
if /i "%X%"=="9" ( call :office_run /act & pause & goto M_LIC )
if /i "%X%"=="10" ( call :office_unkey & pause & goto M_LIC )
if /i "%X%"=="B" goto MAIN
goto M_LIC

:M_EDITION
cls
call :banner "Change Windows Edition"
echo Current edition:
powershell -NoProfile -Command "(Get-CimInstance Win32_OperatingSystem).Caption"
echo.
echo Switching uses Microsoft's public generic edition keys.
echo It changes the edition only. It does NOT activate Windows.
echo You need a valid license for the target edition to activate.
echo Downgrading - for example Pro to Home - is not supported.
echo.
echo [1] Home
echo [2] Home N
echo [3] Home Single Language
echo [4] Pro
echo [5] Pro N
echo [6] Pro for Workstations
echo [7] Pro Education
echo [8] Education
echo [9] Enterprise
echo.
echo %RD%[B]%W% Back
echo.
echo %CY%------------------------------------------------------------%W%
set "X="
set /p "X=%YL%Enter your choice: %W%"
if /i "%X%"=="1" ( call :edition "Home" "YTMG3-N6DKC-DKB77-7M9GH-8HVX7" & goto M_EDITION )
if /i "%X%"=="2" ( call :edition "Home N" "4CPRK-NM3K3-X6XXQ-RXX86-WXCHW" & goto M_EDITION )
if /i "%X%"=="3" ( call :edition "Home Single Language" "BT79Q-G7N6G-PGBYW-4YWX6-6F4BT" & goto M_EDITION )
if /i "%X%"=="4" ( call :edition "Pro" "VK7JG-NPHTM-C97JM-9MPGT-3V66T" & goto M_EDITION )
if /i "%X%"=="5" ( call :edition "Pro N" "2B87N-8KFHP-DKV6R-Y2C8J-PKCKT" & goto M_EDITION )
if /i "%X%"=="6" ( call :edition "Pro for Workstations" "DXG7C-N36C4-C4HTG-X4T3X-2YV77" & goto M_EDITION )
if /i "%X%"=="7" ( call :edition "Pro Education" "8PTT6-RNW4C-6V7J2-C2D3X-MHBPB" & goto M_EDITION )
if /i "%X%"=="8" ( call :edition "Education" "YNMGQ-8RYV3-4PGQ3-C8XTP-7CFBY" & goto M_EDITION )
if /i "%X%"=="9" ( call :edition "Enterprise" "XGVPP-NMH47-7TTHJ-W3FW7-8HV2C" & goto M_EDITION )
if /i "%X%"=="B" goto M_LIC
goto M_EDITION

:: ============================================================
::  ABOUT
:: ============================================================
:ABOUT
cls
call :banner "About"
echo Project : Windows Tweaks
echo Version : %VERSION%
echo Author  : %AUTHOR%
echo GitHub  : %GITHUB%
echo License : MIT
echo.
echo Use at your own risk. A restore point is recommended
echo before applying tweaks - option [0] in the main menu.
echo.
echo [G] Open author GitHub
echo %RD%[B]%W% Back
echo.
echo %CY%------------------------------------------------------------%W%
set "X="
set /p "X=%YL%Enter your choice: %W%"
if /i "%X%"=="G" start "" "%GITHUB%"
goto MAIN

:: ============================================================
::  FULL AUTO
:: ============================================================
:do_auto
cls
call :banner "Full Auto Optimization"
echo This will:
echo   - Create a restore point
echo   - Clean junk files
echo   - Apply performance tweaks
echo   - Apply privacy and debloat tweaks
echo   - Flush network caches
echo   - Optimize the system drive
echo.
choice /c YN /n /m "Continue? [Y/N]: "
if errorlevel 2 exit /b
call :do_restore
call :do_clean
call :do_perf
call :do_privacy
call :do_network_light
call :do_disk
echo.
choice /c YN /n /m "Also run deep repair - SFC and DISM, 10-30 min? [Y/N]: "
if errorlevel 2 goto auto_end
call :do_repair
:auto_end
echo.
echo ============================================================
echo All done. A restart is recommended to apply every change.
echo ============================================================
choice /c YN /n /m "Restart now? [Y/N]: "
if errorlevel 2 exit /b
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

:do_iconcache
echo.
call :step "Rebuilding icon and thumbnail cache"
taskkill /f /im explorer.exe >nul 2>&1
del /f /q "%LocalAppData%\IconCache.db" >nul 2>&1
del /f /q "%LocalAppData%\Microsoft\Windows\Explorer\iconcache_*.db" >nul 2>&1
del /f /q "%LocalAppData%\Microsoft\Windows\Explorer\thumbcache_*.db" >nul 2>&1
start "" explorer.exe
exit /b

:: ============================================================
::  PERFORMANCE
:: ============================================================
:do_perf
echo.
call :step "Activating High Performance power plan"
powercfg /setactive SCHEME_MIN >nul 2>&1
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
echo Note: High Performance plan uses more battery on laptops.
exit /b

:: ============================================================
::  PRIVACY AND DEBLOAT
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
echo Restart the PC to finish the network reset.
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
echo Defaults restored. Restart the PC to apply everything.
exit /b

:: ============================================================
::  SYSTEM INFO
:: ============================================================
:do_info
echo.
powershell -NoProfile -Command "$o=Get-CimInstance Win32_OperatingSystem; $c=Get-CimInstance Win32_Processor; $d=Get-PSDrive C; 'OS   : '+$o.Caption+' '+$o.Version; 'CPU  : '+$c.Name; 'RAM  : '+[math]::Round($o.TotalVisibleMemorySize/1MB,1)+' GB total, '+[math]::Round($o.FreePhysicalMemory/1MB,1)+' GB free'; 'Disk : '+[math]::Round($d.Free/1GB,1)+' GB free on C:'"
exit /b

:: ============================================================
::  USER ACCOUNT HELPERS
:: ============================================================
:user_create
set "U="
set /p "U=New user name: "
if "%U%"=="" exit /b
net user "%U%" * /add
exit /b

:user_pass
set "U="
set /p "U=User name: "
if "%U%"=="" exit /b
net user "%U%" *
exit /b

:user_admin
set "U="
set /p "U=User name: "
if "%U%"=="" exit /b
net localgroup Administrators "%U%" /%1
exit /b

:user_toggle
set "U="
set /p "U=User name: "
if "%U%"=="" exit /b
choice /c ED /n /m "[E]nable or [D]isable? "
if errorlevel 2 ( net user "%U%" /active:no & exit /b )
net user "%U%" /active:yes
exit /b

:user_delete
set "U="
set /p "U=User name to delete: "
if "%U%"=="" exit /b
choice /c YN /n /m "Delete %U% permanently? [Y/N]: "
if errorlevel 2 exit /b
net user "%U%" /delete
exit /b

:: ============================================================
::  LICENSING HELPERS - legitimate use only
:: ============================================================
:edition
echo.
echo Target edition : %~1
echo The PC will restart during the switch. Save your work first.
choice /c YN /n /m "Continue? [Y/N]: "
if errorlevel 2 exit /b
call :step "Switching edition to %~1"
start "" changepk.exe /ProductKey %~2
exit /b

:win_key
echo.
set "K="
set /p "K=Enter your Windows product key - XXXXX-XXXXX-XXXXX-XXXXX-XXXXX: "
if "%K%"=="" exit /b
call :step "Installing user-provided Windows key"
cscript //nologo "%SystemRoot%\System32\slmgr.vbs" /ipk %K%
cscript //nologo "%SystemRoot%\System32\slmgr.vbs" /ato
exit /b

:find_ospp
set "OSPP="
for %%V in (Office16 Office15 Office14) do (
    if exist "%ProgramFiles%\Microsoft Office\%%V\OSPP.VBS" set "OSPP=%ProgramFiles%\Microsoft Office\%%V\OSPP.VBS"
    if exist "%ProgramFiles(x86)%\Microsoft Office\%%V\OSPP.VBS" set "OSPP=%ProgramFiles(x86)%\Microsoft Office\%%V\OSPP.VBS"
)
if not defined OSPP (
    echo.
    echo Office was not found, or it is Microsoft 365 Click-to-Run
    echo signed in with an account. Open any Office app and sign in.
)
exit /b

:office_run
call :find_ospp
if not defined OSPP exit /b
cscript //nologo "%OSPP%" %1
exit /b

:office_key
call :find_ospp
if not defined OSPP exit /b
set "K="
set /p "K=Enter your Office product key: "
if "%K%"=="" exit /b
call :step "Installing user-provided Office key"
cscript //nologo "%OSPP%" /inpkey:%K%
exit /b

:office_unkey
call :find_ospp
if not defined OSPP exit /b
cscript //nologo "%OSPP%" /dstatus
set "K="
set /p "K=Enter the LAST 5 characters of the key to remove: "
if "%K%"=="" exit /b
cscript //nologo "%OSPP%" /unpkey:%K%
exit /b

:: ============================================================
::  OTHER HELPERS
:: ============================================================
:wg
echo.
call :step "Installing %1 silently"
winget install -e --id %1 --silent --accept-package-agreements --accept-source-agreements
pause
exit /b

:restart_explorer
taskkill /f /im explorer.exe >nul 2>&1
start "" explorer.exe
exit /b

:banner
echo %CY%============================================================%W%
echo                %GR%CHABAB OUSSAMA - WINDOWS TWEAKS v%VERSION%%W%
echo %CY%============================================================%W%
if not "%~1"=="" echo %YL%%~1%W%
echo.
exit /b

:step
echo %GR%[*]%W% %~1
>>"%LOG%" echo [%time%] %~1
exit /b

:reg
reg add %* /f >nul 2>&1
if errorlevel 1 (>>"%LOG%" echo    [FAIL] reg add %*) else (>>"%LOG%" echo    [ OK ] reg add %*)
exit /b

:EXIT
>>"%LOG%" echo ===== Session ended %time% =====
endlocal
exit
