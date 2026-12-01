# TS-7100-Z Custom Embedded Linux (Buildroot `BR2_EXTERNAL`)

A complete, production-oriented embedded Linux distribution built from scratch for the **embeddedTS TS-7100-Z** (NXP i.MX6UL, ARM Cortex-A7, 240×320 onboard LCD) using **Buildroot 2025.02.20** as an out-of-tree `BR2_EXTERNAL` project.

## Features
* **Toolchain:** Cross-compiled ARM Cortex-A7 toolchain with `glibc` + exportable standalone SDK (`make sdk`)
* **Vendor BSP Kernel:** `embeddedTS/linux-lts` (`v6.6.163-ts`) with `tsimx6ul_defconfig`, `imx6ul-ts7100-1.dtb`, and kernel config fragment (`linux-fbcon.fragment`)
* **Root Filesystem:** `initramfs` bundled into `zImage` (plus `SquashFS` read-only rootfs image), BusyBox, SysVinit, and `post-build.sh` (`/etc/build-info`)
* **Networking & Access:** Automatic Ethernet DHCP (`eth0`) and **Dropbear SSH** (with `BR2_GLOBAL_PATCH_DIR` patch example)
* **Custom CMake Package (`fb-demo`):** Cross-compiled C application (`cmake-package`) that `mmap`s `/dev/fb0` and draws RGB test stripes directly to the 240×320 onboard LCD
* **Hands-Free Boot:** U-Boot `boot.scr` compiled via `host-uboot-tools` (`mkimage`) in `post-image.sh` and packed into `ts7100z-usb.img` via `genimage.cfg` (plus `boot-emmc.cmd` for permanent internal eMMC boot)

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

## Deploying

### Option A: USB Drive (Non-Destructive)
```bash
sudo dd if=output/images/ts7100z-usb.img of=/dev/sdX bs=4M status=progress && sync
```
Plug into the TS-7100-Z and power on—U-Boot automatically boots `boot.scr` from `usb0`.

### Option B: Permanent Internal eMMC (`/dev/mmcblk0p1`)
1. Compile `board/ts7100z/boot-emmc.cmd` using `output/host/bin/mkimage`:
   ```bash
   ./output/host/bin/mkimage -A arm -T script -C none -n "TS-7100-Z eMMC Boot" \
     -d ../ts7100z-br-external/board/ts7100z/boot-emmc.cmd /tmp/boot-emmc.scr
   ```
2. Boot from USB, SSH in, mount `/dev/mmcblk0p1 /mnt`, back up `/mnt/boot`, and remove the factory `zImage` symlink (`rm /mnt/boot/zImage`).
3. Copy `output/images/zImage`, `output/images/imx6ul-ts7100-1.dtb`, and `/tmp/boot-emmc.scr` (as `boot.scr`) to `/mnt/boot/`, run `sync && umount /mnt`, unplug USB, and reboot.
