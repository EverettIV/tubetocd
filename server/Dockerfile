FROM node:22-alpine

WORKDIR /app

# Pin yt-dlp release so Docker layer cache cannot keep an outdated binary when
# /releases/latest moves forward. Bump YT_DLP_VERSION when YouTube breaks extraction.
ARG YT_DLP_VERSION=2026.11.23

# Native module build tools + yt-dlp/ffmpeg for YouTube downloads
RUN apk add --no-cache python3 make g++ ffmpeg curl ca-certificates \
  && curl -fsSL "https://github.com/yt-dlp/yt-dlp/releases/download/${YT_DLP_VERSION}/yt-dlp" \
    -o /usr/local/bin/yt-dlp \
  && chmod a+rx /usr/local/bin/yt-dlp \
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

CMD ["node", "index.js"]
