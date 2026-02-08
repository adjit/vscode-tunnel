#!/data/data/com.termux/files/usr/bin/bash
# Termux:Widget shortcut - tap to start/stop VS Code tunnel
#
# To set up:
#   1. Install Termux:Widget from F-Droid
#   2. Copy this script:
#        mkdir -p ~/.shortcuts
#        cp widget-connect.sh ~/.shortcuts/VS-Code-Tunnel
#        chmod +x ~/.shortcuts/VS-Code-Tunnel
#   3. Add a Termux:Widget widget to your home screen
#   4. Edit TUNNEL_NAME below

# --- CONFIGURE THIS ---
TUNNEL_NAME="my-android"
# ----------------------

BIN_DIR="${PREFIX:-/data/data/com.termux/files/usr}/bin"
export PATH="$BIN_DIR:$PATH"

echo "=== VS Code Tunnel ==="

if vscode-tunnel status 2>&1 | grep -q "is running"; then
    echo "Tunnel is running. Stopping..."
    vscode-tunnel stop
    echo "Stopped."
else
    echo "Starting tunnel '$TUNNEL_NAME'..."
    termux-wake-lock 2>/dev/null || true
    vscode-tunnel start "$TUNNEL_NAME"
fi

echo ""
echo "Press Enter to close."
read -r
