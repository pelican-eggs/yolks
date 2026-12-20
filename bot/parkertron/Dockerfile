FROM    --platform=$TARGETOS/$TARGETARCH debian:trixie

LABEL       org.opencontainers.image.authors="Michael Parker <parker@pelican.dev>" \
            org.opencontainers.image.description="Parkertron bot image for Pelican Eggs" \
            org.opencontainers.image.source="https://github.com/pelican-eggs/yolks" \
            org.opencontainers.image.licenses=MIT

## Update base packages and install dependencies
ENV         DEBIAN_FRONTEND=noninteractive
RUN         apt-get update \
            && apt-get upgrade -y \
            && apt-get install -y \
                ca-certificates \
                iproute2 \
                tesseract-ocr-eng \
                libtesseract-dev \
            && apt-get clean \
            && rm -rf /var/lib/apt/lists/* \
            && useradd -m -d /home/container container

USER    container
ENV     USER=container HOME=/home/container
WORKDIR /home/container

COPY    ./entrypoint.sh /entrypoint.sh
CMD     ["/bin/bash", "/entrypoint.sh"]
