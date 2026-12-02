FROM jellyfin/jellyfin:latest

# Install comskip and curl/ca-certificates to fetch comcut/comchap
RUN apt-get update && \
    apt-get install -y --no-install-recommends comskip curl ca-certificates && \
    curl -fsSL https://githubusercontent.com -o /usr/local/bin/comcut && \
    curl -fsSL https://githubusercontent.com -o /usr/local/bin/comchap && \
    chmod +x /usr/local/bin/comcut /usr/local/bin/comchap && \
    ln -sf /usr/lib/jellyfin-ffmpeg/ffmpeg /usr/local/bin/ffmpeg && \
    ln -sf /usr/lib/jellyfin-ffmpeg/ffprobe /usr/local/bin/ffprobe && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
