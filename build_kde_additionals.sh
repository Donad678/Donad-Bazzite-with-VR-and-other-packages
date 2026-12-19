#!/bin/bash

set -ouex pipefail

dnf5 install -y gwenview kvantum

cat /tmp/atp-rpms/sources.txt || true
dnf5 install -y /tmp/atp-rpms/*.rpm
rm -rf /tmp/atp-rpms
