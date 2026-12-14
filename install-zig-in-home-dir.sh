#!/usr/bin/env bash
# Install Zig 0.17.0 (x86_64 Linux)

# exec zsh
# zig version

set -euo pipefail
umask 077

NAME='zig-x86_64-linux-0.17.0'
URL="https://ziglang.org/download/0.17.0/$NAME.tar.xz"
DEST="$HOME/.local/opt"
BIN="$HOME/.local/bin"

if [ -e "$DEST/$NAME" ] || [ -e "$BIN/zig" ] || [ -L "$BIN/zig" ]; then
    echo "Already present: $DEST/$NAME or $BIN/zig. Nothing changed." >&2
    exit 1
fi

TMP="$(mktemp -d)"
trap 'rm -rf -- "$TMP"' EXIT

echo "Downloading $NAME ..."
curl --proto '=https' --proto-redir '=https' --tlsv1.2 -fL \
    -o "$TMP/$NAME.tar.xz" "$URL"

mkdir -p "$DEST" "$BIN"
tar -xJf "$TMP/$NAME.tar.xz" -C "$DEST"
ln -s "$DEST/$NAME/zig" "$BIN/zig"

echo "Installed Zig $("$BIN/zig" version)"