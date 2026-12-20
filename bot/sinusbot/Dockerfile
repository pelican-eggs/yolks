FROM        --platform=$TARGETOS/$TARGETARCH debian:trixie-slim

LABEL       org.opencontainers.image.authors="i2007@damw.eu" \
            org.opencontainers.image.description="SinusBot image for Pelican Eggs" \
            org.opencontainers.image.source="https://github.com/pelican-eggs/yolks" \
            org.opencontainers.image.licenses=MIT

## Update base packages and install dependencies
ENV         DEBIAN_FRONTEND=noninteractive
RUN         apt-get update \
            && apt-get upgrade -y \
            && apt-get install -y \
                bzip2 \
                ca-certificates \
                curl \
                ffmpeg \
                fontconfig \
                iproute2 \
                less \
                locales \
                pulseaudio \
                python3 \
                python3-pip \
                sudo \
                tini \
                x11-xkb-utils \
                x11vnc \
                xvfb \
                libasound2t64 \
                libatomic1 \
                libegl1 \
                libevent-2.1-7t64 \
                libglib2.0-0t64 \
                liblcms2-2 \
                libnss3 \
                libpci3 \
                libpulse0 \
                libx11-xcb1 \
                libxcb-icccm4 \
                libxcb-image0 \
                libxcb-keysyms1 \
                libxcb-render-util0 \
                libxcb-xinerama0 \
                libxcb-xkb1 \
                libxcomposite1 \
                libxcursor1 \
                libxkbcommon-x11-0 \
                libxkbcommon0 \
                libxslt1.1 \
                libxss1 \
            && apt-get clean \
            && rm -rf /var/lib/apt/lists/* \
            && useradd -m -d /home/container container
#RUN         python3 -m pip install requests

ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

USER        container
ENV         USER=container HOME=/home/container
WORKDIR     /home/container

STOPSIGNAL SIGINT

COPY        --chown=container:container ./entrypoint.sh /entrypoint.sh
RUN         chmod +x /entrypoint.sh
ENTRYPOINT    ["/usr/bin/tini", "-g", "--"]
CMD         ["/entrypoint.sh"]
