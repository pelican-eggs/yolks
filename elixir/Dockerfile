ARG         ELIXIR_BASE=elixir:slim
FROM        --platform=$TARGETOS/$TARGETARCH ${ELIXIR_BASE}

LABEL       org.opencontainers.image.authors="MrAvox <mravox@proton.me>" \
            org.opencontainers.image.description="Elixir runtime image for Pelican Eggs" \
            org.opencontainers.image.source="https://github.com/pelican-eggs/yolks" \
            org.opencontainers.image.licenses=MIT

## Update base packages and install dependencies
ENV         DEBIAN_FRONTEND=noninteractive
RUN         apt-get update \
            && apt-get upgrade -y \
            && apt-get install -y \
                curl \
                dnsutils \
                ffmpeg \
                git \
                iproute2 \
                tini \
            && apt-get clean \
            && rm -rf /var/lib/apt/lists/* \
            && useradd -m -d /home/container container

USER        container
ENV         USER=container HOME=/home/container
WORKDIR     /home/container

STOPSIGNAL  SIGINT

COPY        --chown=container:container ./entrypoint.sh /entrypoint.sh
RUN         chmod +x /entrypoint.sh
ENTRYPOINT  ["/usr/bin/tini", "-g", "--"]
CMD         ["/entrypoint.sh"]
