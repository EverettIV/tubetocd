#!/bin/sh
set -e
# Optional read-only Netscape cookies mounted at /run/secrets/youtube-cookies.txt
if [ -f /run/secrets/youtube-cookies.txt ]; then
  cp /run/secrets/youtube-cookies.txt /tmp/youtube-cookies.txt
  chmod 600 /tmp/youtube-cookies.txt
fi
exec node index.js