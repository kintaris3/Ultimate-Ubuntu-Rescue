# Ultimate Ubuntu Rescue

An interactive system repair, disk space reclaimer, and diagnostic toolkit for Ubuntu 26.04+—part of **The Ultimate Ubuntu Suite**.

![Preview](UUR_Preview.png)

## Features
- **Fix Broken Packages & APT Locks:** Safely detects active package processes before clearing stale locks, running `dpkg --configure -a`, and repairing broken dependencies (`apt install -f`).
- **Deep Disk Space Reclaimer:** Trims old systemd journal logs, removes disabled/old Snap revisions, purges unused Flatpak runtimes, clears caches, and shows exact before/after free space.
- **One-Click Service Reset:** Restarts `NetworkManager`, user-space `PipeWire`/`PulseAudio`, and `Bluetooth` services without needing a full reboot.
- **System & Hardware Health Report:** Checks disk usage, RAM/swap, failed systemd services, active GPU drivers, and critical boot errors.
- **Full Auto-Rescue Mode:** Runs every diagnostic and repair module back-to-back in a single pass.

## Installation & Quick Start

### Option 1: Instant Run (No Download Needed)
Run directly in your terminal right when you need a fix:
```bash
bash <(wget -qO- [https://raw.githubusercontent.com/kintaris3/Ultimate-Ubuntu-Rescue/main/ultimate-rescue.sh](https://raw.githubusercontent.com/kintaris3/Ultimate-Ubuntu-Rescue/main/ultimate-rescue.sh))
```

### Option 2: Install as a Desktop App (`.deb`)
```bash
wget [https://github.com/kintaris3/Ultimate-Ubuntu-Rescue/releases/download/v1.0/UUR_v1.0.zip](https://github.com/kintaris3/Ultimate-Ubuntu-Rescue/releases/download/v1.0/UUR_v1.0.zip) && unzip UUR_v1.0.zip && sudo apt install ./UUR_v1.0/ultimate-ubuntu-rescue_1.0_all.deb
```

### Option 3: Manual Download
1. Download `UUR_v1.0.zip` from the [Releases](https://github.com/kintaris3/Ultimate-Ubuntu-Rescue/releases) page.
2. Right-click `UUR_v1.0.zip` and select **Extract Here**.
3. Open the `UUR_v1.0` folder and double-click `ultimate-ubuntu-rescue_1.0_all.deb` to install via App Center, or run `sudo apt install ./UUR_v1.0/ultimate-ubuntu-rescue_1.0_all.deb`.
4. Press the **Super** key and launch **Ultimate Ubuntu Rescue**.

## The Complete Ultimate Ubuntu Suite
- [Ultimate Ubuntu Kickstart](https://github.com/kintaris3/Ultimate-Ubuntu-Kickstart) — Day-1 post-install setup & debloater
- [Ultimate Ubuntu Updater](https://github.com/kintaris3/Ultimate-Ubuntu-Updater) — One-click APT, Flatpak, & Snap maintenance
- [Ultimate Ubuntu Rescue](https://github.com/kintaris3/Ultimate-Ubuntu-Rescue) — System repair, space recovery, & hardware diagnostics
- [Ultimate Ubuntu Backup](https://github.com/kintaris3/Ultimate-Ubuntu-Backup) — System snapshots, personal backups, & migration cloning
- [Ultimate Ubuntu Retro](https://github.com/kintaris3/Ultimate-Ubuntu-Retro) — Hardware-aware emulation & controller configurator
- [Ultimate Ubuntu Revival](https://github.com/kintaris3/Ultimate-Ubuntu-Revival) — Thermal, ZRAM, Wi-Fi, & performance optimizer for older hardware

