FROM        --platform=$TARGETOS/$TARGETARCH ghcr.io/pelican-eggs/yolks:debian

LABEL       org.opencontainers.image.authors="gOOvER <info@goover.dev>" \
            org.opencontainers.image.description="Mono runtime image for Pelican Eggs" \
            org.opencontainers.image.source="https://github.com/pelican-eggs/yolks" \
            org.opencontainers.image.licenses=MIT

## Update base packages and install dependencies
ENV         DEBIAN_FRONTEND=noninteractive
RUN         apt-get update \
            && apt-get upgrade -y \
            && apt-get install -y \
                dirmngr \
                fontconfig \
                mono-complete \
            && if [ "$(uname -m)" = "x86_64" ]; then \
                dpkg --add-architecture i386 \
                && apt-get update \
                && apt-get install -y \
                    lib32gcc-s1 \
                    libsdl2-2.0-0:i386; \
            fi \
            && apt-get clean \
            && rm -rf /var/lib/apt/lists/*

USER        container
ENV         USER=container HOME=/home/container
WORKDIR     /home/container

COPY        ./entrypoint.sh /entrypoint.sh
CMD         [ "/bin/bash", "/entrypoint.sh" ]
