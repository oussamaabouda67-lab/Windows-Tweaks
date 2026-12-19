<div align="center">

# ⚡ Chabab Oussama - Windows Tweaks

**A lightweight, safe and powerful CMD toolkit to clean, repair, speed up and stabilize Windows 10 / 11.**

![Platform](https://img.shields.io/badge/platform-Windows%2010%20%7C%2011-0078D6?logo=windows&logoColor=white)
![Language](https://img.shields.io/badge/language-Batch%20%2F%20CMD-4EAA25?logo=gnubash&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-blue)
![Version](https://img.shields.io/badge/version-1.0.0-orange)

[Features](#-features) · [Usage](#-usage) · [Safety](#-safety) · [FAQ](#-faq) · [Author](#-author)

</div>

---

## 📖 About

**Windows Tweaks** is a single-file Command Prompt tool that fixes the most common Windows problems in a few keystrokes: slow performance, junk files, corrupted system files, network issues, broken Windows Update and more.

No installation. No dependencies. No third-party downloads. Just one `.bat` file you can read and verify yourself.

## ✨ Features

| # | Module | What it does |
|---|--------|--------------|
| 1 | **Full Auto Optimization** | Runs the recommended set of tweaks in one go, with a restore point first |
| 2 | **Clean junk files** | Temp folders, thumbnail cache, Windows Update cache, crash dumps, error reports, Recycle Bin, DNS cache |
| 3 | **Repair Windows** | `DISM /RestoreHealth`, `SFC /scannow`, component cleanup, online disk scan |
| 4 | **Performance tweaks** | High Performance power plan, faster shutdown, no startup delay, Game DVR off, background apps off, lighter animations, NTFS last-access off |
| 5 | **Privacy & debloat** | Disables ad ID, suggestions, silent app installs, web results in search, reduces telemetry |
| 6 | **Fix network** | Flush DNS, reset Winsock and TCP/IP, reset auto-tuning |
| 7 | **Optimize drive** | TRIM for SSD or defrag for HDD, detected automatically |
| 8 | **Reset Windows Update** | Rebuilds `SoftwareDistribution` and `catroot2` |
| 9 | **Restore point** | Creates a system restore point before you change anything |
| 0 | **Undo tweaks** | Returns the changed settings to Windows defaults |
| S | **System info** | OS, CPU, RAM and free disk space |

Extra: automatic admin elevation, daily log files in `logs/`, clean colored menu.

## 🚀 Usage

1. Download the latest version from the [Releases](../../releases) page, or click **Code → Download ZIP**.
2. Extract the files.
3. Right-click `Chabab-Oussama-Windows-Tweaks.bat` and choose **Run as administrator** (it will also ask for elevation by itself).
4. Pick an option from the menu. For most people, **option 1** is enough.
5. Restart the PC when finished.

### Run from the command line

```bat
cd path\to\Chabab-Oussama-Windows-Tweaks
Chabab-Oussama-Windows-Tweaks.bat
```

## 🛡️ Safety

- A **restore point** is created automatically in Full Auto mode (option 9 does it manually).
- Every registry change is written to a log file in `logs/` so you know exactly what was touched.
- Option **0** reverts the tweaks to the Windows defaults.
- The script does **not** delete personal files, uninstall apps, disable Windows Defender or the firewall, or download anything.
- The code is plain text. Read it before you run it. That is good practice with any script you get from the internet.

> ⚠️ **Disclaimer:** Use at your own risk. Always keep a backup of important data. The author is not responsible for any damage or data loss.

## ❓ FAQ

**Is it safe for laptops?**
Yes, but the High Performance power plan increases battery use. Use option 0 to go back to Balanced.

**Does it work on Windows 7 / 8?**
It is designed for Windows 10 and 11 only.

**Will the telemetry tweak break Windows Update or the Store?**
No. It lowers diagnostic data collection and disables the DiagTrack service. Option 0 restores it.

**Antivirus flagged the file. Why?**
Scripts that change registry values and services sometimes trigger heuristic warnings. The source is fully open, so you can verify it.

## 🗺️ Roadmap

- [ ] Optional service tuning profile (Gaming / Office)
- [ ] Startup programs manager
- [ ] Arabic and French menu languages
- [ ] PowerShell GUI version

## 🤝 Contributing

Ideas and pull requests are welcome.

1. Fork the repo
2. Create a branch: `git checkout -b feature/my-feature`
3. Commit: `git commit -m "Add my feature"`
4. Push and open a Pull Request

If you find a bug, please open an [Issue](../../issues) with your Windows version and the log file from `logs/`.

## 📄 License

Released under the [MIT License](LICENSE).

## 👤 Author

**Chabab Oussama**

[![GitHub](https://img.shields.io/badge/GitHub-oussamaabouda67--lab-181717?logo=github)](https://github.com/oussamaabouda67-lab)

If this project helped you, please give it a ⭐ on GitHub. It motivates me to build more.
