#!/bin/sh
set -e

UUID="${UUID:-6f1e2d3c-4b5a-6978-8c9d-0e1f2a3b4c5d}"
WS_PATH="${WS_PATH:-vless}"
PORT="${PORT:-10000}"

echo "Starting Xray VLESS+WS on 0.0.0.0:${PORT}, path=/${WS_PATH}"
echo "UUID=${UUID}"

sed -e "s/__UUID__/${UUID}/g" \
    -e "s/__WS_PATH__/${WS_PATH}/g" \
    -e "s/__PORT__/${PORT}/g" \
    /etc/xray/config.tpl.json > /etc/xray/config.json

exec /usr/local/bin/xray run -c /etc/xray/config.json
