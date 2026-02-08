# vscode-tunnel for Termux

Run VS Code tunnels on your Android device using [Termux](https://termux.dev). Connect to your phone or tablet from any browser via [vscode.dev](https://vscode.dev) or the VS Code desktop app.

## Prerequisites

- An Android device (ARM64 recommended; ARMv7 and x86_64 also supported)
- [Termux](https://f-droid.org/en/packages/com.termux/) installed from **F-Droid** (the Google Play version is outdated and unsupported)
- A Microsoft account (used for tunnel authentication)

> **Important:** Install Termux from [F-Droid](https://f-droid.org/en/packages/com.termux/), not Google Play. The Play Store version is deprecated and will not work correctly.

## Quick Start

### Option 1: One-line install

Open Termux and run:

```bash
curl -fsSL https://raw.githubusercontent.com/adjit/vscode-tunnel/main/setup.sh | bash
```

Then install the VS Code CLI and connect:

```bash
vscode-tunnel install
vscode-tunnel connect my-android
```

### Option 2: Manual install

```bash
# Clone the repo
git clone https://github.com/adjit/vscode-tunnel.git
cd vscode-tunnel

# Copy the script to your PATH
cp vscode-tunnel $PREFIX/bin/vscode-tunnel
chmod +x $PREFIX/bin/vscode-tunnel

# Install the VS Code CLI
vscode-tunnel install

# Start a tunnel
vscode-tunnel connect my-android
```

## Authentication

The first time you run `vscode-tunnel connect`, the VS Code CLI will prompt you to authenticate with Microsoft:

1. A URL and a device code will be displayed in the terminal
2. Open the URL on any device (phone browser works fine)
3. Log in with your Microsoft account and enter the device code
4. Return to Termux - the tunnel will start automatically

Your authentication persists across sessions. You only need to do this once.

## Usage

```
vscode-tunnel <command> [arguments]
```

### Commands

| Command | Description |
|---------|-------------|
| `install` | Download and install the VS Code CLI binary |
| `connect <name>` | Start a tunnel in the **foreground** (interactive, Ctrl+C to stop) |
| `start <name>` | Start a tunnel in the **background** (daemon mode) |
| `stop` | Stop the background tunnel |
| `status` | Show whether a tunnel is running and CLI install status |
| `logs [lines]` | Show recent log output (default: 50 lines) |
| `update` | Update the VS Code CLI to the latest version |
| `uninstall` | Remove the VS Code CLI and all tunnel data |
| `help` | Show help message |

### Examples

```bash
# Install the CLI
vscode-tunnel install

# Interactive tunnel (stays in foreground)
vscode-tunnel connect my-phone

# Background tunnel (runs as a daemon)
vscode-tunnel start my-phone
vscode-tunnel status
vscode-tunnel logs
vscode-tunnel stop

# Update to latest VS Code CLI
vscode-tunnel update
```

## Connecting to Your Tunnel

Once the tunnel is running, connect from any device:

### From a browser

1. Go to [https://vscode.dev](https://vscode.dev)
2. Open the Command Palette (F1 or Ctrl+Shift+P)
3. Type **"Remote Tunnels: Connect to Tunnel"**
4. Sign in with the same Microsoft account
5. Select your tunnel name (e.g., `my-android`)

### From VS Code desktop

1. Install the [Remote - Tunnels](https://marketplace.visualstudio.com/items?itemName=ms-vscode.remote-server) extension
2. Open the Command Palette (Ctrl+Shift+P)
3. Type **"Remote Tunnels: Connect to Tunnel"**
4. Sign in with Microsoft and select your tunnel

## Auto-Start on Boot

To automatically start the tunnel when your Android device boots:

### 1. Install Termux:Boot

Download [Termux:Boot](https://f-droid.org/en/packages/com.termux.boot/) from F-Droid.

### 2. Set up the boot script

```bash
# Create the boot directory
mkdir -p ~/.termux/boot

# Copy the boot script
cp boot-start.sh ~/.termux/boot/vscode-tunnel-boot
chmod +x ~/.termux/boot/vscode-tunnel-boot
```

### 3. Edit the tunnel name

Open the boot script and change `TUNNEL_NAME` to your desired name:

```bash
nano ~/.termux/boot/vscode-tunnel-boot
# Change TUNNEL_NAME="my-android" to your preferred name
```

### 4. Activate Termux:Boot

Open the **Termux:Boot** app once so Android registers it as a boot receiver. You don't need to do anything inside it.

### 5. Test

Reboot your device. The tunnel should start automatically. Verify with:

```bash
vscode-tunnel status
```

## Home Screen Widget

Add a one-tap toggle widget to your Android home screen:

### 1. Install Termux:Widget

Download [Termux:Widget](https://f-droid.org/en/packages/com.termux.widget/) from F-Droid.

### 2. Set up the shortcut

```bash
# Create the shortcuts directory
mkdir -p ~/.shortcuts

# Copy the widget script
cp widget-connect.sh ~/.shortcuts/VS-Code-Tunnel
chmod +x ~/.shortcuts/VS-Code-Tunnel
```

### 3. Edit the tunnel name

```bash
nano ~/.shortcuts/VS-Code-Tunnel
# Change TUNNEL_NAME="my-android" to your preferred name
```

### 4. Add the widget

1. Long-press on your home screen
2. Select **Widgets**
3. Find **Termux:Widget**
4. Place it on your home screen
5. Tap **VS-Code-Tunnel** to toggle the tunnel on/off

## Battery Optimization

Android aggressively kills background processes. To keep your tunnel alive:

### Disable battery optimization for Termux

1. Go to **Settings > Apps > Termux**
2. Tap **Battery**
3. Select **Unrestricted** (or disable battery optimization)

### Acquire a wake lock

Run this in Termux before starting a background tunnel:

```bash
termux-wake-lock
```

Or install `Termux:API` from F-Droid for the `termux-wake-lock` command:

```bash
pkg install termux-api
```

The boot script and widget script already call `termux-wake-lock` automatically.

## Troubleshooting

### "Unsupported architecture" error

Check your device architecture:

```bash
uname -m
```

Supported architectures: `aarch64` (ARM64), `armv7l`/`armv8l` (ARM 32-bit), `x86_64`.

### Download fails

- Check your internet connection: `curl -I https://code.visualstudio.com`
- If behind a corporate proxy, configure it in Termux: `export https_proxy=http://proxy:port`

### Tunnel disconnects after a while

- Disable battery optimization for Termux (see above)
- Use `termux-wake-lock` to prevent Android from sleeping
- Use the background daemon mode (`vscode-tunnel start`) instead of foreground

### "Permission denied" errors

Ensure the scripts are executable:

```bash
chmod +x $PREFIX/bin/vscode-tunnel
```

### Authentication expired

Re-authenticate by running:

```bash
vscode-tunnel connect my-phone
```

Follow the Microsoft device code flow again.

### Tunnel name already in use

Each tunnel name must be unique across your Microsoft account. Use a different name:

```bash
vscode-tunnel connect my-other-device
```

## Uninstalling

```bash
# Remove the VS Code CLI and tunnel data
vscode-tunnel uninstall

# Remove the vscode-tunnel script itself
rm $PREFIX/bin/vscode-tunnel

# Remove boot and widget scripts (if installed)
rm -f ~/.termux/boot/vscode-tunnel-boot
rm -f ~/.shortcuts/VS-Code-Tunnel

# Remove the source clone (if installed via setup.sh)
rm -rf ~/.vscode-tunnel-src
```

## How It Works

This package is a thin wrapper around the official [VS Code CLI](https://code.visualstudio.com/docs/editor/command-line). It:

1. Detects your device's CPU architecture
2. Downloads the correct VS Code CLI binary from Microsoft
3. Manages the tunnel lifecycle (start, stop, background daemon)
4. Integrates with Termux:Boot for auto-start and Termux:Widget for home screen control

The tunnel itself uses Microsoft's [Dev Tunnels](https://learn.microsoft.com/en-us/azure/developer/dev-tunnels/) service, authenticated via your Microsoft account. All traffic is encrypted and routed through Microsoft's infrastructure.

## License

MIT
