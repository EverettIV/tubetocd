FROM node:22-alpine

WORKDIR /app

# Pin yt-dlp + PO-token plugin so layer cache cannot keep stale tooling.
# Bump versions when YouTube breaks extraction.
ARG YT_DLP_VERSION=2026.11.23
ARG BGUTIL_POT_PLUGIN_VERSION=2.0.2

# Native module build tools + yt-dlp/ffmpeg for YouTube downloads
RUN apk add --no-cache python3 py3-pip make g++ ffmpeg curl ca-certificates \
  && pip3 install --break-system-packages --no-cache-dir \
    "yt-dlp==${YT_DLP_VERSION}" \
    "bgutil-ytdlp-pot-provider==${BGUTIL_POT_PLUGIN_VERSION}" \
  && yt-dlp --version | grep -F "${YT_DLP_VERSION}"

# Node is already in this image — yt-dlp uses it for YouTube JS challenges.
ENV YT_DLP_JS_RUNTIMES=node
ENV YT_DLP_REMOTE_COMPONENTS=ejs:github

COPY package*.json ./
RUN npm ci --omit=dev

COPY . .

RUN mkdir -p /app/data /app/downloads

ENV NODE_ENV=production
ENV PORT=3025
ENV DATABASE_PATH=/app/data/database.sqlite

EXPOSE 3025

RUN chmod +x /app/docker-entrypoint.sh

CMD ["/app/docker-entrypoint.sh"]
