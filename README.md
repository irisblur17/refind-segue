# Segue

A monochrome theme for [rEFInd](https://www.rodsbooks.com/refind/). A short white line marks the selected system. The toolbar stays hidden by default.

![Arch Linux selected next to Windows 11, with the toolbar hidden](preview/dual.png)

[Download ZIP](https://github.com/irisblur17/refind-segue/archive/refs/heads/main.zip) · [Install](#install) · [Optional toolbar](#optional-toolbar) · [Credits](CREDITS.md)

On Arch Linux, [Segue for Plymouth](https://github.com/irisblur17/plymouth-segue) carries the same monochrome design through disk unlock and boot.

## More systems

Arch Linux, Ubuntu, NixOS, Fedora and Windows 11, with NixOS selected.

![Five boot entries on black, with a short underline below NixOS](preview/five.png)

## Optional toolbar

From left to right, the three buttons open UEFI settings, restart and shut down. The settings button appears on supported firmware.

![Arch Linux and Windows 11 with the three toolbar buttons](preview/dual-toolbar.png)

![Arch Linux, Ubuntu, NixOS, Fedora and Windows 11 with the toolbar visible](preview/five-toolbar.png)

All four screenshots show rEFInd 0.14.2 running in QEMU with UEFI at 3840 × 2160. The menu entries are examples.

## Install

Back up your active `refind.conf` and comment out any previous theme include. Choose one installation below. All paths start in the directory containing `refind.conf`, often `EFI/refind/` on the EFI system partition.

### Full repository · rEFInd Themes Collection

This matches the [gallery instructions](https://refindthemes.com/themes/irisblur17--refind-segue/#install). Run from the directory containing `refind.conf`.

```sh
git clone https://github.com/irisblur17/refind-segue.git themes/refind-segue
```

For a [ZIP download](https://github.com/irisblur17/refind-segue/archive/refs/heads/main.zip), rename the extracted `refind-segue-main` folder to `refind-segue` and put it in `themes/`.

Add this line to `refind.conf` after the global settings and before any `menuentry` blocks.

```text
include themes/refind-segue/theme.conf
```

### Theme folder only

To save space, copy just the [`segue/`](segue/) folder into `themes/` and use this line in `refind.conf`. Existing installations using this path need no changes.

```text
include themes/segue/theme.conf
```

### Toolbar and icon size

The default fits 1920 × 1080 and hides the toolbar. Add any optional lines directly below the theme include in `refind.conf`. Choose at most one size preset. It changes icon sizes without changing the firmware resolution.

| Option | Full repository | Theme folder only |
| --- | --- | --- |
| Show toolbar | `include themes/refind-segue/segue/toolbar.conf` | `include themes/segue/toolbar.conf` |
| Small screen or crowded menu | `include themes/refind-segue/segue/compact.conf` | `include themes/segue/compact.conf` |
| 2560 × 1440 | `include themes/refind-segue/segue/1440p.conf` | `include themes/segue/1440p.conf` |
| 3840 × 2160 | `include themes/refind-segue/segue/4k.conf` | `include themes/segue/4k.conf` |

To uninstall, remove the Segue includes and restore your previous theme settings.

### Boot entries and tools

- Segue leaves boot entries, scan rules and timeout settings intact. It hides labels, hints and badges. If two entries look alike, remove `label,` from `hideui` in `theme.conf`.
- Use the arrow keys to select an entry and Enter to boot. Press F2 or Tab to see the selected loader’s options when available.
- The [icon set](segue/icons/) covers Windows, 14 Linux distributions and a generic Linux penguin. rEFInd chooses icons automatically. For a manual `menuentry`, use the directory from `icons_dir` in your active `theme.conf`. For example, a full installation under `EFI/refind` uses `icon /EFI/refind/themes/refind-segue/segue/icons/os_arch.png`.
- Both layouts replace the tool list, including the hide and restore controls. To keep your own tools, remove the `showtools` line from `theme.conf` and skip `toolbar.conf`.

**If you use `csr_values` for macOS SIP**, keep your own tools as described above. Segue uses inactive `csr_rotate` entries to fill unused slots on [rEFInd builds that retain default tools](https://sourceforge.net/p/refind/discussion/general/thread/ed3185fb40/). These entries can become active with `csr_values` configured.

## Credits

[Black](https://github.com/maccuaa/rEFInd-Black) and [killign-rEFInd](https://github.com/killign/killign-rEFInd) inspired the sparse layout. [Lumen](https://github.com/shoxjaxon-atabayev/rEFInd-lumen) informed the Windows mark and [RONBM](https://github.com/gutlessCGH/RONBM) the underline. The toolbar uses Microsoft Fluent System Icons, 24 Regular.

Original theme work is [MIT licensed](LICENSE). See [credits and artwork licenses](CREDITS.md) for the full list of sources, changes and third-party terms.

Both layouts work out of the box. For development, edit [`segue/theme.conf`](segue/theme.conf) or the [SVG sources](artwork/), then run `sh render.sh` with librsvg installed. It generates the root [`theme.conf`](theme.conf) and the PNGs.
