# 🎒 Portable Survival Kit

> **A self-contained, offline-first survival resource platform** — bringing together local AI assistants, offline wikis, translation tools, maps, and an extensive survival ebook library. All designed to work without internet access.

![License](https://img.shields.io/badge/license-OPEN-green)
![Platform](https://img.shields.io/badge/platform-Windows-blue)
![Offline](https://img.shields.io/badge/offline-first-orange)

---

## 📖 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Project Structure](#project-structure)
- [Quick Start](#quick-start)
- [Components](#components)
  - [LocalLLMs](#localllms)
  - [LocalWiki](#localwiki)
  - [LocalTranslate](#localtranslate)
  - [LocalMaps](#localmaps)
  - [Survival Ebooks](#survival-ebooks)
- [System Requirements](#system-requirements)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)
- [License](#license)
- [Disclaimer](#disclaimer)

---

## 🌍 Overview

The **Portable Survival Kit** is a comprehensive offline survival resource designed for emergency preparedness, remote operations, and situations where internet connectivity is unavailable or unreliable.

This kit integrates:
- 🤖 **Local AI Chatbots** — Run AI models locally for general assistance, translation, and reasoning
- 📚 **Offline Wikipedia** — Full Wikipedia dumps accessible without internet
- 🗣️ **Translation Tools** — Offline translation applications
- 🗺️ **Offline Maps** — OsmAnd+ for offline navigation
- 📄 **Survival Library** — Curated collection of military and civilian survival manuals

All components are portable and can run from a USB drive or external storage.

---

## ✨ Features

| Feature | Description |
|---------|-------------|
| 🚀 **Portable** | Run from USB drive or external storage — no installation required |
| 🌐 **Offline-First** | All components work without internet connectivity |
| 🤖 **Local AI** | Multiple AI models for chat, translation, and reasoning |
| 📚 **Knowledge Base** | Full Wikipedia dumps and survival manuals |
| 🗺️ **Navigation** | Offline maps with OsmAnd+ |
| 🛠️ **Easy Setup** | One-click batch scripts for setup and execution |

---

## 📁 Project Structure

```
PortableSurvivalKit/
├── LocalLLMs/              # Local AI chatbot system (Ollama)
│   ├── bin/                # Ollama binaries and chat UI
│   ├── dep/                # Dependencies
│   ├── static/             # Web UI assets
│   ├── setup.bat           # Download and setup Ollama
│   ├── run.bat             # Start Ollama server + chat UI
│   ├── runCPU.bat          # CPU-only mode
│   └── download.bat        # Interactive model downloader
├── LocalWiki/              # Offline Wikipedia (Kiwix)
│   ├── files/              # Kiwix application
│   ├── zlms/               # Downloaded .zim wiki files
│   ├── setup.bat           # Download and setup Kiwix
│   ├── run.bat             # Launch Kiwix desktop
│   └── Download.bat        # Interactive Wikipedia downloader
├── LocalTranslate/         # Offline translation tools
│   ├── lingo_0.0.2_x64-setup.exe   # Lingo translator installer
│   └── RTranslator_2.1.5.apk       # Android translation app
├── LocalMaps/              # Offline navigation
│   └── osmand_plus.apk     # OsmAnd+ for Android (offline maps)
├── Survival Ebooks/        # Survival manual library
│   ├── 01_First_Aid_Medical/
│   ├── 02_Shelter_Building/
│   ├── 03_Nuclear_CBRN/
│   ├── 04_Survival_Skills/
│   ├── 05_Combat_Self_Defense/
│   ├── 06_Military_Field_Manuals/
│   ├── 07_Bug_Out_Bags_Kits/
│   ├── 08_General_Preparedness/
│   ├── 09_Navigation_Maps/
│   ├── 10_Wild_Edibles_Foraging/
│   ├── PDF_Library.html    # Interactive library browser
│   ├── generate_html.py    # Library generator script
│   └── organize_pdfs.py    # PDF organization script
└── README.md
```

---

## 🚀 Quick Start

### Initial Setup

1. **Setup Local AI (Ollama)**
   ```batch
   cd LocalLLMs
   setup.bat
   ```

2. **Setup Offline Wiki (Kiwix)**
   ```batch
   cd LocalWiki
   setup.bat
   ```

3. **Download Content**
   - Run `download.bat` in `LocalLLMs/` to download AI models
   - Run `Download.bat` in `LocalWiki/` to download Wikipedia dumps

### Running Components

| Component | Command |
|-----------|---------|
| **Local AI Chat** | `LocalLLMs\run.bat` |
| **Offline Wiki** | `LocalWiki\run.bat` |
| **Ebook Library** | Open `Survival Ebooks\PDF_Library.html` in browser |

---

## 🧩 Components

### LocalLLMs

**Local Large Language Models** powered by [Ollama](https://ollama.ai/).

#### Features
- Run AI models locally without internet
- Multiple model options for different use cases
- Web-based chat interface
- Models stored locally in `LocalLLMs/data/`

#### Available Models

| Model | RAM | Use Case |
|-------|-----|----------|
| dolphin3-8b | 8GB+ | General Purpose (Coding, Math, Agents) |
| qwen3-8b | 8GB+ | High-performance General Chat & Reasoning |
| deepseek-r1-8b | 8GB+ | Complex Reasoning (Scientific/Math) |
| gemma3-1b | 2GB+ | Vision & Text for Edge/Mobile |
| llama3.2-3b | 4GB+ | Fast General Purpose |
| qwen2.5-1m-7b | 8GB+ | Extreme Long-Context (1M tokens) |
| gpt-oss-20b | 24GB+ | Advanced Logic & Large Scale Tasks |
| translategemma3-12b | 12GB+ | High-Fidelity Translation |
| mistral-7b | 8GB+ | Versatile, Multi-purpose |

#### Usage
```batch
cd LocalLLMs
run.bat          # Start server and chat UI
download.bat     # Download additional models
```

---

### LocalWiki

**Offline Wikipedia** powered by [Kiwix](https://kiwix.org/).

#### Features
- Full Wikipedia dumps accessible offline
- Multiple size options (from 319 MB to 47+ GB)
- Search and browse functionality
- ZIM file format support

#### Available Wikipedia Packages

| Package | Size | Description |
|---------|------|-------------|
| Wikipedia 100 | 319 MB | Top 100 most-viewed articles |
| Wikipedia Mini | 11.5 GB | Text-only, compressed |
| Wikipedia WP1-0.8 (No Pic) | 1.84 GB | 45k best articles, no images |
| Wikipedia WP1-0.8 (Maxi) | 7.45 GB | 45k best articles, with images |
| Wikipedia (No Pic) | 47.7 GB | Full dump without images |

#### Usage
```batch
cd LocalWiki
run.bat          # Launch Kiwix desktop
Download.bat     # Download Wikipedia ZIM files
```

---

### LocalTranslate

**Offline Translation Tools**

| Tool | Platform | Description |
|------|----------|-------------|
| Lingo | Windows | Desktop translation application |
| RTranslator | Android | Mobile translation app (APK) |

---

### LocalMaps

**Offline Navigation**

| Tool | Platform | Description |
|------|----------|-------------|
| OsmAnd+ | Android | Offline maps, navigation, and points of interest |

Download map regions in advance for offline use.

---

### Survival Ebooks

**Comprehensive Survival Library**

#### Categories

| Category | Files | Description |
|----------|-------|-------------|
| 01 First Aid Medical | 6 | Medical guides, field medicine, emergency care |
| 02 Shelter Building | 3 | Fallout shelters, emergency construction |
| 03 Nuclear CBRN | 5 | Nuclear survival, EMP, contamination avoidance |
| 04 Survival Skills | 12 | General survival, cold weather, water, food |
| 05 Combat Self Defense | 3 | Martial arts, combatives, close quarters |
| 06 Military Field Manuals | 5 | US Army/Marine Corps field manuals |
| 07 Bug Out Bags Kits | — | Emergency kits and loadout guides |
| 08 General Preparedness | — | Emergency planning and readiness |
| 09 Navigation Maps | — | Map reading and land navigation |
| 10 Wild Edibles Foraging | — | Plant identification and foraging |

#### Interactive Library Browser

Open `Survival Ebooks/PDF_Library.html` in any web browser for:
- Categorized browsing
- Search functionality
- Direct PDF access
- Statistics dashboard

---

## 💻 System Requirements

### Minimum Requirements

| Component | CPU | RAM | Storage |
|-----------|-----|-----|---------|
| LocalLLMs (1B models) | Dual-core | 2GB | 2GB |
| LocalLLMs (7B models) | Quad-core | 8GB | 8GB |
| LocalLLMs (20B+ models) | 8-core+ | 24GB | 24GB |
| LocalWiki | Dual-core | 2GB | 50GB+ |
| LocalTranslate | Dual-core | 1GB | 500MB |
| Survival Ebooks | Any | 512MB | 2GB |

### Recommended
- **OS:** Windows 10/11 (64-bit)
- **Storage:** SSD for faster model loading
- **GPU:** NVIDIA GPU with CUDA support (for faster AI inference)

---

## 🔧 Troubleshooting

### LocalLLMs Issues

**Ollama won't start:**
- Ensure `setup.bat` has been run first
- Check if port 11434 is available
- Run as administrator if permission errors occur

**Models not downloading:**
- Verify internet connection
- Check available disk space
- Try alternative models from the menu

**Slow inference:**
- Use smaller models (1B-3B parameter range)
- Close other memory-intensive applications
- Consider CPU-only mode with `runCPU.bat`

### LocalWiki Issues

**Kiwix won't open ZIM files:**
- Ensure ZIM files are in `LocalWiki/zlms/` folder
- Verify file integrity (ZIM files are large downloads)
- Re-download if corrupted

### General Issues

**Scripts fail to run:**
- Right-click → "Run as Administrator"
- Check Windows Defender / antivirus settings
- Ensure PowerShell execution policy allows scripts

---

## 🤝 Contributing

Contributions are welcome! Areas for improvement:

1. **Documentation** — Improve guides, add tutorials
2. **Scripts** — Enhance automation and setup processes
3. **Resources** — Add new survival resources (public domain only)
4. **UI/UX** — Improve the ebook library interface

---

## 📜 License

This project contains a mix of:
- **Public Domain** — US Government works (military manuals, FEMA documents)
- **Open Source** — Ollama, Kiwix, and associated tools
- **Creative Commons** — Various survival guides

Individual components retain their original licenses.

---

## ⚠️ Disclaimer

This kit is for **educational and preparedness purposes only**. 

- Always verify information with official sources
- Seek professional training for medical, survival, and emergency procedures
- The authors are not responsible for misuse or outcomes from applying this information
- Some materials may be outdated — check publication dates

---

## 🔗 Resources

- [Ollama Documentation](https://ollama.ai/)
- [Kiwix Official](https://kiwix.org/)
- [OsmAnd Maps](https://osmand.net/)
- [Archive.org Survival Collection](https://archive.org/)

---

**Stay prepared. Stay safe.** 🏕️
