#!/bin/bash
# muse2api-proto 启动脚本：把本地 .deps 注入 PYTHONPATH，用系统 python3 起 uvicorn
set -e
DIR="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
cd "$DIR"
export PYTHONPATH="$DIR/.deps:$DIR"
if [ -f .env ]; then
  export $(grep -v '^#' .env | grep -v '^$' | xargs)
fi
exec python3 -m uvicorn app.main:app --host "${HOST:-0.0.0.0}" --port "${PORT:-18610}"
