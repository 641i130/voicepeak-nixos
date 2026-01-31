#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

INSTALLER_URL="https://www.ah-soft.com/voice/setup/voicepeak-downloader-linux64"
INSTALLER="voicepeak-downloader-linux64"
ZIPFILE="Voicepeak-linux64.zip"
VOICEPEAK_DIR="Voicepeak"

echo "=== Voicepeak Installation Script for NixOS ==="
echo ""

# Step 1: Download the installer if not present
if [ ! -f "$INSTALLER" ]; then
    echo "[1/4] Downloading Voicepeak downloader..."
    wget -O "$INSTALLER" "$INSTALLER_URL"
    chmod +x "$INSTALLER"
else
    echo "[1/4] Downloader already exists, skipping download."
fi

# Step 2: Run the downloader to get the zip
if [ ! -f "$ZIPFILE" ]; then
    echo "[2/4] Running downloader to fetch Voicepeak..."
    ./"$INSTALLER"
else
    echo "[2/4] Voicepeak zip already exists, skipping download."
fi

# Step 3: Extract the zip
if [ ! -d "$VOICEPEAK_DIR" ]; then
    echo "[3/4] Extracting Voicepeak..."
    unzip "$ZIPFILE"
else
    echo "[3/4] Voicepeak directory already exists, skipping extraction."
fi

# Step 4: Build the Nix FHS environment
if [ ! -L "result" ] || [ ! -e "result" ]; then
    echo "[4/4] Building Nix FHS environment..."
    nix-build shell.nix -o result
else
    echo "[4/4] Nix environment already built."
fi

echo ""
echo "=== Installation complete! ==="
echo ""
echo "To run Voicepeak GUI:"
echo "  ./result/bin/voicepeak-env -c 'cd $SCRIPT_DIR/Voicepeak && ./voicepeak'"
echo ""
echo "To run Voicepeak CLI:"
echo "  ./result/bin/voicepeak-env -c 'cd $SCRIPT_DIR/Voicepeak && ./voicepeak -s \"Hello\" -o output.wav'"
echo ""
echo "Or enter the FHS shell interactively:"
echo "  ./result/bin/voicepeak-env"
echo "  cd Voicepeak"
echo "  ./voicepeak"
