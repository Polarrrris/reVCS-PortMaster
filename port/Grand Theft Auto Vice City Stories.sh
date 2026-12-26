#!/bin/bash
# Built from https://github.com/Polarrrris/reVCS (Vulkan)

XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

GAMEDIR="/$directory/ports/gtavcs"
cd "$GAMEDIR" || exit 1
mkdir -p data saves vkcache
[ -f log.txt ] && mv -f log.txt log-before.txt
exec > log.txt 2>&1

chmod +x reVCS
$ESUDO chmod 666 /dev/uinput
export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"
export VCS_DATA="$GAMEDIR/data" VCS_SAVE="$GAMEDIR/saves" RW_VK_CACHE_DIR="$GAMEDIR/vkcache"
# data2.txt: a second folder on another partition; it only has to hold AUDIO/MUSIC (the radio, 1.1 GB)
[ -f data2.txt ] && export VCS_DATA2="$(cat data2.txt)"
export VCS_SIMPLE=1       # short shaders
export VCS_SOFTEDGES=0    # 1: soft edges of leaves and fences as on the PS2, slower
export VCS_RATE=1         # pictures a second, every ten seconds in log.txt
export VCS_AUDIO_RATE=44100 VCS_AUDIO_BUFFER=4096   # what the sound mixer of the system has; two more blocks in reserve than SDL takes
ulimit -c 0

# No game files yet: they are taken from the player's PS2 disc, an .iso or .chd in this folder
if [ ! -f "$VCS_DATA/MAIN.SCM" ] || { [ ! -d "$VCS_DATA/AUDIO/MUSIC" ] && [ ! -d "$VCS_DATA2/AUDIO/MUSIC" ]; }; then
  source "$GAMEDIR/disc.sh"
  DISC_ID=SLUS_215.90 DISC_MB=1990 DISC_TO="$VCS_DATA" DISC_LAST=MAIN.SCM
  disc_make() { "$GAMEDIR/ps2disc" files "$1" "$2" MOVIES; } # the movies aren't played
  disc_import || { pm_finish; exit 1; }
fi

# Two built-in panels: the map, the weapons and a touch camera on the second one. A television doesn't count
PANELS=0
for panel in /sys/class/drm/card*-{DSI,eDP,LVDS,DPI}-*/status; do
  [ "$(cat "$panel" 2>/dev/null)" = connected ] && PANELS=$((PANELS + 1))
done
[ $PANELS -ge 2 ] && export RW_VK_SECOND_SCREEN=${RW_VK_SECOND_SCREEN:-1}

$GPTOKEYB "reVCS" &
pm_platform_helper "$GAMEDIR/reVCS"
./reVCS

pm_finish
