# Kernel-Level Pieces

## Short answer
Almost none that are practical for us to own.

## Reality

| Area | Can we customize? | Notes |
|------|-------------------|-------|
| **Apple Silicon kernel** | No (not usefully) | Asahi kernel is the only path. We track and use it. |
| **x86 kernel** | Technically yes | Upstream or Fedora/Arch kernel. No reason to fork. |
| **Out-of-tree modules** | Rarely | Only if we need a specific driver fix. |
| **Kernel config** | Minor | Could ship a config snippet, but bases already work. |
| **Initramfs hooks** | Yes (small) | Branding or early messages possible, low value. |

## What we do not do
- Fork the Asahi kernel
- Maintain our own Apple Silicon drivers
- Rebuild kernels for branding

## What we might do later
- Document specific Asahi kernel versions we test
- Add a small initramfs hook for a phosphor boot message
- Track upstream kernel features that unlock more Neo/M4/M5 hardware

## Ownership boundary
Kernel and drivers stay upstream (Asahi or distro).  
Our IP is everything above that: branding, overlays, defaults, optional layers, docs, and the curated experience.

That boundary is intentional. It keeps grokOS installable tonight on real hardware.
