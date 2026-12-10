# BlancoPAM / Orange Pi 4 Pro helper recipes

# Install prebuilt FlameWM arm64 .deb from GitHub Releases onto a running Debian/Ubuntu host
install-flamewm tag="flamewm-arm64-latest":
    bash scripts/install-flamewm.sh --tag "{{tag}}" -y

# Uninstall FlameWM
uninstall-flamewm:
    bash scripts/install-flamewm.sh --uninstall

# Verify FlameWM environment on the board
doctor-flamewm:
    flamewm-doctor
