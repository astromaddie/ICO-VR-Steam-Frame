# Building ICO VR

The release is based on [nathanialf/ico-pc at `bfe27a042709`](https://github.com/nathanialf/ico-pc/tree/bfe27a0427094ba736190b0be178e674c98c8ef2). The exact base and patch digest are in [source.json](source.json).

For a source review, open a terminal here and run

```sh
python3 prepare-source.py source
git -C source diff --cached --stat
```

This creates a new directory, checks out the pinned revision and stages the Frame patch. It also fetches the required submodules. Use `--skip-submodules` for a shorter review. Use the source directory for the build.

On x86-64 Linux with Docker, run `ICO_VR=1 JOBS=2 bash tools/steam_frame/build.sh` from the prepared source. Keep `ico_pc.map` with the program. Save states use it to look up symbols. The build puts the runtime in `build-host/frame-arm64/stage`.

## Credits

The engine uses SDL 3.4.18 from libsdl-org/SDL. The ICO PC v0.12.4 ARM64 notices and the upstream third-party list are in notices/. The OpenXR loader is from [Khronos OpenXR-SDK 1.1.63](https://github.com/KhronosGroup/OpenXR-SDK/tree/release-1.1.63). Its licences are in notices/.

Keep the game files outside the checkout. The installer needs Python 3.11 or newer and Bash on SteamOS.
