# Old Beige Boxes & Generic x86 PCs

"Penguin 3 beige boxes", old Dell/HP/Lenovo towers, random 2010s machines — FreeBSD eats these for breakfast.

## Requirements

- 64-bit CPU (almost everything from ~2008 onward)
- 8 GB RAM recommended (4 GB possible but tight)
- 15+ GB free disk

## Boot tips

1. Enter BIOS/UEFI setup (usually F2, Del, or F10).
2. Disable Secure Boot if present.
3. Set USB as first boot device.
4. Boot the GhostBSD USB.

Legacy BIOS and UEFI both work. ZFS or UFS both fine; ZFS is preferred.

## Graphics

- Intel integrated: excellent
- AMD: usually good
- NVIDIA: works, but proprietary driver is optional and sometimes finicky

## After install

Same as everywhere else:

```sh
sudo pkg update && sudo pkg upgrade -y
sudo pkg install -y firefox git
```

These machines are the most reliable place to start if you want zero drama tonight.
