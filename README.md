# Orange Pi 4 Pro (`sun60iw2`) — OS Images & Release Archive

![Board](https://img.shields.io/badge/Board-Orange%20Pi%204%20Pro-orange?style=flat-square)
![SoC](https://img.shields.io/badge/SoC-Allwinner%20A733%20(sun60iw2)-blue?style=flat-square)
![Kernel](https://img.shields.io/badge/Kernel-Linux%206.6%20%2F%206.6.98-brightgreen?style=flat-square)
![OS](https://img.shields.io/badge/OS-Ubuntu%20Resolute%20%7C%20Debian%20Trixie-purple?style=flat-square)
![Built With](https://img.shields.io/badge/Built%20With-Armbian%20%26%20GH%20Actions-informational?style=flat-square)

A consolidated reference for the Orange Pi 4 Pro (`sun60iw2`) operating system images, kernel/BSP packages, driver packs, and board configuration files in this directory.

---

## Table of Contents

- [Overview](#overview)
- [OS Images Inventory & Comparison](#os-images-inventory--comparison)
  - [Key Differences](#key-differences)
- [Custom Build Details (`6.6_20261121`)](#custom-build-details-66_20261121)
  - [1. Bootable OS Image](#1-bootable-os-image)
  - [2. Linux Kernel & Bootloader Packages (`.deb`)](#2-linux-kernel--bootloader-packages-deb)
  - [3. Board Support Package (BSP) & Desktop Packages (`.deb`)](#3-board-support-package-bsp--desktop-packages-deb)
- [Driver Packs & Local Reference Files](#driver-packs--local-reference-files)
- [Verification & Flashing](#verification--flashing)
- [Credits & References](#credits--references)

---

## Overview

The image archives in this directory are **seven distinct builds** from **four different sources** (not the same image in different compression formats):

1. **Custom Build (`6.6_20261121`)** — Built via GitHub Actions using this repository/overlay.
2. **Official Orange Pi / Xunlong v1.1.0** — Vendor Ubuntu Resolute and Debian Trixie XFCE Desktop and Server releases (`.7z`).
3. **Armbian Community** — Automated Armbian trunk CLI build (`26.11.0-trunk.130`).
4. **DietPi** — Ultra-minimal Debian 13 (Trixie) ARMv8 image.

---

## OS Images Inventory & Comparison

| Image Archive | Source / Origin | OS & Variant | Kernel | Compressed Size | Uncompressed Size |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `OrangePi4Pro_resolute_desktop-xfce_linux6.6_20261121.img.xz` | **Custom Build** (GH Actions, Nov 2026) | Ubuntu Resolute + **XFCE Desktop** | `6.6` (vendor/BSP) | 1,524.9 MiB | 7,744.0 MiB (~7.56 GiB) |
| `Orangepi4pro_1.1.0_ubuntu_resolute_desktop_xfce_linux6.6.98.7z` | **Official Orange Pi (Xunlong)** v1.1.0 (`2026-07-31`) | Ubuntu Resolute + **XFCE Desktop** | `6.6.98` (vendor) | 1,716.4 MiB | ~8,340.0 MiB (~8.14 GiB) |
| `Orangepi4pro_1.1.0_ubuntu_resolute_server_linux6.6.98.7z` | **Official Orange Pi (Xunlong)** v1.1.0 (`2026-07-31`) | Ubuntu Resolute **Server** (CLI, no GUI) | `6.6.98` (vendor) | 809.8 MiB | ~4,084.0 MiB (~3.99 GiB) |
| `Orangepi4pro_1.1.0_debian_trixie_desktop_xfce_linux6.6.98.7z` | **Official Orange Pi (Xunlong)** v1.1.0 (`2026-07-31`) | **Debian 13 (Trixie)** + **XFCE Desktop** | `6.6.98` (vendor) | 1,334.6 MiB | 7,016.0 MiB (~6.85 GiB) |
| `Orangepi4pro_1.1.0_debian_trixie_server_linux6.6.98.7z` | **Official Orange Pi (Xunlong)** v1.1.0 (`2026-07-31`) | **Debian 13 (Trixie)** **Server** (CLI, no GUI) | `6.6.98` (vendor) | 805.5 MiB | 4,220.0 MiB (~4.12 GiB) |
| `Armbian_community_26.11.0-trunk.130_Orangepi4pro_resolute_vendor_6.6.98.img.xz` | **Armbian Community** trunk (`26.11.0-trunk.130`) | Ubuntu Resolute **Minimal/CLI** (no GUI) | `6.6.98` (vendor) | 590.3 MiB | 2,880.0 MiB (~2.81 GiB) |
| `DietPi_OrangePi4Pro-ARMv8-Trixie.img.xz` | **DietPi** official ARMv8 release | **Debian 13 (Trixie)** ultra-minimal CLI | *(ARMv8 release)* | 123.9 MiB | 633.0 MiB |

### Key Differences

- **Custom XFCE vs. Official Orange Pi v1.1.0 XFCE**: Both provide Ubuntu Resolute + XFCE on a 6.6 vendor kernel, but they are separate builds. The custom `.img.xz` is ~7.56 GiB uncompressed (Nov 2026), whereas the official Xunlong `.7z` contains `Orangepi4pro_1.1.0_ubuntu_resolute_desktop_xfce_linux6.6.98.img` (~8.14 GiB, dated `2026-07-31`) alongside its `.img.sha` file.
- **Official Server vs. Armbian Community CLI**: Both are headless Ubuntu Resolute images on `6.6.98`. Official Server (~3.99 GiB uncompressed) uses Xunlong's `orangepi-build` userspace, while Armbian Community (~2.81 GiB uncompressed) is an Armbian CI trunk build configured via `orangepi4pro.csc` (`KERNEL_TARGET="vendor"`).
- **Official Orange Pi v1.1.0 Debian Trixie vs. Ubuntu Resolute**: Xunlong's v1.1.0 (`2026-07-31`) `.7z` releases are available in both Ubuntu Resolute and Debian 13 (Trixie) variants for XFCE Desktop and Server, all using the `6.6.98` vendor kernel and `orangepi-build` userspace. Each `.7z` archive contains the `.img` and its `.img.sha` checksum file.
- **DietPi vs. Official Debian Trixie**: While Official Orange Pi v1.1.0 provides full **Debian 13 (Trixie)** Desktop (~6.85 GiB uncompressed) and Server (~4.12 GiB uncompressed) builds, DietPi is stripped down to 633.0 MiB uncompressed for minimal `dietpi-software` provisioning.

---

## Custom Build Details (`6.6_20261121`)

The custom release artifacts break down into three categories:

### 1. Bootable OS Image

- **`OrangePi4Pro_resolute_desktop-xfce_linux6.6_20261121.img.xz`** (~1.52 GiB)
  - Partitioned disk image containing U-Boot SPL/bootloader in raw sectors, FAT `/boot` partition, and ext4 root filesystem with Ubuntu Resolute + XFCE desktop pre-installed.
- **`OrangePi4Pro_resolute_desktop-xfce_linux6.6_20261121.img.xz.sha256`** & **`SHA256SUMS`**
  - Checksum files used to verify image integrity prior to flashing.

### 2. Linux Kernel & Bootloader Packages (`.deb`)

These packages are pre-installed inside the bootable image and provided separately so you can upgrade, reinstall, or compile out-of-tree modules without rebuilding the full OS image:

| Package | Approx. Size | Description |
| :--- | :--- | :--- |
| `linux-image-next-sun60iw2_1.2.0_arm64.deb` | ~17.9 MB | Linux kernel binary (`Image`), device tree bindings, and compiled kernel modules (`/lib/modules/...`). |
| `linux-image-next-sun60iw2-dbg_1.2.0_arm64.deb` | ~275 MB | Unstripped kernel binary with debug symbols (`vmlinux`) for `gdb`, `kgdb`, or `crash`. Not needed for normal use. |
| `linux-dtb-next-sun60iw2_1.2.0_arm64.deb` | ~83 KB | Compiled Device Tree Blobs (`.dtb`) and overlays (`.dtbo`) for Allwinner A733 (`sun60iw2`), mapping pinmux, clocks, power rails, PCIe/NVMe, and Orange Pi 4 Pro peripherals. |
| `linux-headers-next-sun60iw2_1.2.0_arm64.deb` | ~14 MB | C headers and Makefiles matching this kernel build for DKMS or out-of-tree modules (e.g., WireGuard, third-party USB/Wi-Fi drivers). |
| `linux-libc-dev-next-sun60iw2_1.2.0_arm64.deb` | ~7 KB | Linux UAPI headers exported for glibc / userspace compilation. |
| `linux-u-boot-next-orangepi4pro_1.2.0_arm64.deb` | ~731 KB | Compiled U-Boot v2018.05 bootloader (`boot0`, SPL, `u-boot.bin`, and flashing scripts). |

### 3. Board Support Package (BSP) & Desktop Packages (`.deb`)

Customized Xunlong/Armbian helper packages for the Orange Pi 4 Pro environment:

| Package | Approx. Size | Description |
| :--- | :--- | :--- |
| `orangepi-bsp-cli-orangepi4pro_1.2.0_arm64.deb` | ~226 KB | Hardware bring-up configuration, `/etc/armbian*` release files, board systemd service units, and Orange Pi 4 Pro tweaks. |
| `orangepi-config_1.2.0_all.deb` | ~114 KB | `orangepi-config` TUI utility (Wi-Fi, locale, timezone, SSH, DT overlays, and system settings). |
| `orangepi-firmware_1.2.0_all.deb` | ~13.8 MB | Binary firmware blobs for board peripherals (e.g., AIC8800 Wi-Fi 6 / Bluetooth, PowerVR Rogue GPU, VPU codecs). |
| `orangepi-resolute-desktop-xfce_1.2.0_all.deb` | ~2.1 MB | Default XFCE desktop profiles, themes, panel layouts, wallpapers, and launchers for Ubuntu Resolute. |
| `orangepi-plymouth-theme_1.2.0_all.deb` | ~106 KB | Graphical Orange Pi Plymouth boot splash screen. |
| `orangepi-zsh_1.2.0_all.deb` | ~7.2 MB | Optional pre-configured Zsh shell with themes and autocompletion plugins. |

---

## Driver Packs & Local Reference Files

- **`opi4pro-wifi-driverpack.tar.gz`** — Standalone Wi-Fi driver pack for Orange Pi 4 Pro.
- **`opi4pro-kali-wifi-ap-driverpack.tar.gz`** — Wi-Fi AP / Kali-oriented driver pack.
- **`opi4pro-npu-driverpack.tar.gz`** — NPU driver pack.
- **`orangepi4pro.csc`** — Armbian community board configuration for Orange Pi 4 Pro (`BOARDFAMILY="sun60iw2"`, `KERNEL_TARGET="vendor"`, SPI-NOR MTD U-Boot flashing helpers).
- **`Opi-patch-README.md`** — Upstream overlay/patch notes from `jonas5/orangepi-4pro-armbian` (noting active mainline work moved to `jonas5/orangepi-4pro-kernel`).
- **`OrangePi_4_Pro_A733_User Manual_v1.4.pdf`** — Official Orange Pi 4 Pro (Allwinner A733) User Manual v1.4.

---

## Verification & Flashing

1. **Verify the `.img.xz` checksum** before flashing:
   ```bash
   sha256sum -c OrangePi4Pro_resolute_desktop-xfce_linux6.6_20261121.img.xz.sha256
   ```
2. **Flash to MicroSD or eMMC** using [Raspberry Pi Imager](https://www.raspberrypi.com/software/), [balenaEtcher](https://etcher.balena.io/), or `dd` (replace `/dev/sdX` with your target block device):
   ```bash
   xzcat OrangePi4Pro_resolute_desktop-xfce_linux6.6_20261121.img.xz | sudo dd of=/dev/sdX bs=4M status=progress conv=fsync
   ```
   For `.7z` archives (official Orange Pi releases), extract with `7z x <archive>.7z`, verify against the included `.img.sha` file, and flash the extracted `.img`.

---

## Credits & References

- **[Armbian](https://www.armbian.com/)** & **[Armbian Community](https://github.com/armbian/build)** — Build framework, board configuration infrastructure, and community trunk builds.
- **[jonas5](https://github.com/jonas5)** — Orange Pi 4 Pro Armbian overlay, mainline kernel/DTB work (`orangepi-4pro-armbian` / `orangepi-4pro-kernel`).
- **`sun60iw2`** — Allwinner A733 SoC family support, blobs, and device tree infrastructure.
- **[Orange Pi (Xunlong)](http://www.orangepi.org/)** — Official Orange Pi 4 Pro hardware, BSP packages, vendor `6.6.98` kernel, and v1.1.0 reference images.
# PAM
