# ⚡ Ultra Media Downloader [Gothic Crimson Edition]

A privacy-first, silent Windows desktop application powered by **`yt-dlp`**, **`gallery-dl`**, and **`FFmpeg`**.  
Download **4K/1080p videos, Reels, Shorts, MP3 audio**, and **high-resolution image galleries/carousels** across YouTube, Instagram, Twitter/X, TikTok, Pinterest, Reddit, and 1,800+ sites—all inside one sleek dark interface with **zero terminal popups** and **zero setup required**.

---

## ⬇️ Quick Download & Run (No Python or Setup Required)

Any Windows user can download and run the ready-made executable package immediately:

1. Go to the **[Latest Release Page](https://github.com/DEATHGOD89/yt-downloder/releases/latest)**.
2. Download **`Ultra_Media_Downloader_Windows_x64_Portable.zip`** from **Assets**.
3. Right-click the ZIP file → **Extract All...** to any folder on your PC (e.g., `Downloads` or `D:\Tools\MediaDownloader`).
4. Open the extracted folder and double-click **`YouTube_Downloader.exe`** (or **`Launch_Downloader.bat`**).

> **Everything is already bundled inside!**  
> Pre-packaged with standalone `yt-dlp.exe`, `gallery-dl.exe`, `ffmpeg.exe`, custom icons, and dark gothic themes—ready to work 100% out of the box.

*(Optional)* If you want a Desktop or Start Menu shortcut later, right-click **`Create_Desktop_Shortcut.ps1`** → **Run with PowerShell**. The app never forces or recreates desktop shortcuts automatically on startup.

---

## 🚀 Dual-Engine Architecture

Switch seamlessly between **Video** and **Image** modes from the top bar inside the app:

### 1. 🎬 Video & Reels Engine (`yt-dlp` + `FFmpeg`)
Built for high-bitrate video, audio extraction, and social short-form video across **1,800+ websites**:

| Quality Mode | Underlying Behavior | Best For |
| :--- | :--- | :--- |
| 🌟 **4K / Max Quality** | `bv*+ba/b` merged to `.mp4` | Maximum available resolution (up to 4K/8K HDR) |
| 🖥️ **1080p Full HD** | `bestvideo*[height<=1080]+bestaudio` → `.mp4` | Fast, crisp 1080p downloads |
| 📱 **720p HD** | `bestvideo*[height<=720]+bestaudio` → `.mp4` | Smaller file sizes / quick saves |
| 🎵 **Audio Only (MP3)** | `bestaudio/best` extracted to `.mp3` | Music, podcasts, voice notes |

* **Supported Video Platforms**: YouTube (Videos & Shorts), Instagram Reels, TikTok (watermark-free public clips), Twitter/X video tweets & GIFs, Facebook Watch & Reels, Reddit (`v.redd.it` with merged sound), Twitch VODs & clips, Vimeo, Dailymotion, Bilibili, and more.
* **Live Video Preview Card**: Click **🔍 Fetch Info** (or paste a link in Video mode) to inspect thumbnail, title, channel, duration, and 4K/1080p availability before downloading.

### 2. 🖼️ Image & Gallery Engine (`gallery-dl`)
Dedicated section for static images, albums, carousels, and art boards:

* **Supported Image Platforms**: Instagram photo posts & multi-image carousels, Twitter/X original 4K multi-photo tweets, Pinterest pins & full boards, Reddit image galleries & Imgur albums, ArtStation, DeviantArt, Flickr, Pixiv, Unsplash, and more.
* **Original Resolution**: Saves full-resolution images with preserved metadata and auto-organized subfolders per site/post.
* **Live Item Counter**: Tracks downloaded image count and current filename in real time (`Downloaded X image(s)...`).

---

## 🛡️ Privacy, Stability & Windows Resilience

### 🔒 100% Privacy & Zero Telemetry
- **No Background Clipboard Sniffing**: Never reads your clipboard automatically in the background. Clipboard access only happens when you click **📋 Paste Link** or press `Ctrl+V`.
- **No Tracking or Cache Retention**: Downloads execute with `--no-cache-dir` and clean paths; no personal browsing cookies or analytics leave your computer.
- **No Hardcoded User Paths**: Settings (`settings.json`) and save locations resolve dynamically on every Windows machine (`%USERPROFILE%\Downloads\downloder` by default, or any folder you pick with **Change Folder**).

### ⚡ 1-Click Self-Updating Engines
Websites update their streaming formats often. Click **`⚡ Update Engines`** in the top header anytime to silently upgrade **both `yt-dlp.exe` and `gallery-dl.exe`** to the latest upstream releases directly inside the portable folder.

### 🖥️ Built for Windows 10 & 11
- **Silent Background Execution**: Uses `CREATE_NO_WINDOW` and hidden startup flags so no black CMD windows ever flash on screen while downloading.
- **Zero Orphaned Processes**: Clicking **⏹️ Stop** or closing the app terminates the full process tree (`taskkill /F /T`) including child `ffmpeg.exe` processes.
- **Per-Monitor High-DPI Sharpness**: Scales cleanly across 1080p, 1440p, and 4K monitors without blurry UI text.
- **Windows-Safe Filenames**: Enforces `--windows-filenames` across both engines so special characters never cause NTFS save errors.
- **Live Terminal Drawer**: Expand **▶ Show Live Terminal Logs** at the bottom anytime to inspect exact `yt-dlp` / `gallery-dl` output and troubleshoot failed links with **🔄 Try Again**.

---

## 🎨 Built-In Themes

Switch themes anytime from the top-right corner (your choice saves automatically to `settings.json`):
- 💀 **The Strain (Crimson)** — Dark crimson glow over gothic skull artwork
- 🌹 **Gothic Rose (Dark Veil)** — Deep rose aesthetic with atmospheric veil background
- 🌑 **Obsidian Dark (Stealth)** — Minimalist solid dark slate mode

---

## 👨‍💻 Running or Building from Source (Developers)

If you prefer running from Python source or compiling the `.exe` yourself:

### Prerequisites
- Windows 10 / 11 (Python 3.11 – 3.13 recommended)
- Place `ffmpeg.exe`, `yt-dlp.exe`, and `gallery-dl.exe` inside a `bin/` folder (or have them in system `PATH`).

### Run from Source
```bash
git clone https://github.com/DEATHGOD89/yt-downloder.git
cd yt-downloder
pip install -r requirements.txt
python app.py
```

### Build Standalone `.exe`
```bash
pip install pyinstaller
pyinstaller --noconfirm YouTube_Downloader.spec
```
The compiled portable folder will be output to `dist/YouTube_Downloader/`.

---

## 📁 Repository Structure

```text
├── app.py                        # CustomTkinter UI, dual-mode switcher, live metrics & themes
├── downloader.py                 # Background process manager for yt-dlp, gallery-dl, FFmpeg & updates
├── theme_manager.py              # Theme asset loader, background cropper, & portable settings.json
├── requirements.txt              # Python dependencies (customtkinter, pillow, requests, yt-dlp, gallery-dl)
├── YouTube_Downloader.spec       # PyInstaller build spec bundling assets & bin tools
├── Launch_Downloader.bat         # Universal smart launcher (portable EXE / dist EXE / Python fallback)
├── Launch_Downloader.vbs         # Silent windowless launcher script
├── Create_Desktop_Shortcut.ps1   # Optional manual script to create Desktop & Start Menu shortcuts
└── assets/                       # App icons (.ico/.png) and gothic theme backgrounds
```

---

## ⚠️ Disclaimer
This tool is intended for downloading personal backups, Creative Commons / open media, and content you have permission to save offline. Please respect copyright laws and platform Terms of Service.
