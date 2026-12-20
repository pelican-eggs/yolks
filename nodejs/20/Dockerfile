FROM        --platform=$TARGETOS/$TARGETARCH node:20-trixie-slim

LABEL       org.opencontainers.image.authors="Michael Parker <parker@pelican.dev>" \
            org.opencontainers.image.description="Node.js 20 image for Pelican Eggs" \
            org.opencontainers.image.source="https://github.com/pelican-eggs/yolks" \
            org.opencontainers.image.licenses=MIT

# add container user and set stop signal
RUN         useradd -m -d /home/container container
STOPSIGNAL  SIGINT

## Update base packages and install dependencies
ENV         DEBIAN_FRONTEND=noninteractive
RUN         apt-get update \
            && apt-get upgrade -y \
            && apt-get install -y \
                build-essential \
                ca-certificates \
                curl \
                dnsutils \
                ffmpeg \
                git \
                iproute2 \
                iputils-ping \
                python3 \
                python3-dev \
                sqlite3 \
                tar \
                tini \
                tzdata \
                zip \
                libnss3 \
                libsqlite3-dev \
                libtool \
            && apt-get clean \
            && rm -rf /var/lib/apt/lists/*

RUN         npm install --global npm@11.18.0 typescript ts-node @types/node tsx

# install pnpm
RUN         npm install -g corepack
RUN         corepack enable
RUN         corepack prepare pnpm@latest --activate

USER        container
ENV         USER=container HOME=/home/container
WORKDIR     /home/container

COPY        --chown=container:container ./../entrypoint.sh /entrypoint.sh
RUN         chmod +x /entrypoint.sh
ENTRYPOINT    ["/usr/bin/tini", "-g", "--"]
CMD         ["/entrypoint.sh"]