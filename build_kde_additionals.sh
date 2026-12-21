#!/bin/bash

set -ouex pipefail

dnf5 install -y gwenview kvantum

cat /tmp/atp-rpms/sources.txt || true
dnf5 install -y /tmp/atp-rpms/*.rpm
rm -rf /tmp/atp-rpms

# Bazzite logo as start menu icon for accounts created by plasma-setup (keeps the chosen light/dark theme)
install -Dm755 /tmp/misc/kickoff-icon/donad-kickoff-icon /usr/libexec/donad-kickoff-icon
install -Dm644 /tmp/misc/kickoff-icon/donad-kickoff-icon.desktop /etc/xdg/autostart/donad-kickoff-icon.desktop
