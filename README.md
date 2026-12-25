# reVCS-PortMaster

[reVCS](https://github.com/Polarrrris/reVCS) (GTA: Vice City Stories, decompiled from the PS2 version) with its Vulkan renderer, packaged as a PortMaster port. Made for the R36S (Mali-G31, dArkOS).

No game data is included. You need your own disc of the American PS2 version (SLUS-21590).

**There is no release yet.** The program was tested on a PC and in an emulator, but not on a handheld so far. Until then, build it yourself.

## Requirements

- aarch64 device with a Vulkan driver, SDL2 and glibc 2.38 or newer
- about 2 GB of space

## Install

1. Build `reVCS` (below) and put it into `port/gtavcs/`.
2. Copy the contents of `port/` into `roms/ports/`.
3. Copy the files of your disc into `roms/ports/gtavcs/data/`. `MOVIES` can be left out.
4. Start "Grand Theft Auto Vice City Stories" from Ports.

The game logic stays at 30 Hz and the frames in between are interpolated, up to the screen's refresh rate. The launcher uses the short shaders (`VCS_SIMPLE=1`). Every ten seconds the number of pictures a second is written to `gtavcs/log.txt`.

`port/` has the port's files in the PortMaster repository layout. `gtavcs/licenses/` holds the licenses of the libraries built into the program.

## Build from source

```sh
git clone https://github.com/Polarrrris/reVCS.git
cd reVCS
ARM64=1 ./build.sh
cp build-arm64/reVCS /path/to/reVCS-PortMaster/port/gtavcs/	# aarch64-linux-gnu-strip makes it much smaller
```

This uses Docker with a Debian 13 cross compiler.

## 繁體中文說明

這是 [reVCS](https://github.com/Polarrrris/reVCS)（《GTA：Vice City Stories》PS2 版的反編譯專案）的 PortMaster 掌機包，為 R36S 製作。不含遊戲資料，請自備美版 PS2 光碟（SLUS-21590）。

**目前還沒有發行檔**：程式已在電腦與模擬器上測試，但尚未在掌機上測過。在那之前請依上面的步驟自行建置，再把光碟檔案複製到 `roms/ports/gtavcs/data/`（`MOVIES` 可省略），最後從 Ports 啟動。
