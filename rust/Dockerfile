ARG         RUST_BASE=rust:slim-trixie
FROM        --platform=$TARGETOS/$TARGETARCH ${RUST_BASE}

LABEL       org.opencontainers.image.authors="Ethan Coward <ethan.coward@icloud.com>" \
            org.opencontainers.image.description="Rust runtime image for Pelican Eggs" \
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
                pkg-config \
                tini \
            && apt-get clean \
            && rm -rf /var/lib/apt/lists/* \
            && useradd -m -d /home/container container

USER        container
ENV         USER=container HOME=/home/container CARGO_HOME=/home/container/.cargo
WORKDIR     /home/container

STOPSIGNAL  SIGINT

COPY        --chown=container:container ./entrypoint.sh /entrypoint.sh
RUN         chmod +x /entrypoint.sh
ENTRYPOINT  ["/usr/bin/tini", "-g", "--"]
CMD         ["/entrypoint.sh"]
