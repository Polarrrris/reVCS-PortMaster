# reVCS-PortMaster

[reVCS](https://github.com/Polarrrris/reVCS) (GTA: Vice City Stories, decompiled from the PS2 version) with its Vulkan renderer, packaged as a PortMaster port. Played on the R36S (Mali-G31, dArkOS); other devices are untested.

No game data is included. You need your own disc of the American PS2 version (SLUS-21590).

## Requirements

- aarch64 device with a Vulkan driver, SDL2 and glibc 2.38 or newer
- about 2 GB of space

## Install

1. Download `gtavcs.zip` from [Releases](../../releases) and unzip it into `roms/ports/`, or install it with PortMaster through the [PortMaster-Ports](https://github.com/Polarrrris/PortMaster-Ports) source.
2. Copy the image of your own American PS2 disc (SLUS-21590) into `roms/ports/gtavcs/`: an `.iso` (4.1 GB) or a `.chd` (about 1.4 GB), with any file name.
3. Start "Grand Theft Auto Vice City Stories" from Ports. The first start makes the game's files from the image, which takes some minutes and needs 2.1 GB more. Then the game starts, and you can delete the image.

If the card has no room for both, unpack the `.iso` on a computer instead (7-Zip can) and copy its files into `gtavcs/data/`, so that `MAIN.SCM` is in that folder. `MOVIES` can be left out.

The game logic stays at 30 Hz and the frames in between are interpolated, up to the screen's refresh rate. The launcher uses the short shaders (`VCS_SIMPLE=1`). Every ten seconds the number of pictures a second is written to `gtavcs/log.txt`.

On the R36S the city runs at about 40 to 50 pictures a second; the graphics chip is the limit. The pause menu has two pages for this under Display: PS2 GRAPHICS turns the effects of the PS2 on and off (the glow costs the most), GRAPHICS sets the frame rate, the resolution and the shape of the screen; a frame rate of 30 turns the interpolation off. The settings are kept in `gtavcs/saves/settings.txt`.

## Two screens

On a handheld with two built-in panels the second one shows the map, the weapons and the player's state. Touch it to choose a weapon, to open the big map (two fingers zoom) or the pause menu, and drag on the map to turn the camera. The upper picture is then free of the map and the counters; the page GRAPHICS has rows to show them there too and for the speed of the touch camera. It needs a system with a Vulkan driver whose SDL sees both panels as displays; everywhere else nothing changes.

Environment variables, for the launcher:

- `RW_VK_SECOND_SCREEN=0` turns it off.
- `SECOND_SCREEN_TOUCH=/dev/input/eventN` picks the touch screen, by default the first one.
- `SECOND_SCREEN_TOUCH_MAP`: `s` swaps the axes, `x` and `y` turn them round, for example `sx`.

librw can open a second screen; what is on it is only in this port: `ci/second-screen.patch` for reVCS, which `ci/build.sh` applies.

`port/` has the port's files in the PortMaster repository layout. The program and the shaders compiled ahead are only in the release zip. `gtavcs/licenses/` holds the licenses of the libraries built into the program.

## Build from source

```sh
git clone https://github.com/Polarrrris/reVCS.git
cd reVCS
git apply /path/to/reVCS-PortMaster/ci/second-screen.patch	# the second screen
ARM64=1 ./build.sh
cp build-arm64/reVCS /path/to/reVCS-PortMaster/port/gtavcs/	# aarch64-linux-gnu-strip makes it much smaller
```

This uses Docker with a Debian 13 cross compiler.
