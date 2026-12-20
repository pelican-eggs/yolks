FROM          --platform=$TARGETOS/$TARGETARCH python:3.11-slim-trixie

LABEL       org.opencontainers.image.authors="Michael Parker <parker@pelican.dev>" \
            org.opencontainers.image.description="Red Discord Bot image for Pelican Eggs" \
            org.opencontainers.image.source="https://github.com/pelican-eggs/yolks" \
            org.opencontainers.image.licenses=MIT


## Update base packages and install dependencies
ENV         DEBIAN_FRONTEND=noninteractive
RUN         mkdir -p /usr/share/man/man1
RUN         apt-get update \
            && apt-get upgrade -y \
            && apt-get install -y \
                build-essential \
                ca-certificates \
                curl \
                dnsutils \
                ffmpeg \
                git \
                imagemagick \
                iproute2 \
                openjdk-21-jre-headless \
                tini \
                tk-dev \
                unzip \
                wget \
                xz-utils \
                zlib1g-dev \
                libaa1-dev \
                libbz2-dev \
                libdb5.3-dev \
                libexpat1-dev \
                libffi-dev \
                libgdbm-dev \
                liblzma-dev \
                libmagickwand-dev \
                libncurses-dev \
                libreadline-dev \
                libsqlite3-dev \
                libssl-dev \
            && apt-get clean \
            && rm -rf /var/lib/apt/lists/*

RUN           pip install --upgrade pip
RUN           pip install python-forecastio tweepy unidecode mcstatus bs4 sqlalchemy geocoder valve python-valve py-cpuinfo psutil

RUN           mkdir -p /home/container/.config/Red-DiscordBot/
RUN           ln -s /home/container/.config/Red-DiscordBot/ /usr/local/share/Red-DiscordBot

## Setup user and working directory
RUN         useradd -m -d /home/container -s /bin/bash container
USER        container
ENV         USER=container HOME=/home/container
WORKDIR     /home/container

STOPSIGNAL SIGINT

COPY        --chown=container:container ./entrypoint.sh /entrypoint.sh
RUN         chmod +x /entrypoint.sh
ENTRYPOINT    ["/usr/bin/tini", "-g", "--"]
CMD         ["/entrypoint.sh"]
