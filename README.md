# 🛡️ LTD 1337 — 4poxxx (Windows 10 & 11 CS2 Rescue, Netcode, CPLMouseFix & 3x Steam Cache Cleaner)

Offizielles **LTD 1337 (4poxxx)** All-in-One Reparatur- & Pro-Gaming-Tweak-Skript für **Windows 10 & Windows 11**.

---

## ⚡ 1-Klick Direkt-Download

- 📦 **[LEETED_1337_4poxxx_RESCUE_BAT.zip herunterladen (Direkt-Download)](https://github.com/7IKED/4poxxx/raw/main/LEETED_1337_4poxxx_RESCUE_BAT.zip)**
- 📄 **[4poxxx_CS2_RESCUE.bat (RAW Direkt-Link — Rechtsklick -> Speichern unter...)](https://raw.githubusercontent.com/7IKED/4poxxx/main/4poxxx_CS2_RESCUE.bat)**
- 📄 **[LEETED_1337_RESCUE_TWEAKS_WIN10_WIN11.bat (RAW Direkt-Link)](https://raw.githubusercontent.com/7IKED/4poxxx/main/LEETED_1337_RESCUE_TWEAKS_WIN10_WIN11.bat)**

### Oder direkt per PowerShell herunterladen & auf dem Desktop speichern:
```powershell
irm https://raw.githubusercontent.com/7IKED/4poxxx/main/4poxxx_CS2_RESCUE.bat -OutFile "$env:USERPROFILE\Desktop\4poxxx_CS2_RESCUE.bat"; Start-Process "$env:USERPROFILE\Desktop\4poxxx_CS2_RESCUE.bat"
```

---

## 🔧 Was macht die BAT automatisch?

1. **3x Steam & CS2 Cache leeren** (findet den Steam-Pfad automatisch auf jedem PC):
   - Steam\appcache\httpcache & depotcache
   - %LOCALAPPDATA%\Steam\htmlcache
   - steamapps\shadercache\730 + DirectX (D3DSCache), NVIDIA (DXCache/GLCache/ComputeCache) & AMD Shader-Caches
2. **Verstelltes Netzwerk reparieren & CS2 Pro-Netcode setzen (Win 10 & Win 11):**
   - DNS/ARP/Destination-Cache Flush, saubere 
etsh int tcp Parameter (utotuninglevel=normal, ctcp, sc=disabled, ss=enabled, 	imestamps=disabled, initialRto=2000, minRto=300)
   - Nagle-Algorithmus AUS (TcpNoDelay=1, TcpAckFrequency=1, TcpDelAckTicks=0) + AFD 64KB Anti-Bufferbloat (65536 / 1420)
3. **CPLMouseFix 1:1 Linear Hex (6/11) + Win32 Kernel SPI_SETMOUSE [0,0,0] Live-Lock:**
   - Entfernt jede Windows-Mausbeschleunigung sofort im laufenden Kernel ohne Neustart (MouseDataQueueSize=32)
4. **System-, Timer-, Anti-VAC- & GPU-Reparatur:**
   - Entfernt ruckel-verursachenden HPET-Zwang (useplatformclock / useplatformtick gelöscht -> Hardware-TSC aktiv)
   - Entfernt RUNASADMIN aus AppCompatFlags\Layers von steam.exe & cs2.exe (verhindert VAC-Fehler!)
   - GameDVR AUS, GameMode AN, HAGS=2, MMCSS Games GPU Priority 8/6, Win32PrioritySeparation=38 (0x26), Ultimate Performance PowerPlan & 100% Core Unparking
