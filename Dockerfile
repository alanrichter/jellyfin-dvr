FROM jellyfin/jellyfin:latest

# Enable Debian's 'contrib' repo so comskip is available, then install comskip + comcut/comchap
RUN sed -i 's/Components: main/Components: main contrib non-free/g' /etc/apt/sources.list.d/*.sources 2>/dev/null || true && \
    sed -i 's/ main$/ main contrib non-free/g' /etc/apt/sources.list 2>/dev/null || true && \
    apt-get update && \
    apt-get install -y --no-install-recommends comskip curl ca-certificates && \
    curl -fsSL https://githubusercontent.com -o /usr/local/bin/comcut && \
    curl -fsSL https://githubusercontent.com -o /usr/local/bin/comchap && \
    chmod +x /usr/local/bin/comcut /usr/local/bin/comchap && \
    ln -sf /usr/lib/jellyfin-ffmpeg/ffmpeg /usr/local/bin/ffmpeg && \
    ln -sf /usr/lib/jellyfin-ffmpeg/ffprobe /usr/local/bin/ffprobe && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
