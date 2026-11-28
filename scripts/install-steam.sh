#!/bin/sh
# grokOS Steam installer helper
# Run as root on a GhostBSD or FreeBSD 14+ amd64 system.
# This wraps the linuxulator-steam-utils setup.
# Upstream prefers pure FreeBSD; GhostBSD may need extra work. Test and report.

set -e

echo "=== grokOS Steam setup ==="

# 1. Enable Linuxulator
echo "Enabling Linuxulator..."
sysrc linux_enable="YES"
sysrc kld_list+="nullfs linux linux64"
service linux start || true

# 2. Persistent sysctls
echo "Setting sysctls..."
sysctl security.bsd.unprivileged_chroot=1 || true
sysctl vfs.usermount=1 || true
sysctl compat.linux.use_real_ifnames=1 || true

grep -q 'security.bsd.unprivileged_chroot=1' /etc/sysctl.conf || echo 'security.bsd.unprivileged_chroot=1' >> /etc/sysctl.conf
grep -q 'vfs.usermount=1' /etc/sysctl.conf || echo 'vfs.usermount=1' >> /etc/sysctl.conf
grep -q 'compat.linux.use_real_ifnames=1' /etc/sysctl.conf || echo 'compat.linux.use_real_ifnames=1' >> /etc/sysctl.conf

# 3. Prefer the FreeBSD port/package if available
echo "Trying package install of linux-steam-utils..."
if pkg install -y linux-steam-utils; then
  echo "Installed via pkg."
  STEAM_BIN="/usr/local/bin/steam"
  BOOTSTRAP="/usr/local/bin/steam-install"  # or lsu-bootstrap depending on version
else
  echo "Package not available or failed. Falling back to upstream git..."
  pkg install -y git ca_root_nss ruby
  cd /tmp
  rm -rf linuxulator-steam-utils
  git clone https://github.com/shkhln/linuxulator-steam-utils.git
  cd linuxulator-steam-utils
  make dependencies
  make
  make install
  STEAM_BIN="/opt/steam-utils/bin/steam"
  BOOTSTRAP="/opt/steam-utils/bin/lsu-bootstrap"
fi

# 4. Dedicated user (recommended)
if ! id steamuser >/dev/null 2>&1; then
  echo "Creating steamuser..."
  pw useradd steamuser -m -s /bin/sh -G video
fi

echo ""
echo "=== Setup complete ==="
echo "Switch to the steam user and bootstrap:"
echo "  su - steamuser"
echo "  ${BOOTSTRAP:-/opt/steam-utils/bin/lsu-bootstrap}"
echo "  ${STEAM_BIN:-/opt/steam-utils/bin/steam}"
echo ""
echo "For Windows games, also install wine-proton and use the hybrid path."
echo "See docs/STEAM.md for details and limitations."
echo "Report results in docs/hardware/TESTING.md."
