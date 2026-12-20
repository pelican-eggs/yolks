ARG         POSTGRES_VERSION=18
ARG         POSTGRES_BASE=postgres:${POSTGRES_VERSION}-trixie
FROM        --platform=$TARGETOS/$TARGETARCH ${POSTGRES_BASE}

LABEL       org.opencontainers.image.authors="gOOvER <info@goover.dev>" \
            org.opencontainers.image.description="PostgreSQL database image for Pelican Eggs" \
            org.opencontainers.image.source="https://github.com/pelican-eggs/yolks" \
            org.opencontainers.image.licenses=MIT

## Update base packages and install dependencies
ENV         DEBIAN_FRONTEND=noninteractive
RUN         apt-get update \
            && apt-get upgrade -y \
            && apt-get install -y --no-install-recommends \
                ca-certificates \
                iproute2 \
                netcat-openbsd \
                tini \
                tzdata \
            && (apt-get install -y --no-install-recommends postgresql-${POSTGRES_VERSION}-postgis-3 || apt-get install -y --no-install-recommends postgresql-17-postgis-3 || true) \
            && apt-get clean \
            && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

## Setup user and working directory
RUN         useradd -m -d /home/container -s /bin/bash container
USER        container
ENV         USER=container HOME=/home/container
WORKDIR     /home/container

STOPSIGNAL  SIGINT

COPY        --chown=container:container ./entrypoint.sh /entrypoint.sh
RUN         chmod +x /entrypoint.sh
ENTRYPOINT  ["/usr/bin/tini", "-g", "--"]
CMD         ["/entrypoint.sh"]
