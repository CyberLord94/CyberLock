#!/bin/bash
set -e

# ----------- CONFIGURATION -----------
PKG_NAME="kali-linux-mobile"
PKG_VER="1.0"
GITHUB_URL="https://github.com/CyberLord94/CyberLock.git"
DEB_FILE="${PKG_NAME}.deb"
# -------------------------------------

echo "[1/6] Installing required tools..."
apt update
apt install -y git dpkg-dev

echo "[2/6] Building DEB package..."
dpkg-deb --build "$PKG_NAME"

echo "[3/6] Installing the DEB package locally..."
dpkg -i "$DEB_FILE" || apt -f install -y

echo "[4/6] Setting up Git repo..."
if [ ! -d .git ]; then
    git init
    git remote add origin "$GITHUB_URL"
else
    echo "Git repo already exists. Using current remote..."
fi

echo "[5/6] Committing changes..."
git add .
git commit -m "Build and install $PKG_NAME $PKG_VER" || echo "Nothing to commit."

echo "[6/6] Pushing to GitHub..."
git branch -M main
git push -u origin main

echo "All done!"
