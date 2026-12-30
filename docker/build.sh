#!/bin/sh
set -eu

repo=$(cd "$(dirname "$0")/.." && pwd)
image=${IMAGE:-hackerskeyboard-build}
cache=${BUILD_CACHE:-${XDG_CACHE_HOME:-$HOME/.cache}/hackerskeyboard-build}

[ $# -gt 0 ] || set -- assembleDebug

mkdir -p "$cache"
docker build -t "$image" "$repo/docker"
exec docker run --rm \
    --user "$(id -u):$(id -g)" \
    --volume "$repo:/src" \
    --volume "$cache:/cache" \
    --env SIGNING_STORE_PASSWORD \
    --env SIGNING_KEY_ALIAS \
    --env SIGNING_KEY_PASSWORD \
    "$image" ./gradlew --no-daemon "$@"
