ARG         PYTHON_BASE=python:3.15-slim-trixie
FROM        --platform=$TARGETOS/$TARGETARCH ${PYTHON_BASE}

LABEL       org.opencontainers.image.authors="Michael Parker <parker@pelican.dev>" \
            org.opencontainers.image.description="Python runtime image for Pelican Eggs" \
            org.opencontainers.image.source="https://github.com/pelican-eggs/yolks" \
            org.opencontainers.image.licenses=MIT

## Update base packages and install dependencies
ENV         DEBIAN_FRONTEND=noninteractive
RUN         apt-get update \
            && apt-get upgrade -y \
            && apt-get install -y \
                ca-certificates \
                curl \
                dnsutils \
                ffmpeg \
                g++ \
                gcc \
                git \
                iproute2 \
                procps \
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
