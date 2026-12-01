# TS-7100-Z Custom Embedded Linux (Buildroot `BR2_EXTERNAL`)

A minimal, custom embedded Linux distribution built from scratch for the **embeddedTS TS-7100-Z** (NXP i.MX6UL, ARM Cortex-A7, 240×320 onboard LCD) using **Buildroot** as an out-of-tree `BR2_EXTERNAL` project.

## Features
* **Toolchain:** Cross-compiled ARM Cortex-A7 toolchain with `glibc`
* **Vendor BSP Kernel:** `embeddedTS/linux-lts` (`v6.6.163-ts`) with `tsimx6ul_defconfig` and `imx6ul-ts7100-1.dtb`
* **Root Filesystem:** `initramfs` bundled into `zImage` with BusyBox and SysVinit
* **Networking & Access:** Automatic Ethernet DHCP (`eth0`) and **Dropbear SSH** server
* **Custom Buildroot Package (`fb-demo`):** A cross-compiled C application that `mmap`s `/dev/fb0` and draws RGB test stripes directly to the 240×320 onboard LCD
* **Auto-Start & Auto-Boot:** SysVinit startup script (`/etc/init.d/S99status`) + U-Boot Distro Boot (`extlinux.conf`)

## Repository Layout
```text
ts7100z-br-external/
├── external.desc                     # BR2_EXTERNAL metadata (name: TS7100Z)
├── external.mk                       # Includes custom package Makefiles
├── Config.in                         # Includes custom package Kconfig menus
├── configs/
│   └── ts7100z_defconfig             # Saved minimal Buildroot configuration
├── board/ts7100z/
│   ├── extlinux.conf                 # U-Boot Distro Boot config for USB auto-boot
│   └── rootfs_overlay/
│       └── etc/
│           ├── network/interfaces    # eth0 DHCP configuration
│           └── init.d/S99status      # Launches fb-demo on boot
└── package/fb-demo/
    ├── Config.in                     # Kconfig entry (BR2_PACKAGE_FB_DEMO)
    ├── fb-demo.mk                    # Buildroot generic-package recipe
    └── src/fb-demo.c                 # Linux framebuffer (/dev/fb0) C application
```

## Build Instructions

### 1. Prerequisites (Ubuntu/Debian)
```bash
sudo apt update
sudo apt install -y sed make binutils build-essential gcc g++ bash patch gzip bzip2 perl tar cpio unzip rsync file bc wget git python3 libncurses-dev
```

### 2. Clone Buildroot & This Repository
```bash
mkdir -p ~/embedded-ts7100 && cd ~/embedded-ts7100
git clone https://gitlab.com/buildroot.org/buildroot.git
cd buildroot && git checkout 2025.02.20
cd ..
git clone <your-github-repo-url> ts7100z-br-external
```

### 3. Configure & Build
```bash
cd ~/embedded-ts7100/buildroot
make BR2_EXTERNAL=../ts7100z-br-external ts7100z_defconfig
make
```

Outputs are generated in `buildroot/output/images/` (`zImage`, `imx6ul-ts7100-1.dtb`, `sdcard.img`).

## Deploying & Booting (USB Drive)
1. Flash `output/images/sdcard.img` to a USB drive (or copy `zImage` and `imx6ul-ts7100-1.dtb` to a FAT32 partition).
2. Copy `board/ts7100z/extlinux.conf` to `/extlinux/extlinux.conf` on the USB drive's first partition for automatic U-Boot Distro Boot.
3. Plug the USB drive into the TS-7100-Z and power on.
   * **Serial Console:** 115200 8N1 (`/dev/ttyUSB0`)
   * **SSH:** `ssh root@<board-ip>` (password: `root`)
   * **Manual LCD test:** Run `fb-demo` from the shell
