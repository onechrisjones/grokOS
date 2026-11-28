# 2013 Mac Pro (MacPro6,1 / "Trashcan")

**Status**: Works as a FreeBSD desktop with documented tweaks. Strong target for grokOS.

Dual Xeon E5 (up to 12-core Ivy Bridge-EP) + dual AMD FirePro (D300/D500/D700). Pure Intel, so it is in the Tier 1/2 range.

## Boot requirement

At the FreeBSD/GhostBSD boot menu, press 3 and set:

```
set hw.pci.enable_pcie_hp="0"
boot
```

This prevents a PCIe power-fault loop. Add the same line permanently to `/boot/loader.conf` after install.

## Recommended `/boot/loader.conf`

```
hw.pci.enable_pcie_hp="0"
coretemp_load="YES"
asmc_load="YES"
vmm_load="YES"
pptdevs="2/0/0"
```

- `pptdevs="2/0/0"` hides the non-display GPU (PCI 2:0:0) so the correct FirePro (usually PCI 6:0:0) drives the screen. The hidden card can be used for compute or bhyve passthrough.
- `vmm_load` helps firmware video path in some cases.
- `asmc` + `coretemp` give sensors and fan control.

## Graphics

```
pkg install drm-kmod
pkg del -f drm-61-kmod   # if present and unstable
pkg install drm-515-kmod
sysrc kld_list+=amdgpu
pkg install xorg xf86-video-amdgpu
```

Generate and edit Xorg config so the active card uses Driver "amdgpu" and the correct BusID (usually PCI:6:0:0).

## Sound

Cirrus Logic is detected. Common fix in `/etc/sysctl.conf`:

```
dev.hdaa.0.gpio_config="0=set 1=set"
hw.snd.default_unit=2
```

## Known limitations

- Stock Broadcom BCM4360 Wi-Fi: **no FreeBSD driver**. Use Ethernet or USB Wi-Fi.
- Thunderbolt hotplug disabled by the boot flag; devices must be connected before boot.
- Thermal paste / GPU heat is a common hardware failure mode on these machines. Prefer units that have been repasted or test thoroughly.
- Suspend is partial at best.

## Performance notes (2026)

An 8- or 12-core model with 32–64 GB RAM is still a fast desktop under FreeBSD. Good for compiling, VMs, desktop use, and light compute. Common used prices $200–$350.

Source of the working desktop config: FreeBSD Forums thread "Using a 2013 Mac Pro as a freeBSD Desktop" (Feb 2025, FreeBSD 14.2).
