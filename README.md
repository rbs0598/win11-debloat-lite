# Win11 Debloat Lite

A lightweight, safe Windows 11 debloater and optimizer. Designed to free up RAM and reduce background clutter **without** breaking developer tools (Chrome, Android Studio, IDEs, etc.).

## What It Does

1. **Removes Preinstalled Bloatware:**
   - Bing News, Bing Weather, Bing Search
   - Clipchamp, Cortana, Solitaire
   - People, Power Automate Desktop, Microsoft To Do
   - Feedback Hub, Maps, Get Help, Quick Assist
2. **Removes Microsoft Edge** *(when run as Administrator)*:
   - Runs Edge's built-in uninstaller (`--uninstall --system-level --force-uninstall`).
   - Leaves **Edge WebView2** intact so desktop apps continue to work.
3. **Frees Up RAM & CPU:**
   - Disables background Microsoft Store apps from idling in RAM.
   - Disables GameDVR / Xbox background recording.
4. **Improves Privacy & Search Speed:**
   - Disables Bing web search in the Start Menu (makes Start search faster and local-only).
   - Disables Advertising ID and Tailored Experiences telemetry.

## What It Does NOT Touch

- **Browsers & IDEs:** Chrome, Android Studio, Antigravity IDE, VS Code, and their background processes are untouched.
- **Core Windows Apps:** Microsoft Store, Windows Defender, Calculator, Photos, Camera, Notepad, and Terminal remain installed.

## How to Run

1. Download or clone this repository.
2. Open **PowerShell** (**Run as Administrator** if you also want to remove Microsoft Edge).
3. Run:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\debloat.ps1
```

4. **Restart** your PC for all changes to take full effect.
