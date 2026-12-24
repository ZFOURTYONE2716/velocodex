#!/bin/sh
# Velocodex installer for Linux x64 / Linux ARM64.
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/ZFOURTYONE2716/velocodex/main/install.sh | sh
# Options:
#   --prefix DIR   install directory (default: $HOME/.local/bin)
#   --version TAG  release tag (default: latest)
set -eu

REPO="${VELOCODEX_REPO:-ZFOURTYONE2716/velocodex}"
PREFIX="${HOME:?}/.local/bin"
VERSION="latest"

while [ "$#" -gt 0 ]; do
  case "$1" in
    --prefix) PREFIX="$2"; shift 2 ;;
    --prefix=*) PREFIX="${1#*=}"; shift ;;
    --version) VERSION="$2"; shift 2 ;;
    --version=*) VERSION="${1#*=}"; shift ;;
    -h|--help)
      echo "Usage: install.sh [--prefix DIR] [--version TAG]"
      exit 0
      ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
done

case "$(uname -s)" in
  Linux) ;;
  *) echo "Unsupported OS: $(uname -s) (use install.ps1 for Windows)" >&2; exit 1 ;;
esac
case "$(uname -m)" in
  x86_64|amd64) ASSET="velocodex-linux-x64" ;;
  aarch64|arm64) ASSET="velocodex-linux-arm64" ;;
  *) echo "Unsupported architecture: $(uname -m)" >&2; exit 1 ;;
esac

if [ "$VERSION" = "latest" ]; then
  URL="https://github.com/$REPO/releases/latest/download/$ASSET"
else
  URL="https://github.com/$REPO/releases/download/$VERSION/$ASSET"
fi

mkdir -p "$PREFIX"
TMP="$PREFIX/.velocodex.download.$$"
trap 'rm -f "$TMP"' EXIT INT TERM

echo "Downloading Velocodex ($ASSET)..."
if command -v curl >/dev/null 2>&1; then
  curl -fL --retry 3 "$URL" -o "$TMP"
elif command -v wget >/dev/null 2>&1; then
  wget -O "$TMP" "$URL"
else
  echo "curl or wget is required." >&2; exit 1
fi
chmod +x "$TMP"
mv "$TMP" "$PREFIX/velocodex"
trap - EXIT INT TERM

BIN="$PREFIX/velocodex"
echo "Installed: $BIN"
"$BIN" --version || true

case ":$PATH:" in
  *":$PREFIX:"*) ;;
  *)
    echo
    echo "Add Velocodex to your PATH:"
    echo "export PATH=\"$PREFIX:\$PATH\""
    echo
    echo "For bash/zsh, add to ~/.profile or ~/.zshrc:"
    echo "echo 'export PATH=\"$PREFIX:\$PATH\"' >> ~/.profile"
    ;;
esac