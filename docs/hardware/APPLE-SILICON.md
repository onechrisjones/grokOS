# Apple Silicon & MacBook Neo

**Status as of November 2026: Not ready for tonight.**

MacBook Neo uses the Apple A18 Pro (ARM). M1/M2/M3/M4/M5/M6 machines use Apple Silicon SoCs.

FreeBSD has made progress on bare-metal Apple Silicon (root shells, SMP, NVMe, Ethernet on some models), but:

- No usable framebuffer / desktop yet on most hardware
- USB still incomplete on many chips
- Wi-Fi, trackpad, GPU acceleration, power management are all unfinished
- No installer that a normal person can use

You cannot reliably install a FreeBSD desktop on a MacBook Neo or M-series Mac tonight.

## What exists

- FreeBSD aarch64 kernel + some Apple platform work
- Experimental boot chains (EFI → U-Boot → FreeBSD loader)
- Occasional root-shell milestones reported on specific M-series machines

## What we are not doing

We are not pretending a MacBook Neo can run grokOS as a daily driver right now. That would be a lie.

If you have one, keep macOS on it. Track progress separately. The x86/Intel track is where you can actually install something tonight.
