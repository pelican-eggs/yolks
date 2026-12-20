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

# Ensure XDG_RUNTIME_DIR exists with private 0700 permissions
export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/home/container/.config/xdg}"
mkdir -p "${XDG_RUNTIME_DIR}"
chmod 700 "${XDG_RUNTIME_DIR}" 2>/dev/null || true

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
    else
        echo "----------------------------------------------------------------------------------"
        echo "WARNING!!! Proton needs variable SRCDS_APPID, else it will not work. Please add it"
        echo "Server stops now"
        echo "----------------------------------------------------------------------------------"
        exit 1
    fi
fi

# Switch to the container's working directory
cd /home/container || exit 1

# Update server via SteamCMD if AUTO_UPDATE is 1 or not set
if [ -z "${AUTO_UPDATE:-}" ] || [ "${AUTO_UPDATE}" = "1" ]; then
    echo "Checking for game server updates..."
    if [ -n "${SRCDS_APPID:-}" ]; then
        # Set default credentials if they are missing
        if [ -z "${STEAM_USER:-}" ]; then
            echo "Steam user is not set. Defaulting to anonymous user."
            export STEAM_USER="anonymous"
            export STEAM_PASS=""
            export STEAM_AUTH=""
        fi

        if [ -x ./steamcmd/steamcmd.sh ]; then
            sc_args=( +force_install_dir /home/container +login "${STEAM_USER}" )
            if [ -n "${STEAM_PASS:-}" ]; then
                sc_args+=( "${STEAM_PASS}" )
            fi
            if [ -n "${STEAM_AUTH:-}" ]; then
                sc_args+=( "${STEAM_AUTH}" )
            fi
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
                IFS=$' \t\n' read -r -d '' -a extra_flags < <(printf '%s\0' "${INSTALL_FLAGS}") || true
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
