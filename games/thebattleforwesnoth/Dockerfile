FROM        --platform=$TARGETOS/$TARGETARCH debian:trixie-slim

LABEL       org.opencontainers.image.authors="Michael Parker <parker@pelican.dev>" \
    org.opencontainers.image.description="The Battle for Wesnoth server image for Pelican Eggs" \
    org.opencontainers.image.source="https://github.com/pelican-eggs/yolks" \
    org.opencontainers.image.licenses=MIT

## Update base packages and install dependencies
ENV         DEBIAN_FRONTEND=noninteractive
RUN         apt-get update \
    && apt-get upgrade -y \
    && apt-get install -y \
    cmake \
    g++ \
    gcc \
    gdb \
    git \
    iproute2 \
    openssl \
    tar \
    tini \
    unzip \
    zip \
    zlib1g-dev \
    libboost-coroutine-dev \
    libboost-filesystem-dev \
    libboost-graph-dev \
    libboost-iostreams-dev \
    libboost-locale-dev \
    libboost-program-options-dev \
    libboost-random-dev \
    libboost-regex-dev \
    libboost-system-dev \
    libbz2-dev \
    libc++-dev \
    libc6 \
    libcairo2-dev \
    libcrypto++-dev \
    libcurl4-openssl-dev \
    libgcc-s1 \
    libsdl-pango-dev \
    libsdl2-dev \
    libsdl2-image-dev \
    libsdl2-mixer-dev \
    libssl-dev \
    libvorbis-dev \
            && apt-get clean \
            && rm -rf /var/lib/apt/lists/*


## add container user
RUN   useradd -m -d /home/container -s /bin/bash container
USER        container
ENV         USER=container HOME=/home/container
WORKDIR     /home/container

STOPSIGNAL SIGINT

COPY        --chown=container:container ./entrypoint.sh /entrypoint.sh
RUN         chmod +x /entrypoint.sh
ENTRYPOINT    ["/usr/bin/tini", "-g", "--"]
CMD         ["/entrypoint.sh"]
