#!/bin/bash
# pack.sh PROGRAM [CACHE] : gtavcs.zip for a release. PROGRAM: build-arm64/reVCS of reVCS, stripped. CACHE: folder with shaders compiled ahead (*.spv, pipelines.keys)
cd "$(dirname "$0")" || exit 1; P=$(realpath "$1") || exit 1; C=${2:+$(realpath "$2")}; W=$(mktemp -d); mkdir -p "$W/gtavcs/vkcache"
cp port/*.sh "$W/"; cp -r port/gtavcs/licenses "$W/gtavcs/"; cp port/port.json port/gameinfo.xml port/screenshot.jpg "$W/gtavcs/"; cp port/README.md "$W/gtavcs/gtavcs.md"; cp "$P" "$W/gtavcs/reVCS"
[ -n "$C" ] && cp "$C"/*.spv "$C"/pipelines.keys "$W/gtavcs/vkcache/"
"${PORTS:-../PortMaster-Ports}/disc/add.sh" "$W/gtavcs" || exit 1 # PORTS: a checkout of https://github.com/Polarrrris/PortMaster-Ports
chmod 755 "$W"/*.sh "$W/gtavcs/reVCS"; rm -f gtavcs.zip; (cd "$W" && zip -qr9 "$OLDPWD/gtavcs.zip" .); rm -r "$W"; ls -la gtavcs.zip
