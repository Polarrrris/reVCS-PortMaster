## Notes

The game is [reVCS](https://github.com/Polarrrris/reVCS), a decompilation of the PS2 version of GTA: Vice City Stories, with a Vulkan renderer. The game logic runs at 30 Hz and the frames in between are interpolated, up to the screen's refresh rate.

Thanks to the re3/reVC project, aap for librw, and the PortMaster team.

## Installation

1. Copy the image of your own American PS2 disc (SLUS-21590) into `roms/ports/gtavcs/`: an `.iso` (4.1 GB) or a `.chd` (about 1.4 GB), with any file name.
2. Start "Grand Theft Auto Vice City Stories" from Ports. The first start makes the game's files from the image, which takes some minutes and needs 2.1 GB more. Then the game starts, and you can delete the image.

If the card has no room for both, unpack the `.iso` on a computer instead (7-Zip can) and copy its files into `gtavcs/data/`, so that `MAIN.SCM` is in that folder. `MOVIES` can be left out.

If there is no room for the radio (`AUDIO/MUSIC`, 1.1 GB), it can be on another partition: put `AUDIO/MUSIC` into a folder there and write the path of that folder into `gtavcs/data2.txt`.

The pause menu has a page for the picture (Display, PS2 GRAPHICS): effects of the PS2, frame rate, resolution, shape of the screen. Fewer effects give more pictures a second.

Saves are in `gtavcs/saves/`, the log of the last start in `gtavcs/log.txt`.
