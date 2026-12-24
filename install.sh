#!/bin/sh
# Velocodex installer for Linux x64 / ARM64 and Windows x64 (Git Bash / MSYS).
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

OS_NAME="$(uname -s)"
ARCH="$(uname -m)"
BIN_NAME="velocodex"

case "$OS_NAME" in
  Linux*)
    case "$ARCH" in
      x86_64|amd64) ASSET="velocodex-linux-x64" ;;
      aarch64|arm64) ASSET="velocodex-linux-arm64" ;;
      *) echo "Unsupported Linux architecture: $ARCH" >&2; exit 1 ;;
    esac
    ;;
  MINGW*|MSYS*|CYGWIN*)
    case "$ARCH" in
      x86_64|amd64) ASSET="velocodex-windows-x64.exe" ;;
      *) echo "Unsupported Windows architecture: $ARCH" >&2; exit 1 ;;
    esac
    BIN_NAME="velocodex.exe"
    ;;
  *)
    echo "Unsupported OS: $OS_NAME" >&2
    exit 1
    ;;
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
mv "$TMP" "$PREFIX/$BIN_NAME"
trap - EXIT INT TERM

BIN="$PREFIX/$BIN_NAME"
echo "Installed: $BIN"
"$BIN" --version || true

# On Windows (Git Bash/MSYS), add the install directory to the Windows user PATH.
if [ "$BIN_NAME" = "velocodex.exe" ] && command -v powershell.exe >/dev/null 2>&1; then
  WIN_PREFIX="$(cygpath -w "$PREFIX" 2>/dev/null || printf '%s' "$PREFIX")"
  powershell.exe -NoProfile -Command "\$p=[Environment]::GetEnvironmentVariable('Path','User'); if ((\$p -split ';') -notcontains '$WIN_PREFIX') { [Environment]::SetEnvironmentVariable('Path', (\$p.TrimEnd(';') + ';' + '$WIN_PREFIX'), 'User') }" >/dev/null 2>&1 || true
  echo "Added $PREFIX to your Windows user PATH. Restart your terminal."
else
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
fi