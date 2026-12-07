#!/bin/sh
# Certimate Home Assistant Add-on 启动脚本
# 数据目录：/data/pb_data（HA 会持久化 /data）
set -e

OPTIONS_FILE=/data/options.json
DATA_DIR=/data/pb_data

mkdir -p "$DATA_DIR"

LOG_LEVEL="info"
if [ -f "$OPTIONS_FILE" ] && command -v jq >/dev/null 2>&1; then
    LEVEL=$(jq -r '.log_level // "info"' "$OPTIONS_FILE" 2>/dev/null || echo "info")
    case "$LEVEL" in
        debug|info|warning|error) LOG_LEVEL="$LEVEL" ;;
    esac
fi

echo "[certimate-addon] Starting Certimate (data: $DATA_DIR, log level: $LOG_LEVEL)"

# PocketBase serve 参数：--http 监听地址，--dir 数据目录
exec /usr/bin/certimate serve --http 0.0.0.0:8090 --dir "$DATA_DIR"
