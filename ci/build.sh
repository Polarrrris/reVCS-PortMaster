#!/usr/bin/env bash
# build.sh SOURCES OUT: builds reVCS on aarch64 Debian 13 (the packages of packages.txt) and packs OUT/gtavcs.zip.
# SOURCES holds the checkouts of reVCS and PortMaster-Ports. Used by .github/workflows/build.yml.
set -euo pipefail
here=$(cd "$(dirname "$0")/.." && pwd)
sources=$(realpath "$1") out=$(realpath "$2")
export PORTS=$sources/PortMaster-Ports CXX=g++
# What the second screen shows is only in this port (librw can open one)
git -C "$sources/reVCS" apply "$here/ci/second-screen.patch"
(cd "$sources/reVCS" && env -u CXX ARM64=1 IN_CONTAINER=1 JOBS="$(nproc)" ./build.sh build-arm64)
program=$sources/reVCS/build-arm64/reVCS
"$PORTS/tools/check-program.sh" "$program"
strip -o "$out/reVCS" "$program"
"$here/pack.sh" "$out/reVCS" "$here/cache"
rm "$out/reVCS"; mv "$here/gtavcs.zip" "$out/"
