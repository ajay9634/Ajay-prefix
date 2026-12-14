# ![logo](https://github.com/ajay9634/Ajay-prefix/blob/main/.github/logo.png)

---

## ⚡ Ajay Prefix Pro

[![Version](https://img.shields.io/badge/Version-1.9_Offline-36BCF7?style=for-the-badge)](https://github.com/ajay9634/Ajay-prefix/releases/tag/v1.9_offline)
[![Last Update](https://img.shields.io/badge/Last_Update-14_Dec_2026-E3A008?style=for-the-badge)](https://github.com/ajay9634/Ajay-prefix/releases/tag/v1.9_offline)
  [![Platform](https://img.shields.io/badge/Platform-PC_Emu_on_Android_|_Linux_Wine-F76D36?style=for-the-badge)](https://github.com/ajay9634/Ajay-prefix)
  [![Discord](https://img.shields.io/badge/Community-Discord-7289DA?style=for-the-badge&logo=discord&logoColor=white)](https://dsc.gg/emuplay0)

  <img src="https://readme-typing-svg.herokuapp.com?size=35&duration=4000&pause=2000&color=36BCF7&center=true&vCenter=true&width=1000&height=100&lines=Welcome+to+Ajay+Prefix+Pro;Universal+Wine+Tools+and+Fixes;Game+Tweaks+%7C+Save+Redirection+%7C+Start+Menu" alt="Typing SVG" />
</div>

---

### 📖 Introduction
**Ajay Prefix Pro** is a comprehensive utility suite designed for Wine-based environments. It is fully compatible with mobile PC emulators such as Mobox WOW64, Winlator, Dark OS, MiceWine, Hangover, GameHub (GameFusion) and DroidDeck. It also provides robust support for native Linux Wine environments (Bottles, Lutris, etc.).

> **⚠️ 32-Bit Wine Notice:** For 32-bit Wine (`i386`), download the experimental version of [Ajay Prefix Pro x86](https://sourceforge.net/projects/ajay-prefix/files/v1.9_offline_x86/). The minimum required 32-bit Wine version is **Wine 6**.

---

## 📚 Wiki and FAQ
Read our [Wiki and FAQ](https://github.com/ajay9634/Ajay-prefix/wiki) for detailed configuration guides, troubleshooting, and advanced tips.

---

## 📋 Requirements

* 🖥️ **Architecture:** 64-bit architecture (includes 32-bit compatibility).
* 🌐 **Internet:** Active connection required for Start Menu components and updates.
* 💻 **Platform:** Any Wine-based PC emulator (Android/ARM).
* 🐧 **Linux:** Native Wine 8+ recommended.

---

![Typing SVG](https://readme-typing-svg.herokuapp.com?size=60&pause=2000&color=F76D36&center=true&vCenter=true&width=1000&height=150&lines=✨+What+is+Ajay+Prefix+Pro✨)

### ✅ Ajay Prefix Pro v1.9.1 (The Last Release)

> **Core Functionality:** Game save redirection (`\Ajay_prefix\save_data`) + Start Menu customization + Universal game fixes.
> 
> **Redirected Core Paths:** `Documents`, and `Saved Games` and `LocalLow`.
> **Redirected Advanced Paths:** ,`AppData` , `Common AppData` and `Profile`.

---

## ⚙️ Installation Guide

1.  📦 **Extract:** Unpack `Ajay_Prefix_Pro_v1.9.1_x64_offline.7z` using ZArchiver or a similar tool.
2.  ⚙️ **Execute:** Run `Install new Setup with Conf (for wine).cmd` for fast installation by Autoit Script OR Run `Install old Setup (for wine).bat` for better compatibility by batch script.
3.  🔄 **Mode Selection:** Choose `Only Start Menu`, `Only Prefix`, or **Both (Recommended)**. (See *Choice Mode Help* below).
4.  🗂️ **Configure Paths:** Select an **Offline Cache Folder** and a **Save Data Folder**.
5. ⚙️ **Advanced Redirection:** Under this section, enable all options as recommended.
6.  💾 **Finalize:** Click **Save and Exit** and wait for the automated script to finish.
7.  🔄 **Restart:** Restart the Wine server/container to apply changes.
8.  ✔️ **Verify:** Check the installation status via the Start Menu Viewer.

> [!IMPORTANT]
> **Change user folder name:** If you were using an older than Ajay Prefix v1.7 , after installing the latest Ajay Prefix v1.8 or 1.9.1 , you must rename the "xuser" folder to "Ajay". This is located in: `Ajay_prefix\save_data\users\`

---

### 🛠️ Installation Help (Choice Mode)

* **1. Only Start Menu:**
    Choose this if you only want Start Menu dependencies. You **cannot** redirect game save paths, and all prefix-related tools will be unavailable.
* **2. Only Prefix:**
    Choose this for full access to all prefix tools and save redirection. You **cannot** install dependencies in this mode.
* **3. Both (Recommended):**
    The full experience. Provides access to the complete Start Menu, all dependencies, and all prefix tools.

---
> [!IMPORTANT]
> **Manual Registry Backup:** It is highly recommended to export your registry keys before installation. 
> **Save Migration:** After setup, manually move existing saves from `C:\Users\...` to your new designated **Save Data Folder** located at `selected_drive:\Ajay_prefix\save_data\users\...`.

---
### 📤 How to Transfer Game Save Data from the C Drive to a New Location

First, check the Documents location by selecting **"Check Ajay Prefix Pro Status."** Transfer the documents from the C drive to the following path: `save_data\users\Ajay\`. Additionally, transfer the **"AppData"** and **"Saved Games"** folders to this same location. Transfer the Public documents from the C drive to the following path: `save_data\users\Public\`.

If Common AppData is redirected, transfer common save data and configurations from `C:\ProgramData` to `save_data\users\ProgramData`.

If the game still fails to detect your save data, it may be using the hardcoded public folder and Documents folder; in this case, apply the **Hybridizer app setup**. This advanced setup redirects hardcoded `%userprofile%` and `%public%` paths to `save_data\users2\`, which is highly effective if supported. [Read More](https://github.com/ajay9634/Ajay-prefix/wiki/(4)-About-%22Ajay-Profile-Hybridizer%22)

---
### 📝 Secondary Paths in Steam

When you install a Steam game on a secondary drive or SD card (e.g., D:\SteamLibrary or E:\Games), Steam stores the game installation files (steamapps/common/...) directly on that drive. However, when the game runs, it calls Windows system environment variables (such as %APPDATA%, %LOCALAPPDATA%, and %USERPROFILE%\Documents). 

These paths are modified by Ajay Prefix Pro, redirecting saves to:
`\Ajay_prefix\save_data\users\Ajay\`

If you do not move the game to a secondary drive or SD card, it may default to using:
`Steam\userdata\`

This default path is not synced or backed up by Ajay Prefix Pro.

---
### 📤 How to Sync `save_data` Using `Syncthing`

First, add your device in Syncthing by following the instructions on the official Syncthing website.

#### Linux / Wine Setup (Easiest Method)
* **If you installed Ajay Prefix on Wine in Linux:** Simply select the main root folder `"Ajay_prefix\save_data"` in Syncthing. No additional subfolders need to be added.

---

#### Windows Setup
If you are syncing to a Windows host, there are two ways to configure your folders:
1. **Option 1:** Add each individual game folder from `AppData`, `Documents`, etc.
2. **Option 2:** Add the entire root folder of `AppData`, `Documents`, etc.

**Folder Mapping:**
Sync these source folders or subfolders to their respective target paths:

* `"Ajay_prefix\save_data\users\Ajay\AppData"` ➡️ `"C:\Users\<Username>\AppData"`
* `"Ajay_prefix\save_data\users\Ajay\Documents"` ➡️ `"C:\Users\<Username>\Documents"`
* `"Ajay_prefix\save_data\users\Ajay\Saved Games"` ➡️ `"C:\Users\<Username>\Saved Games"`
* `"Ajay_prefix\save_data\users\ProgramData"` ➡️ `"C:\ProgramData"`
* `"Ajay_prefix\save_data\users\Public\Documents"` ➡️ `"C:\Users\Public\Documents"`

> **Important Note:** Windows PCs contain additional system files and extra data in directories like `AppData` and `ProgramData`. In these cases, you should sync specific game save folders rather than the entire main directory.

#### Additional Save Directories
* If you find extra save data in `"Ajay_prefix\save_data\users2\xuser or steamuser\AppData"`, sync those specific game save folders to `"C:\Users\<Username>\AppData"`.
* The same applies if you find save data in `"Ajay_prefix\save_data\users2\Public"`.

---

## 🗑️ Complete Removal Method

To fully uninstall the Ajay Prefix Pro, please follow these steps in order:

1. **Standard Uninstallation:** Run `Uninstaller.exe` to begin the removal process.
2. **Uninstall option in Ajay Prefix Pro Viewer:** Click on + icon or option to see Uninstall option in Ajay Prefix Pro Viewer.

---

### 🔄 Restoring or Uninstalling Registry Only
If you only need to revert registry changes without removing the application:

* Navigate to: `C:\AJAY_PREFIX_PRO\backup\`
* **Import** all registry keys located in this folder to revert your system settings.

---

## ✨ Key Features

* 💾 **Auto-Backup:** Creates a default registry backup at `C:\AJAY_PREFIX_PRO\Backup\`.
* 🚀 **Performance Tweaks:** Includes WineD3D, DXVK, VKD3D, and specialized registry optimizations.
* 📦 **Essential Runtimes:** Pre-packed with VC Redist (All-in-One), XNA, PhysX, and Disk Tools.
* 🔊 **Audio & Media:** XAudio2_9 Redist, FAudio, and Media Foundation codecs included.
* 🔄 **Ajay Profile Hybridizer:** Dynamically redirects `%UserProfile%` and `%Public%` paths.
* 🛠️ **Integrated Tools:** SymLink tools, Path2Exe, Ajay Hotkeys Pro, and GPU testing suites.

---

## 🔗 Data Synchronization

* **Manual Sync:** Use the **Backup and Restore Tool** to force data migration across different containers. It will not be necessary in Ajay Prefix Pro v1.9.1, as 99% of save paths are redirected automatically.
* **Hybridizer App or Profile Option:** The preferred method for seamless %userprofile% and %public% redirection without manual file movement. It is useful for hardcoded paths; apply it as default.

---

## ⚠️ Important Notices & Troubleshooting

* 🚫 **Platform Restriction:** Do **NOT** install this on a native Windows OS. This is designed strictly for Wine/Emulators.
* 🚫 **Data Safety:** Deleting your designated **Save Data Folder** will result in permanent loss of game progress.
* 🚫 **System Integrity:** Do not remove files from `C:\AJAY_PREFIX_PRO` or `AjayPrefixConf.txt` in the Windows directory.
* 📂 **Drive Selection:** Avoid using internal drives (Z:, E:, or C:) as the target for the **Save Data Folder**.

---

## 📊 Current Status (Archived)

The Ajay Prefix Pro v1.9.1 Offline version has reached its peak. There is no reason to release any new versions. You can get the latest scripts using the Scripts Updater Tool from SourceForge or by asking in the Emuplay0 Discord server.

---

## ⚙️ Environment Variables

### 🎮 VKD3D FPS HUD
```bash
VK_INSTANCE_LAYERS=VK_LAYER_MESA_overlay
```

### 📈 BOX64 – Performance
```bash
BOX64_DYNAREC_PAUSE=0
BOX64_DYNAREC_WEAKBARRIER=2
BOX64_MAX_CPU=4
BOX64_NOBANNER=1
BOX64_DYNAREC_ALIGNED_ATOMICS=1  # games may crash
BOX64_DYNAREC_DIRTY=1
BOX64_DYNAREC_TBB=1
BOX64_DYNAREC_VOLATILE_METADATA=0 # May generate graphics bugs
```

### 🎯 BOX64 – Fix Source Engine Bugs
```bash
BOX64_DYNAREC_CALLRET=0
BOX64_ALLOWMISSINGLIBS=1
```

### ⚙️ BOX64 – Compatibility
```bash
BOX64_DYNAREC_DIV0=1 # can fix crashes in titles that use tricky math or expect exact CPU fault behavior
BOX64_DYNAREC_TBB=0 # Can fix crashes or instability in JIT-heavy programs (Unity/Unreal)
BOX64_FIX_64BIT_INODES=1 # Fix error "file not found" when the file is there
BOX64_IGNOREINT3=1 # For Some old games, copy protections, or JIT engines misuse INT3
BOX64_RESERVE_HIGH=1 # Fix allocate memory or segfaults when loading big binaries
BOX64_UNITYPLAYER=1
BOX64_SYNC_ROUNDING=1 # Fix crash by Game physics or graphics glitches
BOX64_DYNAREC_X87DOUBLE=1 # Can fix crashes in old DirectX/GL games
BOX64_NOSIGSEGV=1  # May fix game crash
BOX64_RDTSC_1GHZ=1 # May fix too fast and too slow timer in games and fix crash in drm
BOX64_DYNAREC_PAUSE=1 # Can reduce CPU usage and fix crash in multi threaded games
```

### 🧠 MESA Performance
```bash
MESA_VK_WSI_DEBUG=(sw
MESA_GLTHREAD=true
vblank_mode=0   # set to 1 to fix tearing
ZINK_DESCRIPTOR_POOL=1
ZINK_USE_LOW_MEMORY_POOL=1
```
---

## 💲 Support the Project

[![Ko-fi](https://img.shields.io/badge/Donate-Ko_fi-orange?style=social&logo=ko-fi)](https://ko-fi.com)

---

## 👨‍💻 Developer & Credits

👨‍🔧 **Ajay9634 (Emuplay0)** and Emuplay0 Testing Team

📦 **Third-Party Sources**:  
- Winlator, MoBox
- Autoit Software and [nsis 64 bit](https://github.com/negrutiu/nsis)
- DXVK, WineD3D, VKD3D and other d3d dlls
- Microsoft, gog , Steam , WineHQ and Nvidia Tools
- WinRAR, 7z, wget, curl
- Dgvoodoo2 , Dxwrapper , Nglide etc
- Explorer++ , Anyburn , Winbin2iso , OpenAL , VulkanRT
- Adobe Flashplayer , Kron4ek FAudio
- Winetricks Components
- and other Open-source projects
---
