# Branches We Can Cook With

Our repo only has `main`. The useful branches live in other projects.

## Apple Silicon kernel branches

| Project | What it is | Why it matters |
|---------|------------|----------------|
| **Asahi Linux** | Original Apple Silicon work | Solid M1/M2 foundation. Fedora Asahi Remix is built on it. |
| **Aurora Silicon** | Fork that moved faster on newer chips | Has Neo, stronger M3+, Touch ID progress, single kernel story. Omarchy Mac uses it. |
| **Omarchy Mac** | Desktop + installer on Aurora | Native Mac installer for M1–M3/Neo. Hyprland path. |

## Creative cooking

1. **Prefer Aurora for Neo / M3+**  
   Document Aurora as the recommended kernel when the machine is newer than M2. Keep Fedora Asahi for pure M1/M2 daily-driver stability.

2. **Omarchy Mac as the Hyprland Apple Silicon path**  
   Already in our LCD. Treat it as the primary experimental path for Neo.

3. **Shared branding across both**  
   Our overlays (os-release, MOTD, theme) work on either base. One look, two kernels.

4. **Track both**  
   Asahi for proven M1/M2. Aurora for everything newer. Do not pick a winner yet.

## What we do not do

- Fork either kernel ourselves
- Maintain a third Apple Silicon kernel branch
- Pretend we can merge kernel code

## Status

The creative merge is at the **experience** layer (branding, overlays, first-boot, optional store layers), not the kernel.  
Kernel choice is "use the best available for that machine."
