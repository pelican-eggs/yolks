# ---------------------------------------------
# Steam Proton image
# ---------------------------------------------
FROM        debian:trixie-slim

LABEL       org.opencontainers.image.authors="gOOvER <info@goover.dev>" \
            org.opencontainers.image.description="SteamCMD Proton image for Pelican Eggs" \
            org.opencontainers.image.source="https://github.com/pelican-eggs/yolks" \
            org.opencontainers.image.licenses=MIT

## Update base packages and install dependencies
ENV         DEBIAN_FRONTEND=noninteractive
RUN         dpkg --add-architecture i386 \
            && apt-get update \
            && apt-get upgrade -y \
            && apt-get install -y --no-install-recommends \
                alsa-tools \
                ca-certificates \
                cabextract \
                curl \
                dbus \
                file \
                gnupg \
                gnupg2 \
                gnutls-bin \
                iproute2 \
                jq \
                locales \
                pipx \
                pulseaudio \
                python3 \
                python3-pip \
                python3-setuptools \
                tini \
                wget \
                winbind \
                xauth \
                xvfb \
                lib32gcc-s1 \
                libao-common \
                libasound2-dev \
                libc6 \
                libgdiplus \
                libncurses-dev:i386 \
                libncurses6 \
                libntlm0 \
                libpulse-dev \
                libpulse0 \
            && apt-get clean \
            && rm -rf /var/lib/apt/lists/*

# Download Proton GE
RUN         curl -sLOJ "$(curl -s https://api.github.com/repos/GloriousEggroll/proton-ge-custom/releases/latest | grep browser_download_url | cut -d\" -f4 | grep -v aarch64 | egrep .tar.gz)"
RUN         tar -xzf GE-Proton*.tar.gz -C /usr/local/bin/ --strip-components=1
RUN         rm GE-Proton*.*

# Proton Fix machine-id
RUN         rm -f /etc/machine-id
RUN         dbus-uuidgen --ensure=/etc/machine-id
RUN         rm /var/lib/dbus/machine-id
RUN         dbus-uuidgen --ensure

# Setup Protontricks
RUN         pipx install protontricks

# Set up Winetricks
RUN	        wget -q -O /usr/sbin/winetricks https://raw.githubusercontent.com/pelican-eggs/winetricks/master/src/winetricks \
            && chmod +x /usr/sbin/winetricks

## install rcon (download latest release from GitHub)
RUN         cd /tmp/ \
            && TAG=$(curl -sSL https://api.github.com/repos/gorcon/rcon-cli/releases/latest | jq -r ".tag_name // empty" || true) \
            && TAG="${TAG:-v0.10.3}" \
            && V="${TAG#v}" \
            && URL="https://github.com/gorcon/rcon-cli/releases/download/${TAG}/rcon-${V}-amd64_linux.tar.gz" \
            && echo "Downloading rcon from ${URL}" \
            && curl --fail -L "${URL}" -o rcon.tar.gz \
            && tar xzf rcon.tar.gz \
            && mv "rcon-${V}-amd64_linux/rcon" /usr/local/bin/ \
            && chmod +x /usr/local/bin/rcon \
            && ln -sf /usr/local/bin/rcon /usr/local/bin/rcon-cli \
            && rm -rf /tmp/*
            
# Setup user and working directory
RUN         useradd -m -d /home/container -s /bin/bash container
USER        container
ENV         USER=container HOME=/home/container
ENV         XVFB=1
WORKDIR     /home/container

STOPSIGNAL  SIGINT

COPY        --chown=container:container ./../entrypoint.sh /entrypoint.sh
RUN         chmod +x /entrypoint.sh
ENTRYPOINT  ["/usr/bin/tini", "-g", "--"]
CMD         ["/entrypoint.sh"]