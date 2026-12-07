#!/bin/bash
# Obsidian - instalacja Flatpak i konfiguracja repozytorium Notes

set -e

REPO_URL="https://github.com/trebuhw/Obsidian.git"
INSTALL_DIR="$HOME/Obsidian"

echo "=== Obsidian ==="

# 1. Sprawdzenie Flatpak
if ! command -v flatpak &>/dev/null; then
  echo "Instaluję Flatpak..."
  sudo dnf install -y flatpak
fi

# 2. Sprawdzenie Flathub
if ! flatpak remotes --system --columns=name | grep -qx "flathub"; then
  echo "Dodaję repozytorium Flathub..."
  sudo flatpak remote-add --system --if-not-exists flathub \
    https://flathub.org/repo/flathub.flatpakrepo
fi

# 3. Instalacja Obsidiana
if ! flatpak info --system md.obsidian.Obsidian &>/dev/null; then
  echo "Instaluję Obsidian..."
  sudo flatpak install --system -y flathub md.obsidian.Obsidian
else
  echo "Obsidian jest już zainstalowany."
fi

# 4. Repozytorium Notes
if [ -d "$INSTALL_DIR" ]; then
  echo "Usuwam istniejący katalog $INSTALL_DIR..."
  rm -rf "$INSTALL_DIR"
fi

echo "Klonuję repozytorium Obsidian..."
git clone "$REPO_URL" "$INSTALL_DIR"

echo "=== Obsidian: zakończono ==="
