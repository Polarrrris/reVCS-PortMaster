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

On the R36S the city runs at about 40 to 50 pictures a second; the graphics chip is the limit. The pause menu has a page for this: Display, PS2 GRAPHICS. It turns the effects of the PS2 on and off (the glow costs the most) and sets the frame rate, the resolution and the shape of the screen; a frame rate of 30 turns the interpolation off. The settings are kept in `gtavcs/saves/settings.txt`.

## Two screens

On a handheld with two built-in panels the second one shows the map, the weapons and the player's state. Touch it to choose a weapon, to open the big map (two fingers zoom) or the pause menu, and drag on the map to turn the camera. The upper picture is then free of the map and the counters; the page PS2 GRAPHICS has rows to show them there too and for the speed of the touch camera. It needs a system with a Vulkan driver whose SDL sees both panels as displays; everywhere else nothing changes.

Environment variables, for the launcher:

- `RW_VK_SECOND_SCREEN=0` turns it off.
- `SECOND_SCREEN_TOUCH=/dev/input/eventN` picks the touch screen, by default the first one.
- `SECOND_SCREEN_TOUCH_MAP`: `s` swaps the axes, `x` and `y` turn them round, for example `sx`.

The second screen is only in this port: `ci/second-screen.patch` for reVCS, which `ci/build.sh` applies.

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

## 繁體中文說明

這是 [reVCS](https://github.com/Polarrrris/reVCS)（《GTA：Vice City Stories》PS2 版的反編譯專案）的 PortMaster 掌機包，為 R36S 製作。不含遊戲資料，請自備美版 PS2 光碟（SLUS-21590）。

**安裝**：從 [Releases](../../releases) 下載 `gtavcs.zip`，解壓縮到 `roms/ports/`（或透過 [PortMaster-Ports](https://github.com/Polarrrris/PortMaster-Ports) 來源用 PortMaster 安裝），再把自己的美版光碟映像（`.iso` 或較小的 `.chd`，檔名不限）放進 `roms/ports/gtavcs/`，從 Ports 啟動。第一次啟動會從映像取出遊戲檔案，需要幾分鐘和另外 2.1 GB 空間，完成後可以刪掉映像。

已在 R36S 上實際玩過，市區約每秒 40 到 50 張畫面；其他機型尚未測試。遊戲邏輯為每秒 30 次，中間的畫面由補幀產生。暫停選單的 Display → PS2 GRAPHICS 可以開關 PS2 畫面效果（光暈最吃效能），並調整幀率、解析度與螢幕比例；幀率設成 30 就不補幀。設定存在 `gtavcs/saves/settings.txt`。
