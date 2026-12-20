FROM    --platform=$TARGETOS/$TARGETARCH debian:trixie-slim

LABEL       org.opencontainers.image.authors="gOOvER <info@goover.dev>" \
            org.opencontainers.image.description="SteamCMD .NET image for Pelican Eggs" \
            org.opencontainers.image.source="https://github.com/pelican-eggs/yolks" \
            org.opencontainers.image.licenses=MIT

## Update base packages and install dependencies
ENV         DEBIAN_FRONTEND=noninteractive
RUN         dpkg --add-architecture i386 \
            && apt-get update \
            && apt-get upgrade -y \
            && apt-get install -y \
                apt-transport-https \
                curl \
                g++ \
                gcc \
                gdb \
                git \
                iproute2 \
                jq \
                mesa-utils \
                net-tools \
                netcat-traditional \
                psmisc \
                python3 \
                python3-dev \
                python3-pip \
                sqlite3 \
                tar \
                telnet \
                tini \
                tzdata \
                wget \
                xvfb \
                lib32gcc-s1 \
                lib32stdc++6 \
                lib32tinfo6 \
                lib32z1 \
                libasound2t64 \
                libatk1.0-0t64 \
                libc6 \
                libc6:i386 \
                libcurl3t64-gnutls:i386 \
                libcurl4-gnutls-dev:i386 \
                libcurl4t64 \
                libcurl4t64:i386 \
                libfontconfig1 \
                libgcc-s1 \
                libgdiplus \
                libncurses6:i386 \
                libnss3 \
                libpangocairo-1.0-0 \
                libsdl1.2debian \
                libsdl2-2.0-0:i386 \
                libssl-dev:i386 \
                libstdc++6 \
                libstdc++6:i386 \
                libtinfo6:i386 \
                libxcomposite1 \
                libxcursor1 \
                libxdamage1 \
                libxi6 \
                libxrandr2 \
                libxss1 \
                libxtst6 \
            && apt-get clean \
            && rm -rf /var/lib/apt/lists/* \
            && useradd -d /home/container -m container

RUN         wget https://packages.microsoft.com/config/debian/13/packages-microsoft-prod.deb -O packages-microsoft-prod.deb \
            && dpkg -i packages-microsoft-prod.deb \
            && rm packages-microsoft-prod.deb \
            && apt-get update \
            && apt-get install -y \
                aspnetcore-runtime-8.0 \
                aspnetcore-runtime-9.0 \
                aspnetcore-runtime-10.0 \
                aspnetcore-runtime-11.0 \
                dotnet-sdk-11.0 \
            && apt-get clean \
            && rm -rf /var/lib/apt/lists/*

## install rcon (download latest release from GitHub)
RUN         cd /tmp/ \
            && TAG=$(curl -sSL https://api.github.com/repos/gorcon/rcon-cli/releases/latest | jq -r ".tag_name // empty" || true) \
            && TAG="${TAG:-v0.10.3}" \
            && V="${TAG#v}" \
            && URL="https://github.com/gorcon/rcon-cli/releases/download/${TAG}/rcon-${V}-amd64_linux.tar.gz" \
            && echo "Downloading rcon from ${URL}" \
            && curl --fail -L "${URL}" -o rcon.tar.gz \
            && tar xzf rcon.tar.gz \
            && mv "rcon-${V}-amd64_linux/rcon" /usr/local/bin/ \
            && chmod +x /usr/local/bin/rcon \
            && ln -sf /usr/local/bin/rcon /usr/local/bin/rcon-cli \
            && rm -rf /tmp/*

USER    container
ENV     USER=container HOME=/home/container
WORKDIR /home/container

STOPSIGNAL SIGINT

COPY        --chown=container:container ../entrypoint.sh /entrypoint.sh
RUN         chmod +x /entrypoint.sh
ENTRYPOINT    ["/usr/bin/tini", "-g", "--"]
CMD         ["/entrypoint.sh"]
