#!/bin/bash
set -euo pipefail

volume=${RIFTBREAKER_VOLUME:-/home/container}
network=${RB_NETWORK:-direct}
if [[ "$network" == direct && ${SERVER_PORT:-} != 6321 ]]; then
  echo 'This direct-IP candidate requires primary Pelican allocation 6321.' >&2
  exit 1
fi
if [[ ! -f "$volume/server/bin/DedicatedServer.exe" ]]; then
  echo 'Missing DedicatedServer.exe. Check the installation.' >&2
  exit 1
fi
launcher_dir=$(dirname -- "${BASH_SOURCE[0]}")
config=$(python3 -I "$launcher_dir/configure_riftbreaker.py" "$volume/server")

export HOME="$volume"
export WINEPREFIX="$volume/.wine-riftbreaker" WINEARCH=win64
unset SteamAppId SteamGameId STEAMAPPID
if [[ ! -f "$WINEPREFIX/.riftbreaker-runtime-ready" ]]; then
  mkdir -p "$WINEPREFIX"
  echo 'Preparing the persistent Wine prefix. The first start can take several minutes.'
  timeout 600 winetricks -q vcrun2022 d3dcompiler_47
  touch "$WINEPREFIX/.riftbreaker-runtime-ready"
fi

if [[ "$network" == steam ]]; then
  export SteamAppId=780310 SteamGameId=780310 STEAMAPPID=780310
  # Use the game identity in both working locations. Preserve the depot copy.
  for dir in "$volume/server" "$volume/server/bin"; do
    appid="$dir/steam_appid.txt"
    if [[ ! -e "$appid" ]]; then
      (set -o noclobber; printf '%s\n' "$SteamAppId" > "$appid")
    fi
    if [[ $(cat -- "$appid") != "$SteamAppId" ]]; then
      echo 'steam_appid.txt must match The Riftbreaker game App ID 780310.' >&2
      exit 1
    fi
  done

  # Steam distributes the native runtime in the install root, outside bin/.
  steam_path=$(winepath -w "$volume/server")
  export WINEPATH="$steam_path${WINEPATH:+;$WINEPATH}"
fi

cd "$volume/server/bin"
exec wine ./DedicatedServer.exe cli=1 "config=$config"
