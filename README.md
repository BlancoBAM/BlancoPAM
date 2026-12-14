# Orange Pi 4 Pro (`sun60iw2`) — BlancoPAM OS Images, Overlays & FlameWM Packaging

![Board](https://img.shields.io/badge/Board-Orange%20Pi%204%20Pro-orange?style=flat-square)
![SoC](https://img.shields.io/badge/SoC-Allwinner%20A733%20(sun60iw2)-blue?style=flat-square)
![Kernel](https://img.shields.io/badge/Kernel-Linux%206.6%20%2F%206.6.98-brightgreen?style=flat-square)
![OS](https://img.shields.io/badge/OS-Ubuntu%20Resolute%20%7C%20Debian%20Trixie-purple?style=flat-square)
![Desktop](https://img.shields.io/badge/Desktop-XFCE%20%7C%20FlameWM%20(arm64)-red?style=flat-square)
![Built With](https://img.shields.io/badge/Built%20With-Armbian%2C%20DietPi%20%26%20GH%20Actions-informational?style=flat-square)

A consolidated repository of build workflows, kernel patches, board configurations, driver packs, and standalone desktop packaging for the **Orange Pi 4 Pro** (`Allwinner A733` / `sun60iw2`), covering custom **Ubuntu**, **Debian Trixie**, **DietPi**, **Armbian**, and **FlameWM (`arm64`)** deployments.

---

## Table of Contents

- [Overview](#overview)
- [OS Images & Release Artifacts Inventory](#os-images--release-artifacts-inventory)
  - [Key Differences](#key-differences)
- [Customizations & Modifications by Image](#customizations--modifications-by-image)
  - [1. Custom Ubuntu Resolute XFCE (`build.yml`)](#1-custom-ubuntu-resolute-xfce-buildyml)
  - [2. Custom DietPi Trixie (`build-dietpi-armbian.yml`)](#2-custom-dietpi-trixie-build-dietpi-armbianyml)
  - [3. Custom Armbian Community + jonas5 Overlays (`build-dietpi-armbian.yml`)](#3-custom-armbian-community--jonas5-overlays-build-dietpi-armbianyml)
- [FlameWM (`arm64`) Modifications & Technical Details](#flamewm-arm64-modifications--technical-details)
  - [1. `aarch64` `c_char` FFI Portability Fix (`window_material.rs`)](#1-aarch64-c_char-ffi-portability-fix-window_materialrs)
  - [2. Complete X11/Wayland/EGL/PAM Build Dependencies](#2-complete-x11waylandeglpam-build-dependencies)
  - [3. `nosuid` / Rootless Container & `qemu-aarch64` OOM Mitigations](#3-nosuid--rootless-container--qemu-aarch64-oom-mitigations)
  - [4. CI Packaging (`glibc 2.35` Baseline) & Standalone Installer](#4-ci-packaging-glibc-235-baseline--standalone-installer)
- [Usage Instructions](#usage-instructions)
  - [On an Orange Pi 4 Pro (microSD / eMMC / NVMe)](#on-an-orange-pi-4-pro-microsd--emmc--nvme)
  - [Installing FlameWM on Any Running Debian/Ubuntu Board](#installing-flamewm-on-any-running-debianubuntu-board)
  - [In a VM, Chroot, or `kiri` Container (`qemu-aarch64`)](#in-a-vm-chroot-or-kiri-container-qemu-aarch64)
  - [On a Cloud OS / ARM64 Runner](#on-a-cloud-os--arm64-runner)
- [Repository Sources & Reference Files](#repository-sources--reference-files)
- [Credits & References](#credits--references)

---

## Overview

This repository manages **nine distinct image/package lanes** across **five upstream origins**:

1. **BlancoPAM Custom Builds** — Automated via GitHub Actions:
   - Custom Ubuntu Resolute XFCE (`build.yml`)
   - Custom DietPi Trixie with staged driver packs (`build-dietpi-armbian.yml`)
   - Custom Armbian Community Resolute with `jonas5` overlays (`build-dietpi-armbian.yml`)
   - Prebuilt **FlameWM `arm64` `.deb` & tarball** (`build-flamewm-arm64.yml`)
2. **Official Orange Pi / Xunlong v1.1.0** — Vendor Ubuntu Resolute and Debian Trixie XFCE Desktop and Server releases (`.7z`).
3. **Armbian Community** — Automated Armbian trunk CLI build (`26.11.0-trunk.130`).
4. **DietPi** — Ultra-minimal Debian 13 (Trixie) ARMv8 image.
5. **ArkFlame FlameWM** — Rust/Wayland/X11 desktop environment & compositor packaged for `arm64`.

---

## OS Images & Release Artifacts Inventory

| Artifact / Image Archive | Source / Origin | OS & Variant | Kernel / Baseline | Compressed / Package Size | Uncompressed Size |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `OrangePi4Pro_resolute_desktop-xfce_linux6.6_20261121.img.xz` | **BlancoPAM Custom Build** (`build.yml`) | Ubuntu Resolute + **XFCE Desktop** | `6.6` (patched vendor/BSP) | 1,524.9 MiB | 7,744.0 MiB (~7.56 GiB) |
| `DietPi_OrangePi4Pro-ARMv8-Trixie-custom.img.xz` | **BlancoPAM Custom DietPi** (`build-dietpi-armbian.yml`) | **Debian 13 (Trixie)** + **FlameWM & SDDM** + driver packs | *(ARMv8 DietPi)* | ~400–600 MiB | ~2.6 GiB |
| `Armbian_community_26.11.0-trunk.130_Orangepi4pro_resolute_vendor_6.6.98-jonas5-overlay.img.xz` | **BlancoPAM Custom Armbian** (`build-dietpi-armbian.yml`) | Ubuntu Resolute + **FlameWM & SDDM** + **`jonas5` overlays** | `6.6.98` (vendor + `jonas5` DTB/FW) | ~800 MiB–1.1 GiB | ~4.9 GiB |
| `flamewm_<version>_arm64.deb` / `flamewm-<version>-linux-aarch64.tar.gz` | **BlancoPAM FlameWM CI** (`build-flamewm-arm64.yml`) | **FlameWM** Wayland/X11 Desktop (`arm64`) | `glibc 2.35` (Ubuntu 22.04+) | ~30–60 MB | — |
| `Orangepi4pro_1.1.0_ubuntu_resolute_desktop_xfce_linux6.6.98.7z` | **Official Orange Pi (Xunlong)** v1.1.0 (`2026-07-31`) | Ubuntu Resolute + **XFCE Desktop** | `6.6.98` (vendor) | 1,716.4 MiB | ~8,340.0 MiB (~8.14 GiB) |
| `Orangepi4pro_1.1.0_ubuntu_resolute_server_linux6.6.98.7z` | **Official Orange Pi (Xunlong)** v1.1.0 (`2026-07-31`) | Ubuntu Resolute **Server** (CLI, no GUI) | `6.6.98` (vendor) | 809.8 MiB | ~4,084.0 MiB (~3.99 GiB) |
| `Orangepi4pro_1.1.0_debian_trixie_desktop_xfce_linux6.6.98.7z` | **Official Orange Pi (Xunlong)** v1.1.0 (`2026-07-31`) | **Debian 13 (Trixie)** + **XFCE Desktop** | `6.6.98` (vendor) | 1,334.6 MiB | 7,016.0 MiB (~6.85 GiB) |
| `Orangepi4pro_1.1.0_debian_trixie_server_linux6.6.98.7z` | **Official Orange Pi (Xunlong)** v1.1.0 (`2026-07-31`) | **Debian 13 (Trixie)** **Server** (CLI, no GUI) | `6.6.98` (vendor) | 805.5 MiB | 4,220.0 MiB (~4.12 GiB) |
| `Armbian_community_26.11.0-trunk.130_Orangepi4pro_resolute_vendor_6.6.98.img.xz` | **Armbian Community** trunk (`26.11.0-trunk.130`) | Ubuntu Resolute **Minimal/CLI** (no GUI) | `6.6.98` (vendor) | 590.3 MiB | 2,880.0 MiB (~2.81 GiB) |
| `DietPi_OrangePi4Pro-ARMv8-Trixie.img.xz` | **DietPi** official ARMv8 release | **Debian 13 (Trixie)** ultra-minimal CLI | *(ARMv8 release)* | 123.9 MiB | 633.0 MiB |

### Key Differences

- **BlancoPAM Custom XFCE vs. Official Orange Pi v1.1.0 XFCE**: Both provide Ubuntu Resolute + XFCE on a 6.6 vendor kernel, but the BlancoPAM build (`build.yml`) includes custom kernel patches for modern GCC compatibility and outputs standalone kernel/U-Boot/BSP `.deb` packages.
- **BlancoPAM Custom DietPi vs. Upstream DietPi**: Upstream DietPi is a clean 633 MiB Trixie rootfs; the BlancoPAM custom build injects `/opt/opi4pro-driverpacks/` (Wi-Fi, Kali Wi-Fi AP, NPU driver packs, and `orangepi4pro.csc`) directly into the rootfs.
- **BlancoPAM Custom Armbian vs. Armbian Community Trunk**: Adds `jonas5/Allwinner-A733-kernel` and `jonas5/orangepi-4pro-armbian` DTBs, AIC8800D80 Wi-Fi/BT firmware & systemd service, PowerVR firmware, U-Boot bootscripts, and BlancoPAM driver packs on top of the trunk CLI image.
- **FlameWM `arm64` `.deb` (`build-flamewm-arm64.yml`)**: Not tied to any single OS image — can be installed onto **any** running Debian 12/13, Ubuntu 22.04/24.04/26.04, DietPi, or Armbian system on the board.

---

## Customizations & Modifications by Image

### 1. Custom Ubuntu Resolute XFCE (`build.yml`)
Built from Xunlong/Armbian sources in [`.github/workflows/build.yml`](.github/workflows/build.yml) with the following custom modifications:
- **Kernel Compiler Compatibility Patches**:
  - `0004-include-linux-log2-fix-noreturn-const-attr-conflict.patch` — Resolves `noreturn`/`const` attribute conflicts in `include/linux/log2.h` when compiling the 6.6 vendor kernel with newer toolchains.
  - `0005-Makefile-remove-Werror-for-GCC11-compat.patch` — Removes `-Werror` from kernel `Makefile` flags to prevent benign warnings from failing the build on GCC 11+.
- **Standalone `.deb` Outputs**: Alongside the bootable `.img.xz`, builds `linux-image-next-sun60iw2`, `linux-dtb-next-sun60iw2`, `linux-headers-next-sun60iw2`, `linux-u-boot-next-orangepi4pro`, `orangepi-bsp-cli-orangepi4pro`, `orangepi-config`, `orangepi-firmware`, `orangepi-resolute-desktop-xfce`, `orangepi-plymouth-theme`, and `orangepi-zsh`.

### 2. Custom DietPi Trixie (`build-dietpi-armbian.yml`)
Built in the `build-dietpi` job of [`.github/workflows/build-dietpi-armbian.yml`](.github/workflows/build-dietpi-armbian.yml) from `DietPi_OrangePi4Pro-ARMv8-Trixie.img.xz`:
- Expands the raw `.img` by `+2048M` (`truncate` + `parted resizepart` + `resize2fs`) when `install_flamewm` is enabled so the `ext4` rootfs has room for desktop packages.
- Loop-mounts the `ext4` root partition (and `vfat` `/boot` if separate).
- Stages the Orange Pi 4 Pro hardware driver packs and board definition into `/opt/opi4pro-driverpacks/`:
  - `opi4pro-wifi-driverpack.tar.gz`
  - `opi4pro-npu-driverpack.tar.gz`
  - `opi4pro-kali-wifi-ap-driverpack.tar.gz`
  - `orangepi4pro.csc`
- **FlameWM + SDDM Baking** (when `install_flamewm: true`, default):
  - Downloads `*_arm64.deb` from `flamewm_release` (default `flamewm-arm64-latest`).
  - Uses `qemu-aarch64-static` chroot to install `/tmp/flamewm.deb`, `sddm`, and `xwayland` via `apt-get install -y --no-install-recommends`.
  - Writes `/etc/sddm.conf.d/flamewm.conf` (`Session=flamewm-wayland.desktop`), enables `sddm.service`, and sets `graphical.target` as default so the board boots directly into the FlameWM GUI instead of a headless TTY.
- Recompresses with `xz -T0 -6` and generates `DietPi_OrangePi4Pro-ARMv8-Trixie-custom.img.xz.sha256`.

### 3. Custom Armbian Community + jonas5 Overlays (`build-dietpi-armbian.yml`)
Built in the `build-armbian` job of [`.github/workflows/build-dietpi-armbian.yml`](.github/workflows/build-dietpi-armbian.yml) from `Armbian_community_26.11.0-trunk.130_Orangepi4pro_resolute_vendor_6.6.98.img.xz`:
- **From `jonas5/Allwinner-A733-kernel` (`boards/orangepi-4-pro`)**:
  - Backs up the existing `/boot/dtb/allwinner/sun60i-a733-orangepi-4-pro.dtb` to `.dtb.orig` and installs the updated `sun60i-a733-orangepi-4-pro.dtb`.
  - Copies `aic8800D80` / `aic8800d80` Wi-Fi/BT firmware into `/lib/firmware/aic8800D80/` and `/lib/firmware/aic8800d80/`.
  - Copies `powervr` GPU firmware into `/lib/firmware/powervr/`.
  - Installs `aic8800-start.sh` to `/usr/local/bin/aic8800-start.sh` (`0755`) and `aic8800.service` to `/etc/systemd/system/aic8800.service` (`0644`).
  - Installs `a733Env.txt` as `/boot/a733Env.txt.jonas5` and archives all `dtb/`, `scripts/`, and `patches/` under `/opt/jonas5-overlays/Allwinner-A733-kernel/`.
- **From `jonas5/orangepi-4pro-armbian`**:
  - Installs `aic8800d80` firmware into `/lib/firmware/aic8800d80/`.
  - Installs `brcm_patchram_plus` to `/usr/local/bin/brcm_patchram_plus` (`0755`) for UART HCI Bluetooth bring-up.
  - Copies `boot-sun60iw2.cmd` to `/boot/boot-sun60iw2.cmd.jonas5` and compiles `/boot/boot-sun60iw2.scr.jonas5` via `mkimage -C none -A arm -T script`.
  - Archives `config/`, `patch/`, and `scripts/` under `/opt/jonas5-overlays/orangepi-4pro-armbian/`.
- **From BlancoPAM**:
  - Stages `opi4pro-wifi-driverpack.tar.gz`, `opi4pro-npu-driverpack.tar.gz`, and `opi4pro-kali-wifi-ap-driverpack.tar.gz` into `/opt/opi4pro-driverpacks/`.
- **FlameWM + SDDM Baking** (when `install_flamewm: true`, default):
  - Expands the raw `.img` by `+2048M` (`truncate` + `parted resizepart` + `resize2fs`).
  - Downloads `*_arm64.deb` from `flamewm_release` (`flamewm-arm64-latest`) and installs `/tmp/flamewm.deb`, `sddm`, and `xwayland` inside a `qemu-aarch64-static` chroot.
  - Configures `/etc/sddm.conf.d/flamewm.conf` (`Session=flamewm-wayland.desktop`), enables `sddm.service`, and sets `graphical.target` as default.

---

## FlameWM (`arm64`) Modifications & Technical Details

When porting and building [ArkFlame/FlameWM](https://github.com/ArkFlame/FlameWM) (`v0.2.37` / `main`) on `aarch64` Linux (inside `orangepi4pro-dietpi` and in [`.github/workflows/build-flamewm-arm64.yml`](.github/workflows/build-flamewm-arm64.yml)), the following issues were diagnosed and resolved:

### 1. `aarch64` `c_char` FFI Portability Fix (`window_material.rs`)
- **File modified**: `crates/flamewm-render-x11/src/app/window_material.rs`
- **Exact change**:
  - Imported `c_char` in `use std::os::raw::{c_char, c_int, c_long, c_uchar, c_ulong};`.
  - Changed the `extern "C"` declaration from:
    ```rust
    fn XInternAtom(display: *mut Display, name: *const i8, only_if_exists: c_int) -> Atom;
    ```
    to:
    ```rust
    fn XInternAtom(display: *mut Display, name: *const c_char, only_if_exists: c_int) -> Atom;
    ```
- **Why it was needed**: On `x86_64` Linux, C `char` (`std::os::raw::c_char`) is signed (`i8`), so `CString::as_ptr()` (`*const c_char`) silently matches `*const i8`. On `aarch64` (`arm64`) Linux, C `char` is unsigned (`u8`), which caused `rustc` to fail at lines 55 and 122 (`XInternAtom(display, name.as_ptr(), ...)`) with `error[E0308]: mismatched types: expected *const i8, found *const u8`. Using `c_char` makes the FFI signature portable across both architectures.

### 2. Complete X11/Wayland/EGL/PAM Build Dependencies
- **Why**: FlameWM's `scripts/install-deps-ubuntu.sh` omitted several `-dev` packages required by `scripts/doctor` and `cargo build --features flamewm-wm-wayland/drm` (notably `libxrender-dev` — causing `MISSING pkg-config module: xrender` — along with `libxi-dev`, `libxft-dev`, `libxext-dev`, `libxcursor-dev`, `libxcomposite-dev`, `libfontconfig-dev`, `libpam0g-dev`, `libegl-dev`, and `libgles-dev`).
- **Resolution**: Installing the full `APT_DEPS` list from `install.sh` (or `packaging/debian/builder.Dockerfile`) satisfies all `pkg-config` and `flamewm-doctor` checks.

### 3. `nosuid` / Rootless Container & `qemu-aarch64` OOM Mitigations
- **`nosuid` container constraint**: FlameWM's `install.sh` skips release `.deb` downloads on non-`x86_64` hosts and refuses to build from source as `root`. Inside `kiri` containers where the rootfs is mounted `nosuid`, `sudo` cannot elevate privileges (`effective uid is not 0, is /usr/bin/sudo on a file system with the 'nosuid' option set`). Building as a non-root user (`bbam`) and staging `packaging/install-manifest.txt` as `root` into `/usr/local` (rewriting `/usr/` paths in `.desktop` and `.service` files to `/usr/local/`) and `/etc/pam.d/flamewm-lock` resolves this cleanly.
- **`qemu-aarch64` OOM mitigation**: Compiling the full workspace under `qemu-aarch64` emulation with default parallel jobs exhausted 6.7 GiB RAM (`SIGKILL` on `smithay`). Setting `CARGO_BUILD_JOBS=1` keeps memory bounded so all crates (`flamewm-wayland` with `drm_compiled=true`, `flamewm-render-x11`, `flamewm-apps`, etc.) compile cleanly.

### 4. CI Packaging (`glibc 2.35` Baseline) & Standalone Installer
- Rather than compiling on-device or under `qemu-aarch64`, [`.github/workflows/build-flamewm-arm64.yml`](.github/workflows/build-flamewm-arm64.yml) runs on GitHub Actions' native `ubuntu-24.04-arm` runner, applies the `window_material.rs` `c_char` patch, and runs FlameWM's `./scripts/build-deb` inside `ubuntu:22.04` (`glibc 2.35` baseline per `packaging/target-baseline.toml`).
- The resulting `flamewm_<version>_arm64.deb` is compatible with **Debian 12 (Bookworm)**, **Debian 13 (Trixie)**, **DietPi**, **Armbian**, and **Ubuntu 22.04 / 24.04 / 26.04**, and can be installed on any running board without baking it into the OS image.

---

## Usage Instructions

### On an Orange Pi 4 Pro (microSD / eMMC / NVMe)

1. **Verify the `.img.xz` checksum** before flashing:
   ```bash
   sha256sum -c <image>.img.xz.sha256
   ```
2. **Flash to microSD, eMMC, or NVMe** using [Raspberry Pi Imager](https://www.raspberrypi.com/software/), [balenaEtcher](https://etcher.balena.io/), or `dd` (replace `/dev/sdX` with your target block device):
   ```bash
   xzcat <image>.img.xz | sudo dd of=/dev/sdX bs=4M status=progress conv=fsync
   ```
   For `.7z` archives (official Orange Pi releases), extract with `7z x <archive>.7z`, verify against the included `.img.sha` file, and flash the extracted `.img`.

### Installing FlameWM on Any Running Debian/Ubuntu Board

Once booted into **any** Debian/Ubuntu-based Orange Pi 4 Pro OS (DietPi, Armbian, Official Xunlong, or BlancoPAM Custom):

```bash
curl -fsSL https://raw.githubusercontent.com/BlancoBAM/BlancoPAM/main/scripts/install-flamewm.sh | bash
```

Or using `just` from a local clone of this repository:

```bash
just install-flamewm      # Downloads via aria2c/axel/curl, verifies SHA256SUMS, installs .deb
just doctor-flamewm       # Runs flamewm-doctor
just uninstall-flamewm    # Removes flamewm via apt-get
```

### In a VM, Chroot, or `kiri` Container (`qemu-aarch64`)

You can inspect, customize, or test userspace packages from any `.img.xz` on an `x86_64` Linux host using `qemu-user-static`:

1. **Mount the image rootfs**:
   ```bash
   xz -d <image>.img.xz
   LOOP=$(sudo losetup -fP --show <image>.img)
   sudo mkdir -p /mnt/opi4pro
   sudo mount "${LOOP}p2" /mnt/opi4pro   # adjust partition number if needed (check lsblk "$LOOP")
   sudo mount "${LOOP}p1" /mnt/opi4pro/boot
   ```
2. **Enter chroot (or import rootfs tarball into `kiri` / `docker`)**:
   ```bash
   sudo cp /usr/bin/qemu-aarch64-static /mnt/opi4pro/usr/bin/
   sudo chroot /mnt/opi4pro /bin/bash
   ```
3. **Run FlameWM nested** (inside a container/VM with an X11 or Wayland display):
   ```bash
   flamewm-wayland --backend=nested
   ```

### On a Cloud OS / ARM64 Runner

- Trigger **Build FlameWM (ARM64 .deb & Tarball)** (`.github/workflows/build-flamewm-arm64.yml`) in GitHub Actions (`ubuntu-24.04-arm`), or run `./scripts/build-deb` on any `arm64` cloud VM (GCP `t2a`, AWS Graviton, Oracle Ampere) with Docker installed.
- Install the generated `.deb` on any `arm64` Debian/Ubuntu cloud instance with `sudo apt install ./flamewm_*_arm64.deb`.

---

## Repository Sources & Reference Files

- [`.github/workflows/build.yml`](.github/workflows/build.yml) — Custom Ubuntu Resolute XFCE image & kernel/BSP `.deb` build workflow.
- [`.github/workflows/build-dietpi-armbian.yml`](.github/workflows/build-dietpi-armbian.yml) — Custom DietPi Trixie & Armbian (`jonas5` overlay) image workflow.
- [`.github/workflows/build-flamewm-arm64.yml`](.github/workflows/build-flamewm-arm64.yml) — Native `arm64` FlameWM `.deb` & tarball CI workflow.
- [`scripts/install-flamewm.sh`](scripts/install-flamewm.sh) & [`justfile`](justfile) — Standalone FlameWM installer (`aria2c`/`axel`/`curl` + `SHA256SUMS` verification + `apt-get`).
- [`0004-include-linux-log2-fix-noreturn-const-attr-conflict.patch`](0004-include-linux-log2-fix-noreturn-const-attr-conflict.patch) & [`0005-Makefile-remove-Werror-for-GCC11-compat.patch`](0005-Makefile-remove-Werror-for-GCC11-compat.patch) — Kernel 6.6 build compatibility patches.
- [`orangepi4pro.csc`](orangepi4pro.csc) — Armbian community board configuration (`BOARDFAMILY="sun60iw2"`, `KERNEL_TARGET="vendor"`, SPI-NOR MTD U-Boot flashing helpers).
- [`Opi-patch-README.md`](Opi-patch-README.md) & [`user-configurations.md`](user-configurations.md) — Upstream `jonas5` overlay notes and Armbian `userpatches/` reference.
- [`OrangePi_4_Pro_A733_User Manual_v1.4.pdf`](OrangePi_4_Pro_A733_User%20Manual_v1.4.pdf) — Official Orange Pi 4 Pro (Allwinner A733) User Manual v1.4.
- `opi4pro-wifi-driverpack.tar.gz`, `opi4pro-kali-wifi-ap-driverpack.tar.gz`, `opi4pro-npu-driverpack.tar.gz` — Driver packs staged by `build-dietpi-armbian.yml`.

---

## Credits & References

- **[ArkFlame / FlameWM](https://github.com/ArkFlame/FlameWM)** — FlameWM compositor, desktop shell, multi-call apps, and Debian packaging infrastructure.
- **[DietPi](https://dietpi.com/)** — Ultra-minimal Debian-based ARMv8 distribution and `dietpi-software` ecosystem.
- **[Debian](https://www.debian.org/)** — Debian 12 (Bookworm) and Debian 13 (Trixie) base packages and `apt`/`dpkg` tooling.
- **[Ubuntu](https://ubuntu.com/)** — Ubuntu 22.04 LTS (`glibc 2.35` baseline), 24.04 LTS, and Resolute userspace.
- **[Armbian](https://www.armbian.com/)** & **[Armbian Community](https://github.com/armbian/build)** — Build framework, board configuration infrastructure, and community trunk builds.
- **[jonas5](https://github.com/jonas5)** — Orange Pi 4 Pro Armbian overlay, `Allwinner-A733-kernel` DTBs/firmware/bootscripts, and mainline kernel work (`orangepi-4pro-armbian` / `orangepi-4pro-kernel`).
- **[Orange Pi (Xunlong)](http://www.orangepi.org/)** — Official Orange Pi 4 Pro (`sun60iw2` / Allwinner A733) hardware, BSP packages, vendor `6.6.98` kernel, and v1.1.0 reference images.
