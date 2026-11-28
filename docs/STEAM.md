# Steam on grokOS

Steam does not have a native FreeBSD client. The practical path on FreeBSD (and therefore GhostBSD-based grokOS) is the Linuxulator + **linuxulator-steam-utils** (LSU).

**Source:** https://github.com/shkhln/linuxulator-steam-utils  
**Note:** Upstream targets stock FreeBSD 14+, not GhostBSD. Expect friction on GhostBSD; test and document.

## Limitations (upstream)

1. Sandbox disabled for the web browser component.
2. No controller input, no streaming, no VR.
3. Valve Anti-Cheat untested.
4. Steam's own container runtime (pressure-vessel) doesn't work.
5. NVIDIA GPU highly recommended for best results.

## Concrete setup (tested path from upstream, Nov 2026)

### 1. Enable Linuxulator and required sysctls / modules

```sh
# As root
sysrc linux_enable="YES"
sysrc kld_list+="nullfs linux linux64"
service linux start   # or reboot

# Persistent sysctls (add to /etc/sysctl.conf)
sysctl security.bsd.unprivileged_chroot=1
sysctl vfs.usermount=1
sysctl compat.linux.use_real_ifnames=1

echo 'security.bsd.unprivileged_chroot=1' >> /etc/sysctl.conf
echo 'vfs.usermount=1' >> /etc/sysctl.conf
echo 'compat.linux.use_real_ifnames=1' >> /etc/sysctl.conf
```

Also ensure the usual Linuxulator mounts (linprocfs, linsysfs, etc.) are present. GhostBSD/FreeBSD often handles the base ones; verify `/compat/linux` exists after `linux_enable`.

### 2. Install LSU from upstream (preferred over possibly-stale port)

```sh
# As root
pkg install git ca_root_nss ruby  # plus any make dependencies later

cd /tmp
git clone https://github.com/shkhln/linuxulator-steam-utils.git
cd linuxulator-steam-utils
sudo make dependencies   # installs linux-rl9-* etc. from packages
make
sudo make install         # installs to /opt/steam-utils
```

### 3. Create dedicated Steam user (recommended)

```sh
pw useradd steamuser -m -s /bin/sh -G video  # adjust groups as needed (no wheel)
```

### 4. Bootstrap and launch

```sh
su - steamuser
/opt/steam-utils/bin/lsu-bootstrap
/opt/steam-utils/bin/steam
```

Log in. The client should appear.

### 5. Native FreeBSD Wine / Proton hybrid (recommended for Windows games)

```sh
# As root
pkg install wine-proton libc6-shim python3
# On FreeBSD 14:
/usr/local/wine-proton/bin/pkg32.sh install wine-proton mesa-dri
# FreeBSD 15+: see upstream note about i386 or PROTON_USE_WOW64=1 + patch
```

In Steam:
- Install a matching Proton version (major.minor must match the wine-proton port).
- For a game: right-click → Properties → Compatibility → select **"FreeBSD Wine (emulators/wine-proton)"**.

This hybrid is preferred over pure Linux Proton under Linuxulator for better WoW64 and 3D on Intel/AMD.

## grokOS goals

- Pre-seed the sysctls, modules, and packages in a future image.
- Provide a one-click or scripted installer that wraps the above.
- Track working games in `docs/hardware/` and a compatibility list.
- Document GhostBSD-specific gotchas as they appear.

This is not "Steam just works out of the box." It is the current best path that people actually use. Test it, then we tighten it.

Next: run this on a real GhostBSD install (Intel Mac or generic x86) and record results.
