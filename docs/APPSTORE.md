# Software Center / "App Store"

There is no official Mac App Store on FreeBSD. We are not going to reverse-engineer Apple's signed, sandboxed, DRM-laden store.

What we *can* do (especially on Intel Mac hardware running grokOS):

## Realistic options

1. **Native FreeBSD packages** 
   GhostBSD already has graphical tools (Software Station / Update Station). Extend or rebrand that into a cleaner "App Center" that shows categories, screenshots (where available), and one-click install/remove.

2. **Curated list** 
   Maintain a short list of recommended desktop apps (browser, office, media, tools) that are known to work well on the base. Ship them pre-installed or one-click in the store.

3. **Linux apps via Linuxulator** 
   Many Linux binaries run. Flatpak support under Linuxulator is incomplete/fragile; prefer native ports first. Document any that work cleanly.

4. **Mac-like polish on Intel Macs** 
   On hardware that already runs GhostBSD well:
   - Prefer a clean, consistent desktop (MATE or a future Gershwin-style option).
   - Keyboard shortcuts and menu layout that feel familiar to Mac users.
   - One place to install/update software so people aren't hunting through `pkg` and ports.

## What we will not do

- Pretend we can run the real Mac App Store or signed Apple apps.
- Ship a fake "Mac App Store" that just wraps random binaries.
- Block on Apple Silicon for this feature. Intel Macs and generic x86 come first.

## Next steps

- Inventory what GhostBSD already ships for package management.
- Prototype a simple curated category list + one-click install script.
- Test on real Intel MacBook hardware and note any quirks in `docs/hardware/TESTING.md`.

Goal: "I can open the store, find the thing I need, and install it without the terminal." That's the bar.
