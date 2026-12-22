#!/bin/sh
# Regenerate the gallery configuration and tracked PNGs. Run from any directory.
set -eu
cd "$(dirname "$0")"

# rEFInd resolves paths from its own directory and ignores nested includes.
sed 's|themes/segue/|themes/refind-segue/segue/|g' segue/theme.conf > theme.conf

mkdir -p segue/icons
for source in artwork/*.svg artwork/icons/*.svg
do
    relative=${source#artwork/}
    rsvg-convert --output "segue/${relative%.svg}.png" "$source"
done

# rEFInd chooses names from loader paths, volume names and OS hints.
# Use real copies so the theme works on a FAT EFI system partition.
cd segue/icons
for alias in win8 win10 win11 windows microsoft
do
    cp os_win.png "os_$alias.png"
done
cp os_win.png boot_win.png
cp os_arch.png os_archlinux.png
cp os_linux.png boot_linux.png
cp os_linuxmint.png os_mint.png
cp os_popos.png os_pop.png
cp os_opensuse.png os_suse.png
cp os_endeavouros.png os_endeavour.png
cp os_voidlinux.png os_void.png
cp os_nixos.png os_nix.png
cp os_unknown.png os_uefi.png
cp os_unknown.png os_legacy.png
