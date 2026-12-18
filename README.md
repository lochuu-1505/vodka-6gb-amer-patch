

> **Support:** 100% free & open-source. If this saved your 6GB laptop, you can [buy me a coffee on Ko-fi](https://ko-fi.com/lochuu)!# VODKA 6GB VRAM x AMER v5.2.8.1 Optimization Packs

6GB VRAM optimization patches, pre-compiled drop-in packs, portable launcher scripts, and validated `settings.ini` presets for open-source **[skuza-oss/vodka](https://github.com/skuza-oss/vodka)** (`v0.7.6` & `v0.7.7`), incorporating runtime memory optimizations reverse-ported from **[MorizBrasco/amer](https://github.com/MorizBrasco/amer)** (`v5.2.8.1`).

Built and tested on **Lenovo LOQ 15IAX9** (`i5-12450HX` + **RTX 3050 6GB Laptop 95W** + `24GB DDR5` + `NVMe SSD`) by **[Nocture PC (@locdeptrai1505)](https://www.youtube.com/@locdeptrai1505)**.

> **Disclaimer:** This repository contains **only** open-source VODKA patches, build scripts, and configuration files under GNU GPL v3. **No copyrighted game files are included or shared.**
> 


> **Support:** 100% free & open-source. If this saved your 6GB laptop, you can [buy me a coffee on Ko-fi](https://ko-fi.com/lochuu)!


---

## Download (No Coding / No Rust Compile Required!)

Grab the ready-to-use `.zip` pack from **[Releases -> Latest](../../releases/latest)**:

| Pack | Target Base | Notes | SHA-256 (`vodka.exe`) |
| :--- | :--- | :--- | :--- |
| **`VODKA_v0.7.6_x_AMER_v5.2.8.1_6GB_Pack.zip`** *(Recommended)* | `skuza-oss/vodka` `v0.7.6` (`0f331e0`) | ~45-50+ FPS w/ XeSS 2x FG, ~300 MB lower Copy VRAM on 6GB GPUs, preserves `v0.7.2-v0.7.5` VSH5 cache | `0C957F81C49A4D19E19534C519D6AB031EA81D49A8062A77ABB53A1E778B1E27` |
| **`VODKA_v0.7.7_x_AMER_v5.2.8.1_6GB_Pack.zip`** | `skuza-oss/vodka` `v0.7.7` (`6a4f304`) | Matches upstream `v0.7.7` profiles/UI; triggers a 1-time VSH5 shader rebuild on first launch | `C76807052CA4F3CC442E22321998B48B092DEF1CD9E012C3FD1011AE734C08ED` |

*(Developers who prefer compiling from source can use `vodka_v076_amer5281_6gb.patch` or `vodka_v077_amer5281_6gb.patch` included in this repo and inside each zip's `source_patch/` folder.)*

---

## Step-by-Step Beginner Installation Guide

### Step 1 — Download Official VODKA Base (SSD Only)
1. Download the official release (`vodka-win64.zip` — `v0.7.6` recommended) from **[skuza-oss/vodka/releases](https://github.com/skuza-oss/vodka/releases)**.
2. Extract it to a clean folder on an **NVMe or SATA SSD** (e.g., `D:\VODKA\`). **Never** run from a mechanical HDD or roads/world geometry will fail to stream.

### Step 2 — Drop In the 6GB Patch Files
1. Extract `VODKA_v0.7.6_x_AMER_v5.2.8.1_6GB_Pack.zip`.
2. Copy **`vodka.exe`** and **`Launch-Vodka.bat`** into your official VODKA folder (right next to `vodka-launcher.exe`) and click **Replace** when asked to overwrite `vodka.exe`.
3. Keep all original folders intact (`shader-replace\`, `dlss*\`, `xess\`, `fsr\`, `streamline\`, `D3D12\`, `scripts\`, `licenses\`).

### Step 3 — Always Start Using `Launch-Vodka.bat`
- Always double-click **`Launch-Vodka.bat`** (auto-detects your folder, applies Windows High Performance, offloads background work to E-cores via `LARP_BG_ECORES=1`, and sets `LARP_THIN_THREADS=6` so 4P-core hybrid laptops like `i5-12450HX` aren't capped to 2 threads).
- **IMPORTANT:** **NEVER** click **Update**, **Restore**, or **Trim to fit** inside the VODKA Launcher, or it will overwrite your custom 6GB `vodka.exe` or `settings.ini`!

### Step 4 — VODKA Launcher Settings
Point to your own legal game directory and apply:
- **Console:** `Series S` | **Resolution:** `1920x1080` | **Skip Intro:** `ON`
- **Stream Budget:** `Auto / Default` *(leave blank — 6GB patch locks to 23% VRAM)*
- **Card Budget:** `Auto / Default` *(leave blank)*
- **Kept Mips:** `16 MB`
- **DLSS Preset:** `Default` | **DLSS INT8:** `M-INT8` *(CRITICAL: never use Preset K FP16 or L-INT8 on 6GB cards)*
- **Ray Tracing:** `Hardware` | **Mip Bias:** `-1.7` | **Subrender Workers:** `5`
- **Prepare Mode:** `Balanced` | **Lazy Pipelines:** `ON`
- **Allow Tearing:** `ON` | **VSync:** `OFF` | **Async Compute:** `ON`

### Step 5 — Apply Tuned `settings.ini`
1. Click **Play** once to initialize `[YOUR_VODKA_FOLDER]\data\7952987A\` (exit once at the start screen).
2. Copy **`config\settings.ini`** from the zip into `[YOUR_VODKA_FOLDER]\data\7952987A\settings.ini` (replace existing file).

### Step 6 — Laptop & Windows Anti-Stutter Checklist
1. Plug in your charger and enable **Performance / Turbo Mode** (e.g., Lenovo `Fn+Q` Red).
2. Switch laptop GPU mode to **dGPU-only / MUX Switch ON** (Hybrid/Optimus adds 23–82 ms present spikes).
3. Add **Windows Defender exclusions** for both your VODKA folder and Game folder.
4. Close Chrome, Steam, Discord overlay, and other background apps (critical on 16GB RAM setups; keep Windows Pagefile on SSD).
5. **Offline Play:** Once shader prep finishes, `Launch-Vodka.bat` runs **100% offline** with no Wi-Fi required!

---

## License & Credits
- Licensed under **GNU GPL v3.0** (see [`LICENSE`](./LICENSE)).
- Upstream Base: [skuza-oss/vodka](https://github.com/skuza-oss/vodka)
- Runtime Memory Optimizations: [MorizBrasco/amer](https://github.com/MorizBrasco/amer)
- Testing, 6GB Reverse-Port & Tutorials: [Nocture PC (@locdeptrai1505)](https://www.youtube.com/@locdeptrai1505)
