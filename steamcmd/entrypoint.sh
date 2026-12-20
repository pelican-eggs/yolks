#!/bin/bash

#
# Copyright (c) 2021 Matthew Penner and contributors
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.
#

# Wait for the container to fully initialize
sleep 1

# Default the TZ environment variable to UTC
export TZ="${TZ:-UTC}"

# Set environment variable that holds the Internal Docker IP
INTERNAL_IP=$(ip route get 1 2>/dev/null | awk '{print $(NF-2);exit}')
if [ -z "${INTERNAL_IP}" ]; then
    INTERNAL_IP=$(hostname -I 2>/dev/null | awk '{print $1}')
fi
export INTERNAL_IP="${INTERNAL_IP:-127.0.0.1}"

# Ensure XDG_RUNTIME_DIR exists for runtimes that expect it
export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/home/container/.config/xdg}"
mkdir -p "${XDG_RUNTIME_DIR}"

# Bidirectional fallbacks between SRCDS_* and STEAM_* variables
if [ -z "${STEAM_APPID:-}" ] && [ -n "${SRCDS_APPID:-}" ]; then
    export STEAM_APPID="${SRCDS_APPID}"
elif [ -z "${SRCDS_APPID:-}" ] && [ -n "${STEAM_APPID:-}" ]; then
    export SRCDS_APPID="${STEAM_APPID}"
fi

if [ -z "${STEAM_BETAID:-}" ] && [ -n "${SRCDS_BETAID:-}" ]; then
    export STEAM_BETAID="${SRCDS_BETAID}"
elif [ -z "${SRCDS_BETAID:-}" ] && [ -n "${STEAM_BETAID:-}" ]; then
    export SRCDS_BETAID="${STEAM_BETAID}"
fi

if [ -z "${STEAM_BETAPASS:-}" ] && [ -n "${SRCDS_BETAPASS:-}" ]; then
    export STEAM_BETAPASS="${SRCDS_BETAPASS}"
elif [ -z "${SRCDS_BETAPASS:-}" ] && [ -n "${STEAM_BETAPASS:-}" ]; then
    export SRCDS_BETAPASS="${STEAM_BETAPASS}"
fi

# Start a virtual X display if XVFB=1
if [ "${XVFB:-0}" = "1" ] && [ -z "${DISPLAY:-}" ]; then
    # Clear a stale lock if /tmp survived a restart
    if [ -f /tmp/.X42-lock ]; then
        LOCK_PID=$(tr -d ' ' < /tmp/.X42-lock 2>/dev/null)
        if [ -z "${LOCK_PID}" ] || [ "$(cat "/proc/${LOCK_PID}/comm" 2>/dev/null)" != "Xvfb" ]; then
            rm -f /tmp/.X42-lock /tmp/.X11-unix/X42
        fi
    fi
    Xvfb :42 -screen 0 "${DISPLAY_WIDTH:-1024}x${DISPLAY_HEIGHT:-768}x${DISPLAY_DEPTH:-24}" -nolisten tcp >/dev/null 2>&1 &
    export DISPLAY=:42
    # Wait up to 5s for it to be ready
    for _ in $(seq 1 50); do
        [ -e /tmp/.X11-unix/X42 ] && break
        sleep 0.1
    done
fi

# Set environment for Steam Proton
if [ -f "/usr/local/bin/proton" ]; then
    if [ -n "${SRCDS_APPID:-}" ]; then
        mkdir -p "/home/container/.steam/steam/steamapps/compatdata/${SRCDS_APPID}"
        export STEAM_COMPAT_CLIENT_INSTALL_PATH="/home/container/.steam/steam"
        export STEAM_COMPAT_DATA_PATH="/home/container/.steam/steam/steamapps/compatdata/${SRCDS_APPID}"
        # Fix for pipx with protontricks
        export PATH="${PATH}:/root/.local/bin"
    else
        echo "----------------------------------------------------------------------------------"
        echo "WARNING!!! Proton needs variable SRCDS_APPID (or STEAM_APPID), else it will not work. Please add it"
        echo "Server stops now"
        echo "----------------------------------------------------------------------------------"
        exit 1
    fi
fi

# Switch to the container's working directory
cd /home/container || exit 1

# Update server via DepotDownloader or SteamCMD if AUTO_UPDATE is 1 or not set
if [ -z "${AUTO_UPDATE:-}" ] || [ "${AUTO_UPDATE}" = "1" ]; then
    echo "Checking for game server updates..."
    if [ -n "${SRCDS_APPID:-}" ]; then
        # Set default credentials if they are missing
        if [ -z "${STEAM_USER:-}" ]; then
            echo "Steam user is not set. Defaulting to anonymous user."
            STEAM_USER="anonymous"
            STEAM_PASS=""
            STEAM_AUTH=""
        fi

        if [ -f ./DepotDownloader ]; then
            dd_args=( -dir . -username "${STEAM_USER}" -password "${STEAM_PASS:-}" -remember-password )
            if [ "${WINDOWS_INSTALL:-0}" = "1" ]; then
                dd_args+=( -os windows )
            fi
            dd_args+=( -app "${SRCDS_APPID}" )
            if [ -n "${SRCDS_BETAID:-}" ]; then
                dd_args+=( -branch "${SRCDS_BETAID}" )
            fi
            if [ -n "${SRCDS_BETAPASS:-}" ]; then
                dd_args+=( -branchpassword "${SRCDS_BETAPASS}" )
            fi

            ./DepotDownloader "${dd_args[@]}" || { echo "DepotDownloader failed (exit $?)"; exit 1; }

            if [ "${STEAM_SDK:-1}" != "0" ]; then
                mkdir -p .steam/sdk64
                dd_sdk_args=( -dir .steam/sdk64 -app 1007 )
                if [ "${WINDOWS_INSTALL:-0}" = "1" ]; then
                    dd_sdk_args+=( -os windows )
                fi
                ./DepotDownloader "${dd_sdk_args[@]}" || true
            fi
        elif [ -x ./steamcmd/steamcmd.sh ]; then
            sc_args=( +force_install_dir /home/container +login "${STEAM_USER}" "${STEAM_PASS:-}" "${STEAM_AUTH:-}" )
            if [ "${WINDOWS_INSTALL:-0}" = "1" ]; then
                sc_args+=( +@sSteamCmdForcePlatformType windows )
            fi
            if [ "${STEAM_SDK:-1}" != "0" ]; then
                sc_args+=( +app_update 1007 )
            fi
            sc_args+=( +app_update "${SRCDS_APPID}" )
            if [ -n "${SRCDS_BETAID:-}" ]; then
                sc_args+=( -beta "${SRCDS_BETAID}" )
            fi
            if [ -n "${SRCDS_BETAPASS:-}" ]; then
                sc_args+=( -betapassword "${SRCDS_BETAPASS}" )
            fi
            if [ -n "${HLDS_GAME:-}" ]; then
                sc_args+=( +app_set_config 90 mod "${HLDS_GAME}" )
            fi
            if [ -n "${INSTALL_FLAGS:-}" ]; then
                # shellcheck disable=SC2206
                IFS=' ' read -r -a extra_flags <<< "${INSTALL_FLAGS}"
                sc_args+=( "${extra_flags[@]}" )
            fi
            if [ "${VALIDATE:-0}" = "1" ]; then
                sc_args+=( validate )
            fi
            sc_args+=( +quit )

            STEAMCMD_EXIT=0
            ./steamcmd/steamcmd.sh "${sc_args[@]}" || STEAMCMD_EXIT=$?
            if [ "${STEAMCMD_EXIT}" -ge 10 ]; then
                echo "SteamCMD failed with exit code ${STEAMCMD_EXIT}"
                exit "${STEAMCMD_EXIT}"
            elif [ "${STEAMCMD_EXIT}" -ne 0 ]; then
                echo "SteamCMD exited with code ${STEAMCMD_EXIT} (non-fatal)"
            fi
        else
            echo "SteamCMD not found or not executable at ./steamcmd/steamcmd.sh! Skipping check."
        fi
    else
        echo "No App ID set! Skipping check."
    fi
else
    echo "Skipping game server update check; Auto Update is set to 0."
fi

# Replace Startup Variables
MODIFIED_STARTUP=$(echo "${STARTUP}" | sed -e 's/{{/${/g' -e 's/}}/}/g')

# Run the Server
echo "Starting server..."
echo ":/home/container$ ${MODIFIED_STARTUP}"
exec bash -c "${MODIFIED_STARTUP}"
