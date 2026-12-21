ARG         MONGO_BASE=mongo:8-noble
FROM        --platform=$TARGETOS/$TARGETARCH ${MONGO_BASE}

LABEL       org.opencontainers.image.authors="gOOvER <info@goover.dev>" \
            org.opencontainers.image.description="MongoDB database image for Pelican Eggs" \
            org.opencontainers.image.source="https://github.com/pelican-eggs/yolks" \
            org.opencontainers.image.licenses=MIT

## Update base packages and install dependencies
ENV         DEBIAN_FRONTEND=noninteractive \
            GLIBC_TUNABLES=glibc.pthread.rseq=0
RUN         apt-get update \
            && apt-get upgrade -y \
            && apt-get install -y --no-install-recommends \
                ca-certificates \
                iproute2 \
                netcat-openbsd \
                procps \
                tini \
                tzdata \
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
