## Notes

The game is [reVCS](https://github.com/Polarrrris/reVCS), a decompilation of the PS2 version of GTA: Vice City Stories, with a Vulkan renderer. The game logic runs at 30 Hz and the frames in between are interpolated, up to the screen's refresh rate.

Thanks to the re3/reVC project, aap for librw, and the PortMaster team.

## Installation

Copy all files of your own disc of the American PS2 version (SLUS-21590) into `ports/gtavcs/data/`, so that `MAIN.SCM` is in that folder. They take about 2 GB. The folder `MOVIES` can be left out, the movies aren't played.

If there is no room for the radio (`AUDIO/MUSIC`, 1.1 GB), it can be on another partition: put `AUDIO/MUSIC` into a folder there and write the path of that folder into `gtavcs/data2.txt`.

Saves are in `gtavcs/saves/`, the log of the last start in `gtavcs/log.txt`.
