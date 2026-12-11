#!/bin/sh
# Instala lo necesario para el CTF CyberSecTuc en Linux o macOS: Python 3, Git y Wireshark.
# Uso: sh install.sh
set -e

if command -v apt-get >/dev/null 2>&1; then
    sudo apt-get update
    sudo env DEBIAN_FRONTEND=noninteractive apt-get install -y python3 git wireshark
elif command -v dnf >/dev/null 2>&1; then
    sudo dnf install -y python3 git wireshark
elif command -v pacman >/dev/null 2>&1; then
    sudo pacman -S --needed --noconfirm python git wireshark-qt
elif command -v brew >/dev/null 2>&1; then
    brew install python git
    brew install --cask wireshark-app 2>/dev/null || brew install --cask wireshark
else
    echo "No encontre apt, dnf, pacman ni brew. Instala Python 3, Git y Wireshark a mano." >&2
    exit 1
fi

echo
python3 --version
git --version
echo "Listo."
