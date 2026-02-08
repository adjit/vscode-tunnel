#!/data/data/com.termux/files/usr/bin/bash
# One-line installer for vscode-tunnel on Termux
# Usage: curl -fsSL <raw-url>/setup.sh | bash

set -euo pipefail

REPO_URL="https://github.com/adjit/vscode-tunnel"
SCRIPT_NAME="vscode-tunnel"
BIN_DIR="${PREFIX:-/data/data/com.termux/files/usr}/bin"

info() { printf '\033[1;32m[INFO]\033[0m %s\n' "$*"; }
err()  { printf '\033[1;31m[ERROR]\033[0m %s\n' "$*" >&2; exit 1; }

# Check we are running inside Termux
if [ -z "${PREFIX:-}" ] && [ ! -d "/data/data/com.termux" ]; then
    err "This script must be run inside Termux on Android."
fi

info "Installing vscode-tunnel..."

# Install git if needed
if ! command -v git >/dev/null 2>&1; then
    info "Installing git..."
    pkg install -y git
fi

# Clone or update repo
CLONE_DIR="$HOME/.vscode-tunnel-src"
if [ -d "$CLONE_DIR/.git" ]; then
    info "Updating existing installation..."
    git -C "$CLONE_DIR" pull --ff-only origin main || true
else
    info "Cloning repository..."
    git clone "$REPO_URL" "$CLONE_DIR"
fi

# Install the script
info "Installing $SCRIPT_NAME to $BIN_DIR..."
cp "$CLONE_DIR/$SCRIPT_NAME" "$BIN_DIR/$SCRIPT_NAME"
chmod +x "$BIN_DIR/$SCRIPT_NAME"

info "Installation complete!"
info ""
info "Next steps:"
info "  1. Install the VS Code CLI:  vscode-tunnel install"
info "  2. Start a tunnel:           vscode-tunnel connect my-phone"
info ""
info "Run 'vscode-tunnel help' for all available commands."
