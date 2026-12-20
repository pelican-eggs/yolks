FROM        --platform=$TARGETOS/$TARGETARCH debian:trixie-slim

LABEL       org.opencontainers.image.authors="QuintenQVD <josdekurk@gmail.com>" \
            org.opencontainers.image.description="SA-MP dedicated server image for Pelican Eggs" \
            org.opencontainers.image.source="https://github.com/pelican-eggs/yolks" \
            org.opencontainers.image.licenses=MIT

## Update base packages and install dependencies
ENV         DEBIAN_FRONTEND=noninteractive
RUN         dpkg --add-architecture i386 \
            && apt-get update \
            && apt-get upgrade -y \
            && apt-get install -y \
                ca-certificates \
                curl \
                dirmngr \
                dnsutils \
                fontconfig \
                iproute2 \
                openssl \
                tar \
                tini \
                tzdata \
                wget \
                zip \
                zlib1g:i386 \
                lib32stdc++6 \
                libatomic1:i386 \
                libicu-dev:i386 \
                libstdc++6 \
                libtbb-dev:i386 \
                libtbb12:i386 \
            && apt-get clean \
            && rm -rf /var/lib/apt/lists/* \
            && useradd -d /home/container -m container

RUN         mkdir -p /run/systemd && echo 'docker' > /run/systemd/container

            # Temp fix for things that still need libssl1.1 32 bit
            # + libmysqlclient.so.18 (32 bit) for the pBlueG MySQL plugin (mysql.so R39-R41, non-static build)
RUN         if [ "$(uname -m)" = "x86_64" ]; then \
                wget http://archive.ubuntu.com/ubuntu/pool/main/o/openssl/libssl1.1_1.1.0g-2ubuntu4_i386.deb && \
                dpkg -i libssl1.1_1.1.0g-2ubuntu4_i386.deb && \
                rm libssl1.1_1.1.0g-2ubuntu4_i386.deb && \
                wget -q http://archive.ubuntu.com/ubuntu/pool/main/m/mysql-5.5/libmysqlclient18_5.5.62-0ubuntu0.14.04.1_i386.deb -O /tmp/libmysqlclient18.deb && \
                dpkg-deb -x /tmp/libmysqlclient18.deb /tmp/libmysqlclient18 && \
                cp -a /tmp/libmysqlclient18/usr/lib/i386-linux-gnu/libmysqlclient.so.18* /usr/lib/i386-linux-gnu/ && \
                ldconfig && \
                rm -rf /tmp/libmysqlclient18 /tmp/libmysqlclient18.deb; \
            fi
			
USER        container
ENV         USER=container HOME=/home/container
WORKDIR     /home/container

STOPSIGNAL SIGINT

COPY        --chown=container:container ./entrypoint.sh /entrypoint.sh
RUN         chmod +x /entrypoint.sh
ENTRYPOINT    ["/usr/bin/tini", "-g", "--"]
CMD         ["/entrypoint.sh"]
