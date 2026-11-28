# Immediate Next Actions

To move from docs to something that actually runs:

## Today / this week

1. Boot GhostBSD 26.3.R15.1p6 on target hardware (Intel MacBook or generic x86).
2. Run `scripts/install-steam.sh` as root.
3. Log in as steamuser, bootstrap, launch Steam, try one Linux game and one Windows game via the Wine hybrid.
4. Fill `docs/hardware/TESTING.md` with results (boot, graphics, input, Wi-Fi, Steam status).
5. Note any GhostBSD-specific friction (pkg repo quirks, missing modules, desktop integration).

## After first successful boot + Steam

- Decide desktop (MATE default is fine to start).
- Trim/expand the package list in `docs/PACKAGES.md`.
- Clone `ghostbsd-build` and attempt a first rebranded/custom package set ISO on a working machine.
- Start a compatibility list for Steam games that work.

## Longer

- Software Station polish or simple curated frontend.
- Intel Mac-specific quirks (backlight, trackpad, Wi-Fi chipsets) collected from testing.
- Track FreeBSD Apple Silicon progress separately; do not block x86 work.

The installer script and docs are ready. Hardware testing is the bottleneck. Run it.
