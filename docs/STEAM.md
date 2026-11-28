# Steam on grokOS

Steam does not have a native FreeBSD client. The practical path on FreeBSD (and therefore GhostBSD-based grokOS) is the Linuxulator + **linuxulator-steam-utils** (LSU).

**Source:** https://github.com/shkhln/linuxulator-steam-utils  
**FreeBSD port:** `games/linux-steam-utils` (actively updated; packages available for FreeBSD 15 as of late 2026)  
**Note:** Upstream targets stock FreeBSD 14+, not GhostBSD. Expect friction on GhostBSD; test and document.

## Quick start (recommended)

On a running GhostBSD or FreeBSD 15 amd64 system, as root:

```sh
# From a clone of this repo, or download the script
sh scripts/install-steam.sh
```

Then:

```sh
su - steamuser
steam-install   # or /opt/steam-utils/bin/lsu-bootstrap if using git path
steam
```

The script prefers `pkg install linux-steam-utils` when the package is available, falling back to a git build.

## Limitations (upstream)

1. Sandbox disabled for the web browser component.
2. No controller input, no streaming, no VR.
3. Valve Anti-Cheat untested.
4. Steam's own container runtime (pressure-vessel) doesn't work.
5. NVIDIA GPU highly recommended for best results.

## Manual setup (if the script fails)

### 1. Enable Linuxulator and required sysctls / modules

```sh
# As root
sysrc linux_enable="YES"
sysrc kld_list+="nullfs linux linux64"
service linux start   # or reboot

# Persistent sysctls
sysctl security.bsd.unprivileged_chroot=1
sysctl vfs.usermount=1
sysctl compat.linux.use_real_ifnames=1

echo 'security.bsd.unprivileged_chroot=1' >> /etc/sysctl.conf
echo 'vfs.usermount=1' >> /etc/sysctl.conf
echo 'compat.linux.use_real_ifnames=1' >> /etc/sysctl.conf
```

Verify `/compat/linux` exists after enabling linux.

### 2. Install LSU

Prefer the package:

```sh
pkg install linux-steam-utils
```

Or from upstream git:

```sh
pkg install git ca_root_nss ruby
cd /tmp
git clone https://github.com/shkhln/linuxulator-steam-utils.git
cd linuxulator-steam-utils
make dependencies
make
make install   # installs to /opt/steam-utils
```

### 3. Create dedicated Steam user (recommended)

```sh
pw useradd steamuser -m -s /bin/sh -G video
```

### 4. Bootstrap and launch

```sh
su - steamuser
lsu-bootstrap   # or steam-install
steam
```

### 5. Native FreeBSD Wine / Proton hybrid (recommended for Windows games)

```sh
# As root
pkg install wine-proton libc6-shim python3
# FreeBSD 14:
/usr/local/wine-proton/bin/pkg32.sh install wine-proton mesa-dri
# FreeBSD 15+: see upstream notes on i386 build or PROTON_USE_WOW64=1 + patch
```

In Steam:
- Install a matching Proton version.
- For a game: right-click → Properties → Compatibility → select **"FreeBSD Wine (emulators/wine-proton)"**.

This hybrid is preferred over pure Linux Proton under Linuxulator for better WoW64 and 3D on Intel/AMD.

## grokOS goals

- Pre-seed the sysctls, modules, and packages in a future image.
- The `scripts/install-steam.sh` is the current one-shot wrapper.
- Track working games in `docs/hardware/` and a compatibility list.
- Document GhostBSD-specific gotchas as they appear.

This is not "Steam just works out of the box." It is the current best path that people actually use. Test it on GhostBSD 26.3 (FreeBSD 15.1), then we tighten it.

Next: run the script on a real GhostBSD install (Intel Mac or generic x86) and record results in `docs/hardware/TESTING.md`.
