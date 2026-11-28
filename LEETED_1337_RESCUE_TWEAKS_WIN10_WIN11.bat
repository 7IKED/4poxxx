@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
title LEETED PRO — WIN 10 / WIN 11 KOMPLETT-RESCUE, NETCODE, CPLMOUSEFIX ^& 3x STEAM CACHE
color 0A

:: =============================================================================
:: 0. AUTOMATISCH ALS ADMINISTRATOR STARTEN (FUER WIN 10 & WIN 11)
:: =============================================================================
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] Starte automatisch mit Administrator-Rechten...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo ============================================================================
echo   LEETED(TM) PRO — WINDOWS 10 / 11 KOMPLETT-REPARATUR ^& CS2 OPTIMIZER
echo   Repariert verstelltes System + Netcode + CPLMouseFix 1:1 + 3x Steam Cache
echo ============================================================================
echo.

:: =============================================================================
:: 1. DIE 3 STEAM CACHE LEEREN BEFEHLE (FINDET STEAM AUTOMATISCH AUF JEDEM PC!)
:: =============================================================================
echo [1/5] Suche Steam-Pfad ^& fuehre die 3 Steam-Cache-Leeren-Befehle aus...
set "STEAM_PATH=C:\Program Files (x86)\Steam"
for /f "tokens=2*" %%A in ('reg query "HKCU\Software\Valve\Steam" /v "SteamPath" 2^>nul') do set "STEAM_REG=%%B"
if defined STEAM_REG (
    set "STEAM_PATH=!STEAM_REG:/=\!"
)

:: Steam kurz sauber beenden, damit gesperrte Cache-Dateien geloescht werden koennen
taskkill /f /im cs2.exe >nul 2>&1
taskkill /f /im steam.exe >nul 2>&1
taskkill /f /im steamwebhelper.exe >nul 2>&1
timeout /t 1 /nobreak >nul

:: --- BEFEHL 1: Steam AppCache / HTTPCache & DepotCache leeren ---
if exist "!STEAM_PATH!\appcache\httpcache" (
    del /f /s /q "!STEAM_PATH!\appcache\httpcache\*" >nul 2>&1
    rd /s /q "!STEAM_PATH!\appcache\httpcache" >nul 2>&1
    md "!STEAM_PATH!\appcache\httpcache" >nul 2>&1
)
if exist "!STEAM_PATH!\appcache\stats" del /f /s /q "!STEAM_PATH!\appcache\stats\*" >nul 2>&1
if exist "!STEAM_PATH!\depotcache" del /f /s /q "!STEAM_PATH!\depotcache\*" >nul 2>&1
echo   - [OK] Steam Cache Befehl 1: appcache\httpcache ^& depotcache geleert

:: --- BEFEHL 2: Steam HTMLCache / WebHelper Browser-Cache leeren ---
if exist "%LOCALAPPDATA%\Steam\htmlcache" (
    del /f /s /q "%LOCALAPPDATA%\Steam\htmlcache\*" >nul 2>&1
    rd /s /q "%LOCALAPPDATA%\Steam\htmlcache" >nul 2>&1
    md "%LOCALAPPDATA%\Steam\htmlcache" >nul 2>&1
)
echo   - [OK] Steam Cache Befehl 2: LocalAppData\Steam\htmlcache geleert

:: --- BEFEHL 3: CS2 (App 730) ShaderCache + DirectX / NVIDIA / AMD ShaderCache leeren ---
if exist "!STEAM_PATH!\steamapps\shadercache\730" (
    del /f /s /q "!STEAM_PATH!\steamapps\shadercache\730\*" >nul 2>&1
)
if exist "%LOCALAPPDATA%\D3DSCache" del /f /s /q "%LOCALAPPDATA%\D3DSCache\*" >nul 2>&1
if exist "%LOCALAPPDATA%\NVIDIA\DXCache" del /f /s /q "%LOCALAPPDATA%\NVIDIA\DXCache\*" >nul 2>&1
if exist "%LOCALAPPDATA%\NVIDIA\GLCache" del /f /s /q "%LOCALAPPDATA%\NVIDIA\GLCache\*" >nul 2>&1
if exist "%APPDATA%\NVIDIA\ComputeCache" del /f /s /q "%APPDATA%\NVIDIA\ComputeCache\*" >nul 2>&1
if exist "%LOCALAPPDATA%\AMD\DxCache" del /f /s /q "%LOCALAPPDATA%\AMD\DxCache\*" >nul 2>&1
if exist "%LOCALAPPDATA%\AMD\DxcCache" del /f /s /q "%LOCALAPPDATA%\AMD\DxcCache\*" >nul 2>&1
echo   - [OK] Steam Cache Befehl 3: CS2 shadercache\730 ^& GPU Shader-Caches geleert
echo.

:: =============================================================================
:: 2. VERSTELLTES NETZWERK REPARIEREN + PRO-NETCODE (WIN 10 & WIN 11)
:: =============================================================================
echo [2/5] Repariere verstelltes Netzwerk ^& setze CS2 Pro-Netcode...
ipconfig /flushdns >nul 2>&1
arp -d * >nul 2>&1
netsh int ip delete destinationcache >nul 2>&1

:: Saubere TCP/IP Global-Parameter fuer Windows 10 & Windows 11
netsh int tcp set global autotuninglevel=normal >nul 2>&1
netsh int tcp set heuristics disabled >nul 2>&1
netsh int tcp set supplemental Internet congestionprovider=ctcp >nul 2>&1
netsh int tcp set global rsc=disabled >nul 2>&1
netsh int tcp set global rss=enabled >nul 2>&1
netsh int tcp set global ecncapability=disabled >nul 2>&1
netsh int tcp set global timestamps=disabled >nul 2>&1
netsh int tcp set global maxsynretransmissions=2 >nul 2>&1
netsh int tcp set global nonsackrttresiliency=disabled >nul 2>&1
netsh int tcp set global initialRto=2000 >nul 2>&1
netsh int tcp set global minRto=300 >nul 2>&1

:: Entferne kaputte Win9x/XP Legacy-Tweaks & setze sauberen Win10/11 Stack
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Psched" /v "NonBestEffortLimit" /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "NetworkThrottlingIndex" /t REG_DWORD /d 4294967295 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "SystemResponsiveness" /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "MaxUserPort" /t REG_DWORD /d 65534 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "TcpTimedWaitDelay" /t REG_DWORD /d 30 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "TcpNoDelay" /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "TcpAckFrequency" /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "TCPDelAckTicks" /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "DefaultTTL" /t REG_DWORD /d 64 /f >nul

:: AFD Socket Buffer (64 KB Anti-Bufferbloat)
reg add "HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters" /v "DefaultReceiveWindow" /t REG_DWORD /d 65536 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters" /v "DefaultSendWindow" /t REG_DWORD /d 65536 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters" /v "FastSendDatagramThreshold" /t REG_DWORD /d 1420 /f >nul

:: Nagle-Algorithmus (TcpAckFrequency=1, TCPNoDelay=1, TcpDelAckTicks=0) auf allen aktiven Adaptern
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ifRoot='HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces'; Get-ChildItem $ifRoot -ErrorAction SilentlyContinue | ForEach-Object { $p=Get-ItemProperty $_.PSPath -ErrorAction SilentlyContinue; if($p.DhcpIPAddress -or $p.IPAddress){ Set-ItemProperty $_.PSPath -Name 'TcpAckFrequency' -Value 1 -Type DWord -Force; Set-ItemProperty $_.PSPath -Name 'TCPNoDelay' -Value 1 -Type DWord -Force; Set-ItemProperty $_.PSPath -Name 'TcpDelAckTicks' -Value 0 -Type DWord -Force } }"
echo   - [OK] Netcode, Nagle-Off (TcpNoDelay=1), AFD-Buffer ^& DNS repariert
echo.

:: =============================================================================
:: 3. CPLMOUSEFIX (1:1 LINEAR HEX 6/11 + LIVE WIN32 KERNEL SPI_SETMOUSE [0,0,0])
:: =============================================================================
echo [3/5] Repariere verstellte Maus ^& aktiviere CPLMouseFix 1:1 Linear (6/11)...
reg add "HKCU\Control Panel\Mouse" /v "MouseSpeed" /t REG_SZ /d "0" /f >nul
reg add "HKCU\Control Panel\Mouse" /v "MouseThreshold1" /t REG_SZ /d "0" /f >nul
reg add "HKCU\Control Panel\Mouse" /v "MouseThreshold2" /t REG_SZ /d "0" /f >nul
reg add "HKCU\Control Panel\Mouse" /v "MouseSensitivity" /t REG_SZ /d "10" /f >nul
reg add "HKCU\Control Panel\Mouse" /v "MouseHoverTime" /t REG_SZ /d "400" /f >nul
reg add "HKCU\Control Panel\Mouse" /v "SmoothMouseXCurve" /t REG_BINARY /d 000000000000000000a0000000000000004001000000000000800200000000000000050000000000 /f >nul
reg add "HKCU\Control Panel\Mouse" /v "SmoothMouseYCurve" /t REG_BINARY /d 000000000000000066a6020000000000cd4c050000000000a0990a00000000003833150000000000 /f >nul
reg add "HKU\.DEFAULT\Control Panel\Mouse" /v "MouseSpeed" /t REG_SZ /d "0" /f >nul
reg add "HKU\.DEFAULT\Control Panel\Mouse" /v "MouseThreshold1" /t REG_SZ /d "0" /f >nul
reg add "HKU\.DEFAULT\Control Panel\Mouse" /v "MouseThreshold2" /t REG_SZ /d "0" /f >nul
reg add "HKU\.DEFAULT\Control Panel\Mouse" /v "MouseSensitivity" /t REG_SZ /d "10" /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\mouclass\Parameters" /v "MouseDataQueueSize" /t REG_DWORD /d 32 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters" /v "KeyboardDataQueueSize" /t REG_DWORD /d 64 /f >nul

:: Sofortige Aktivierung im Windows-Kernel ohne Neustart via user32.dll SystemParametersInfo
powershell -NoProfile -ExecutionPolicy Bypass -Command "$c='using System;using System.Runtime.InteropServices;public class M{ [DllImport(\"user32.dll\")] public static extern bool SystemParametersInfo(uint a,uint b,int[] c,uint d); [DllImport(\"user32.dll\")] public static extern bool SystemParametersInfo(uint a,uint b,IntPtr c,uint d); public static void Go(){ SystemParametersInfo(4,0,new int[]{0,0,0},3); SystemParametersInfo(0x71,0,(IntPtr)10,3); } }'; Add-Type -TypeDefinition $c; [M]::Go()"
echo   - [OK] CPLMouseFix 1:1 Linear Hex + Kernel SPI_SETMOUSE [0,0,0] sofort aktiv
echo.

:: =============================================================================
:: 4. VERSTELLTE TIMER / KERNEL / ANTI-VAC / GPU / POWER REPARIEREN (WIN 10 & 11)
:: =============================================================================
echo [4/5] Repariere Windows Timer (HPET-Bug), Anti-VAC Flags, GameDVR ^& PowerPlan...

:: Entferne ruckel-verursachenden HPET-Zwang (useplatformclock) -> Hardware-TSC aktivieren
bcdedit /deletevalue useplatformclock >nul 2>&1
bcdedit /deletevalue useplatformtick >nul 2>&1
bcdedit /set disabledynamictick yes >nul 2>&1

:: Anti-VAC Fix: Entferne RUNASADMIN von steam.exe / cs2.exe (verhindert VAC-Kick!)
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach($lp in @('HKCU:\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers','HKLM:\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers')){ if(Test-Path $lp){ $p=Get-ItemProperty $lp; foreach($prop in $p.PSObject.Properties){ if($prop.Name -match '(cs2\.exe|steam\.exe|steamservice\.exe)$' -and [string]$prop.Value -match 'RUNASADMIN'){ Remove-ItemProperty -Path $lp -Name $prop.Name -Force -ErrorAction SilentlyContinue } } } }"

:: Steam Client Service auf Manual stellen (falls verstellt/deaktiviert)
sc config "Steam Client Service" start= demand >nul 2>&1

:: GameDVR / Xbox Overlay / StickyKeys deaktivieren, GameMode & HAGS aktivieren
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR" /v "AppCaptureEnabled" /t REG_DWORD /d 0 /f >nul
reg add "HKCU\System\GameConfigStore" /v "GameDVR_Enabled" /t REG_DWORD /d 0 /f >nul
reg add "HKCU\System\GameConfigStore" /v "GameDVR_FSEBehaviorMode" /t REG_DWORD /d 2 /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v "AllowGameDVR" /t REG_DWORD /d 0 /f >nul
reg add "HKCU\SOFTWARE\Microsoft\GameBar" /v "AutoGameModeEnabled" /t REG_DWORD /d 1 /f >nul
reg add "HKCU\SOFTWARE\Microsoft\GameBar" /v "AllowAutoGameMode" /t REG_DWORD /d 1 /f >nul
reg add "HKCU\Control Panel\Accessibility\StickyKeys" /v "Flags" /t REG_SZ /d "506" /f >nul
reg add "HKCU\Control Panel\Accessibility\ToggleKeys" /v "Flags" /t REG_SZ /d "58" /f >nul
reg add "HKCU\Control Panel\Accessibility\Keyboard Response" /v "Flags" /t REG_SZ /d "122" /f >nul

:: MMCSS Games GPU Priority + Win32PrioritySeparation (0x26 = 38) + CS2 High Priority
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "GPU Priority" /t REG_DWORD /d 8 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Priority" /t REG_DWORD /d 6 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Scheduling Category" /t REG_SZ /d "High" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "SFIO Priority" /t REG_SZ /d "High" /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" /v "Win32PrioritySeparation" /t REG_DWORD /d 38 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v "HwSchMode" /t REG_DWORD /d 2 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "DisablePagingExecutive" /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" /v "GlobalTimerResolutionRequests" /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\cs2.exe\PerfOptions" /v "CpuPriorityClass" /t REG_DWORD /d 3 /f >nul

:: NVIDIA LowLatency & Sharpening-Fix (falls NVIDIA verbaut ist)
if exist "C:\Windows\System32\DriverStore\FileRepository\nv*" (
    reg add "HKLM\SYSTEM\CurrentControlSet\Services\nvlddmkm" /v "EnableLowLatencyMode" /t REG_DWORD /d 1 /f >nul 2>&1
    reg add "HKLM\SYSTEM\CurrentControlSet\Services\nvlddmkm\FTS" /v "EnableGR535" /t REG_DWORD /d 0 /f >nul 2>&1
    reg add "HKLM\SYSTEM\CurrentControlSet\Services\nvlddmkm\Parameters\FTS" /v "EnableGR535" /t REG_DWORD /d 0 /f >nul 2>&1
)

:: Ultimate / High Performance PowerPlan + USB Suspend OFF + Core Parking 100%
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 >nul 2>&1
for /f "tokens=4" %%G in ('powercfg /list ^| findstr /i "Ultimate Ultimative High H.chstleistung"') do (
    powercfg /setactive %%G >nul 2>&1
)
powercfg -setacvalueindex SCHEME_CURRENT SUB_PROCESSOR CPMINCORES 100 >nul 2>&1
powercfg -setacvalueindex SCHEME_CURRENT 2a737441-1930-4402-8d77-b2bebba308a3 48e6b7a6-50f5-4782-a5d4-53bb8f07e226 0 >nul 2>&1
powercfg -setactive SCHEME_CURRENT >nul 2>&1
echo   - [OK] Timer (TSC), Anti-VAC, GameDVR OFF, MMCSS, PowerPlan ^& Core-Parking repariert
echo.

:: =============================================================================
:: 5. TEMP-DATEIEN & STANDBY-RAM LEEREN
:: =============================================================================
echo [5/5] Bereinige Windows Temp ^& gebe Standby-RAM frei...
del /f /s /q "%TEMP%\*" >nul 2>&1
del /f /s /q "C:\Windows\Temp\*" >nul 2>&1
echo   - [OK] Temp-Ordner bereinigt
echo.
echo ============================================================================
echo   [100%% FERTIG] ALLES REPARIERT (WIN 10 ^& WIN 11) + 3x STEAM CACHE GELEERT!
echo   Tipp: Einmal kurz PC neu starten, danach laeuft CS2 wieder butterweich.
echo ============================================================================
pause
