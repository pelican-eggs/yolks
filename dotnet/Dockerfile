FROM        --platform=$TARGETOS/$TARGETARCH ghcr.io/pelican-eggs/yolks:debian

LABEL       org.opencontainers.image.authors="gOOvER <info@goover.dev>" \
            org.opencontainers.image.description=".NET runtime and SDK image for Pelican Eggs" \
            org.opencontainers.image.source="https://github.com/pelican-eggs/yolks" \
            org.opencontainers.image.licenses=MIT

ARG         DOTNET_CHANNEL=11.0

## Update base packages and install dependencies
ENV         DEBIAN_FRONTEND=noninteractive
RUN         apt-get update \
            && apt-get upgrade -y \
            && apt-get install -y \
                apt-transport-https \
                curl \
                iproute2 \
                tini \
                wget \
                libgdiplus \
            && wget -q https://dot.net/v1/dotnet-install.sh -O /tmp/dotnet-install.sh \
            && chmod +x /tmp/dotnet-install.sh \
            && /tmp/dotnet-install.sh -i /usr/share/dotnet -c "${DOTNET_CHANNEL}" \
            && ln -s /usr/share/dotnet/dotnet /usr/bin/dotnet \
            && rm -f /tmp/dotnet-install.sh \
            && apt-get clean \
            && rm -rf /var/lib/apt/lists/*

ENV         DOTNET_ROOT=/usr/share/dotnet

USER        container
ENV         USER=container HOME=/home/container
WORKDIR     /home/container

STOPSIGNAL  SIGINT

COPY        --chown=container:container ./entrypoint.sh /entrypoint.sh
RUN         chmod +x /entrypoint.sh
ENTRYPOINT  ["/usr/bin/tini", "-g", "--"]
CMD         ["/entrypoint.sh"]
