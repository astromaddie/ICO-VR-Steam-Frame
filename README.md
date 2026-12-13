# ICO VR for Steam Frame

I kept ICO’s camera angles and cuts, then added head tracking so you can look around each scene. The menus and cutscenes play on a screen in front of you.

## What you’ll need

Use your own PS2 disc image in BIN, ISO or CHD format. The retail editions include SCES-50760, SCUS-97113, SCPS-11003, SCPS-56001 and SCPS-55001. If your dump has a BIN and a CUE, keep both together and point the installer at the BIN.

Download [`ICO-VR-Steam-Frame-v0.1.0-installer.zip`](https://github.com/astromaddie/ICO-VR-Steam-Frame/releases) and `SHA256SUMS`. It includes the ARM64 program. I haven’t included any game data. In the download folder, run `sha256sum --ignore-missing -c SHA256SUMS` and check that the installer says `OK`. Extract the ZIP.

## Install on the Frame

Keep the game files outside `~/Games/FramePorts`. The installer links to them in place. In Desktop Mode, exit Steam completely. Open a terminal in the extracted folder, adjust the path below and run

```sh
bash install.sh --check
bash install.sh --disc "$HOME/Games/Discs/ICO.bin"
```

The first command checks the download. The second installs to `~/Games/FramePorts/ICOVR` and adds VR shortcuts to each signed-in Steam profile. Restart Steam and look in your library. To leave Steam’s files alone, add `--no-shortcut` and use the printed paths to add the scripts as non-Steam VR games. Leave compatibility overrides off.

## Playing

Hold View for a second to recentre. Push the right stick sideways for a 30° snap turn. The launcher requests 1728 × 1728 per eye at 72 Hz. Those are display settings, not a frame rate guarantee.

Your saves and settings live in `~/.local/share/ICOVR/userdata`.

## Updates and removal

Close the game and Steam. Rerun the installer from a new download. It remembers your game paths. The previous program stays in a timestamped `.previous-*` folder. To roll back, move the new folder aside and rename that backup to `ICOVR`. The installer also backs up any Steam files it changes.

To uninstall, remove the non-Steam shortcuts and the `ICOVR` folder under `~/Games/FramePorts`. Keep your original game files and saves.

## Source

I based this on [nathanialf/ico-pc](https://github.com/nathanialf/ico-pc/tree/bfe27a0427094ba736190b0be178e674c98c8ef2). See [the release source](https://github.com/astromaddie/ICO-VR-Steam-Frame/tree/release) for the build notes, patch and licences. The game and its assets belong to their respective owners.
