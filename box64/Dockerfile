FROM        --platform=$TARGETOS/$TARGETARCH debian:trixie-slim

LABEL       org.opencontainers.image.authors="QuintenQVD <josdekurk@gmail.com>" \
            org.opencontainers.image.description="Box64 ARM64 image for Pelican Eggs" \
            org.opencontainers.image.source="https://github.com/pelican-eggs/yolks" \
            org.opencontainers.image.licenses=MIT

## Update base packages and install dependencies
ENV         DEBIAN_FRONTEND=noninteractive
RUN         apt-get update \
            && apt-get upgrade -y \
            && apt-get install -y \
                apt-transport-https \
                binutils \
                build-essential \
                ca-certificates \
                cabextract \
                cmake \
                curl \
                ffmpeg \
                git \
                gnupg2 \
                icu-devtools \
                iproute2 \
                locales \
                net-tools \
                rapidjson-dev \
                sqlite3 \
                tar \
                tzdata \
                unzip \
                wget \
                xz-utils \
                zip \
                libatomic1 \
                libc++-dev \
                libc6 \
                libduktape207 \
                libevent-dev \
                libfontconfig \
                libgdiplus \
                libicu76 \
                liblzo2-2 \
                libmariadb-dev \
                libmariadb-dev-compat \
                libsdl1.2debian \
                libsdl2-2.0-0 \
                libsdl2-image-2.0-0 \
                libsdl2-mixer-2.0-0 \
                libsqlite3-dev \
                libssl-dev \
                libstdc++6 \
                libunwind8 \
                libz3-dev \
                libzip5 \
            && apt-get clean \
            && rm -rf /var/lib/apt/lists/*
			 
## Configure locale
RUN          update-locale lang=en_US.UTF-8 \
             && dpkg-reconfigure --frontend noninteractive locales


##Install box64
RUN         wget https://ryanfortner.github.io/box64-debs/box64.list -O /etc/apt/sources.list.d/box64.list \
            && wget -qO- https://ryanfortner.github.io/box64-debs/KEY.gpg | gpg --dearmor -o /etc/apt/trusted.gpg.d/box64-debs-archive-keyring.gpg  \
            && apt-get update \
            && apt-get install -y box64-rpi4arm64 \
            && apt-get clean \
            && rm -rf /var/lib/apt/lists/*



RUN		useradd -d /home/container -m container
USER    container
ENV     USER=container HOME=/home/container
WORKDIR /home/container

COPY    ./entrypoint.sh /entrypoint.sh
CMD     ["/bin/bash", "/entrypoint.sh"]
