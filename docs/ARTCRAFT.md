# ArtCraft and Creative Apps

## ArtCraft Launcher (preferred if you want their suite)

ArtCraft publishes a launcher and individual apps (PhotoCraft, VectorCraft, etc.) with Linux builds via Flatpak / AppImage / deb / rpm.

### Quick install of the launcher (after Flatpak is set up)

```sh
flatpak remote-add --user --if-not-exists artcraft-oci https://getartcraft.com/artcraft-oci.flatpakrepo
flatpak install --user artcraft-oci ai.storyteller.artcraft-launcher
```

Then launch it and install the Craft apps you want from inside the launcher.

Official notes: https://getartcraft.com/linux

### Caveats
- Some ArtCraft apps are early / alpha.
- The main ArtCraft Studio AI app may still prefer web or building from source on Linux.
- Requires the Flatpak remote to be added (our install script already enables Flathub; this is an extra remote).

## Reliable FOSS creative apps (always available)

These are stable on Linux and install cleanly via Flatpak:

```sh
flatpak install -y --user flathub org.kde.krita
flatpak install -y --user flathub org.gimp.GIMP
flatpak install -y --user flathub org.inkscape.Inkscape
flatpak install -y --user flathub org.blender.Blender
```

- **Krita** — painting / concept art
- **GIMP** — photo / raster
- **Inkscape** — vector
- **Blender** — 3D

## Integration

Add the ArtCraft launcher (or the FOSS set) to `scripts/install.sh` or run the commands above after the main install. They stay optional so the base path stays light.
