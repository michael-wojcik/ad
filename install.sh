#!/usr/bin/env bash

set -e

INSTALL_DIR="/usr/local/bin"
SCRIPT_NAME="ad"
REPO_URL="https://raw.githubusercontent.com/michael-wojcik/ad/main/ad"

echo "Installing ad..."

# Check if we can write to /usr/local/bin
if [[ ! -w "$INSTALL_DIR" ]]; then
    echo "Need sudo access to install to $INSTALL_DIR"
    SUDO="sudo"
else
    SUDO=""
fi

# Download and install
if command -v curl >/dev/null 2>&1; then
    curl -sSL "$REPO_URL" -o "/tmp/$SCRIPT_NAME"
elif command -v wget >/dev/null 2>&1; then
    wget -q "$REPO_URL" -O "/tmp/$SCRIPT_NAME"
else
    echo "Error: curl or wget is required"
    exit 1
fi

# Make executable and move to install directory
chmod +x "/tmp/$SCRIPT_NAME"
$SUDO mv "/tmp/$SCRIPT_NAME" "$INSTALL_DIR/$SCRIPT_NAME"

echo "✓ ad installed to $INSTALL_DIR/$SCRIPT_NAME"
echo ""
echo "Usage:"
echo "  ad file.txt        # creates a file"
echo "  ad dir/            # creates a directory"
echo "  ad path/to/file.js # creates nested structure"