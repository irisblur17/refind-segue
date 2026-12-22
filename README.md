# Segue

A monochrome theme for [rEFInd](https://www.rodsbooks.com/refind/). A short white line marks the selected system. The toolbar stays hidden by default.

![Arch Linux selected next to Windows 11, with the toolbar hidden](preview/dual.png)

[Download ZIP](https://github.com/irisblur17/refind-segue/archive/refs/heads/main.zip) · [Install](#install) · [Optional toolbar](#optional-toolbar) · [Credits](CREDITS.md)

## More systems

Arch Linux, Ubuntu, NixOS, Fedora and Windows 11, with NixOS selected.

![Five boot entries on black, with a short underline below NixOS](preview/five.png)

## Optional toolbar

From left to right, the three buttons open UEFI settings, restart and shut down. The settings button appears on supported firmware.

![Arch Linux and Windows 11 with the three toolbar buttons](preview/dual-toolbar.png)

![Arch Linux, Ubuntu, NixOS, Fedora and Windows 11 with the toolbar visible](preview/five-toolbar.png)

All four screenshots show rEFInd 0.14.2 running in QEMU with UEFI at 3840 × 2160. The menu entries are examples.

## Install

Start with a working rEFInd installation. Back up the active `refind.conf` before editing it.

1. [Download](https://github.com/irisblur17/refind-segue/archive/refs/heads/main.zip) and extract the archive.
2. Copy only the [`segue`](segue/) folder into `themes/` beside `refind.conf`. For example, the theme file might be at `EFI/refind/themes/segue/theme.conf`.
3. Comment out any previous theme include. Add the following line to the main `refind.conf`, after global settings and before any `menuentry` blocks.

```text
include themes/segue/theme.conf
```

To show the toolbar, add this line below the theme include in the same file.

```text
include themes/segue/toolbar.conf
```

To undo the change, remove the Segue includes and restore your previous theme settings.

### Icon size

Choose **one** size for your boot screen. Add its line below the theme include in the main `refind.conf`. These presets change icon sizes and leave the firmware resolution alone.

| Boot screen | Extra line |
| --- | --- |
| Small screen or crowded menu | `include themes/segue/compact.conf` |
| 1920 × 1080 | None (default) |
| 2560 × 1440 | `include themes/segue/1440p.conf` |
| 3840 × 2160 | `include themes/segue/4k.conf` |

### Boot entries and tools

- Segue leaves boot entries, scan rules and timeout settings intact. It hides labels, hints and badges. If two entries look alike, remove `label,` from `hideui` in `theme.conf`.
- Use the arrow keys to select an entry and Enter to boot. Press F2 or Tab to see the selected loader’s options when available.
- The [icon set](segue/icons/) covers Windows, 14 Linux distributions and a generic Linux penguin. rEFInd chooses icons from the information it finds. For a manual entry, you can specify an icon inside its existing `menuentry` block, e.g. `icon /EFI/refind/themes/segue/icons/os_arch.png`. Adjust the path to match your installation.
- Both layouts replace the tool list, including the hide and restore controls. To keep your own tools, remove the `showtools` line from `theme.conf` and skip `toolbar.conf`.

**If you use `csr_values` for macOS SIP**, keep your own tools as described above. Segue uses inactive `csr_rotate` entries to fill unused slots on [rEFInd builds that retain default tools](https://sourceforge.net/p/refind/discussion/general/thread/ed3185fb40/). These entries can become active with `csr_values` configured.

## Credits

[Black](https://github.com/maccuaa/rEFInd-Black) and [killign-rEFInd](https://github.com/killign/killign-rEFInd) inspired the sparse layout. [Lumen](https://github.com/shoxjaxon-atabayev/rEFInd-lumen) informed the Windows mark and [RONBM](https://github.com/gutlessCGH/RONBM) the underline. The toolbar uses Microsoft Fluent System Icons, 24 Regular.

Original theme work is [MIT licensed](LICENSE). See [credits and artwork licenses](CREDITS.md) for the full list of sources, changes and third-party terms.

To rebuild the included PNGs from [SVG sources](artwork/), install `rsvg-convert` from librsvg and run `sh render.sh`. Installation needs no build step.
