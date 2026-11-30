#!/usr/bin/env bash

set -euo pipefail


if [ $# -lt 1 ]; then
    echo -e "\033[31m错误：请传入远程客户端地址 \033[0m"
    echo -e "用法：bash $0 user@0.0.0.0:/home/user"
    echo -e "用法：bash $0 user@0.0.0.0:/home/user <port>"
    exit 1
fi

SERVER=$1
SCP_ARGS=(-r)
SERVER_DESCRIPTION=$SERVER
if [ $# -gt 1 ]; then
  SCP_ARGS+=(-P "$2")
  SERVER_DESCRIPTION+=" on port $2"
fi

SCRIPT_PATH=$(cd "$(dirname "$0")" && pwd -P)/$(basename "$0")
BASE_ROOT=$(dirname "$SCRIPT_PATH")
echo -e "-> Install config to server ${SERVER_DESCRIPTION}"
echo -e "$BASE_ROOT"

CONFIG_ITEMS=("pip" "tmux" "uv")
DEST_DIR="$SERVER/.config"
for item in "${CONFIG_ITEMS[@]}"; do
  source_path="$BASE_ROOT/config/$item"
  link_path="$DEST_DIR/$item"
  scp "${SCP_ARGS[@]}" "${source_path}" "${link_path}"
done


CONFIG_ITEMS=(".bashrc" ".condarc" ".vimrc")
DEST_DIR="$SERVER"
for item in "${CONFIG_ITEMS[@]}"; do
  source_path="$BASE_ROOT/home/$item"
  link_path="$DEST_DIR/$item"
  scp "${SCP_ARGS[@]}" "${source_path}" "${link_path}"
done
