#!/data/data/com.termux/files/usr/bin/bash
# Auto-start VS Code tunnel on Termux boot
#
# To enable auto-start:
#   1. Install Termux:Boot from F-Droid
#   2. Run: vscode-tunnel install (if not already done)
#   3. Copy this script:
#        mkdir -p ~/.termux/boot
#        cp boot-start.sh ~/.termux/boot/vscode-tunnel-boot
#        chmod +x ~/.termux/boot/vscode-tunnel-boot
#   4. Edit TUNNEL_NAME below
#   5. Open Termux:Boot once so Android registers it

# --- CONFIGURE THIS ---
TUNNEL_NAME="my-android"
# ----------------------

# Acquire a wake lock so Android doesn't kill the process
termux-wake-lock 2>/dev/null || true

# Start the tunnel in the background
exec vscode-tunnel start "$TUNNEL_NAME"
