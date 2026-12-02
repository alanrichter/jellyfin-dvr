# Stage 1: Compile comskip from source
FROM debian:trixie-slim AS comskip-builder

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      git ca-certificates build-essential autoconf automake libtool pkg-config \
      libargtable2-dev libavcodec-dev libavformat-dev libavutil-dev libswscale-dev && \
    GH_HOST="github.com" && \
    git clone --depth 1 "https://${GH_HOST}/erikkaashoek/Comskip.git" /tmp/comskip && \
    cd /tmp/comskip && \
    ./autogen.sh && \
    ./configure --bindir=/usr/local/bin && \
    make -j"$(nproc)" && \
    make install

# Stage 2: Build the final Jellyfin DVR image
FROM jellyfin/jellyfin:latest

COPY --from=comskip-builder /usr/local/bin/comskip /usr/local/bin/comskip

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      curl ca-certificates libargtable2-0 libavcodec61 libavformat61 libavutil59 libswscale8 && \
    RAW_HOST="raw"".githubusercontent.com" && \
    curl -fsSL "https://${RAW_HOST}/BrettSheleski/comchap/master/comcut" -o /usr/local/bin/comcut && \
    curl -fsSL "https://${RAW_HOST}/BrettSheleski/comchap/master/comchap" -o /usr/local/bin/comchap && \
    chmod +x /usr/local/bin/comcut /usr/local/bin/comchap && \
    ln -sf /usr/lib/jellyfin-ffmpeg/ffmpeg /usr/local/bin/ffmpeg && \
    ln -sf /usr/lib/jellyfin-ffmpeg/ffprobe /usr/local/bin/ffprobe && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
