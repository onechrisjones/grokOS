# Steam on grokOS

Steam does not have a native FreeBSD client. The practical path on FreeBSD (and therefore GhostBSD-based grokOS) is the Linuxulator + **linuxulator-steam-utils** (LSU).

## Status (Nov 2026)

- LSU targets FreeBSD 14+ and is actively used.
- Steam client can launch and browse the store.
- Linux native games work reasonably well.
- Windows games via Proton: hybrid mode using native FreeBSD `wine-proton` is preferred over pure Linux Proton under the Linuxulator.
- Limitations (from upstream): no sandbox for the browser component, no controller input / streaming / VR, VAC untested, pressure-vessel doesn't work. NVIDIA recommended for best results.
- GhostBSD is FreeBSD under the hood, but the LSU author explicitly says the tool targets FreeBSD (not derivatives). Expect extra friction; test and document.

Primary source: https://github.com/shkhln/linuxulator-steam-utils

## High-level setup (to be refined and tested on GhostBSD)

1. Enable Linuxulator and required sysctls:
   - `security.bsd.unprivileged_chroot=1`
   - `vfs.usermount=1`
   - `compat.linux.use_real_ifnames=1`
   - Load `nullfs`, `linux`, `linux64`
2. Install dependencies and LSU (prefer building from the upstream repo if the port is stale).
3. Create a dedicated non-wheel user for Steam.
4. Run the bootstrap and launch Steam.
5. For Windows games: install `wine-proton` + 32-bit bits and register it as a Proton compatibility tool inside Steam.

## grokOS goals

- Document a working recipe on GhostBSD base.
- Pre-seed the required packages / sysctls in a future image.
- Track what games actually run and publish a compatibility list.
- Prefer NVIDIA on Intel Macs / x86 where possible; document Intel/AMD experience.

This is not "Steam just works out of the box." It is "we can make it work and then make it less painful."

Next: actually test the current LSU recipe on a GhostBSD install and record results in `docs/hardware/`.
