#!/usr/bin/env bash
# Standalone installer for FlameWM (arm64 .deb) on any Debian/Ubuntu-based
# Orange Pi 4 Pro image (DietPi, Armbian, Ubuntu, Debian).
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/BlancoBAM/BlancoPAM/main/scripts/install-flamewm.sh | bash
#   ./scripts/install-flamewm.sh [--tag TAG] [--repo OWNER/REPO] [--uninstall] [-y]

set -euo pipefail

REPO="${FLAMEWM_REPO:-BlancoBAM/BlancoPAM}"
TAG="${FLAMEWM_TAG:-flamewm-arm64-latest}"
UNINSTALL=0
ASSUME_YES=0

say() { printf '[flamewm-install] %s\n' "$*"; }
die() { printf '[flamewm-install] ERROR: %s\n' "$*" >&2; exit 1; }

usage() {
    cat <<'EOF'
Usage: install-flamewm.sh [OPTIONS]

Downloads and installs the prebuilt arm64 FlameWM .deb package from GitHub Releases
on any running Debian/Ubuntu-based Orange Pi 4 Pro system.

Options:
  --tag TAG         GitHub release tag (default: flamewm-arm64-latest)
  --repo OWNER/REPO GitHub repository (default: BlancoBAM/BlancoPAM)
  --uninstall       Remove flamewm via apt-get
  -y, --yes         Non-interactive apt-get install
  -h, --help        Show this help
EOF
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --tag) TAG="$2"; shift 2 ;;
        --repo) REPO="$2"; shift 2 ;;
        --uninstall) UNINSTALL=1; shift ;;
        -y|--yes) ASSUME_YES=1; shift ;;
        -h|--help) usage; exit 0 ;;
        *) die "Unknown argument: $1" ;;
    esac
done

run_root() {
    if [[ "$(id -u)" -eq 0 ]]; then
        "$@"
    elif command -v sudo >/dev/null 2>&1; then
        sudo "$@"
    else
        die "root privileges or sudo required to run: $*"
    fi
}

if [[ "$UNINSTALL" -eq 1 ]]; then
    say "Removing flamewm..."
    run_root apt-get remove -y flamewm
    exit 0
fi

arch="$(dpkg --print-architecture 2>/dev/null || uname -m)"
if [[ "$arch" != "arm64" && "$arch" != "aarch64" ]]; then
    die "This installer is for arm64/aarch64 systems (detected: $arch)."
fi

command -v curl >/dev/null 2>&1 || die "curl is required (sudo apt-get install -y curl)"

api_url="https://api.github.com/repos/${REPO}/releases/tags/${TAG}"
say "Fetching release metadata from ${REPO} (${TAG})..."
release_json="$(curl -fsSL "$api_url")" || die "Failed to fetch release metadata from $api_url"

deb_url="$(printf '%s\n' "$release_json" | grep -oE 'https://[^"]+_arm64\.deb' | head -n 1 || true)"
sums_url="$(printf '%s\n' "$release_json" | grep -oE 'https://[^"]+/SHA256SUMS' | head -n 1 || true)"

[[ -n "$deb_url" ]] || die "No *_arm64.deb asset found in release ${TAG} of ${REPO}."

deb_name="$(basename "$deb_url")"
tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT

download_file() {
    local url="$1"
    local out="$2"
    if command -v aria2c >/dev/null 2>&1; then
        aria2c -x 4 -s 4 -d "$(dirname "$out")" -o "$(basename "$out")" "$url"
    elif command -v axel >/dev/null 2>&1; then
        axel -n 4 -o "$out" "$url"
    else
        curl -fL --progress-bar -o "$out" "$url"
    fi
}

say "Downloading ${deb_name}..."
download_file "$deb_url" "${tmpdir}/${deb_name}"

if [[ -n "$sums_url" ]]; then
    say "Downloading and verifying SHA256SUMS..."
    curl -fsSL -o "${tmpdir}/SHA256SUMS" "$sums_url"
    (
        cd "$tmpdir"
        grep -F "  ${deb_name}" SHA256SUMS | sha256sum -c -
    ) || die "Checksum verification failed for ${deb_name}"
else
    say "Warning: SHA256SUMS not found in release; skipping checksum verification."
fi

say "Installing ${deb_name} and runtime dependencies via apt..."
apt_flags=()
if [[ "$ASSUME_YES" -eq 1 ]] || [[ ! -t 0 ]]; then
    apt_flags+=(-y)
fi

run_root apt-get update
run_root apt-get install "${apt_flags[@]}" "${tmpdir}/${deb_name}"

say "FlameWM installed! Run 'flamewm-doctor' to verify, or select FlameWM in your display manager."
