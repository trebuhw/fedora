#!/usr/bin/env bash

set -euo pipefail

# ==========================================
# MODUŁ: Flatpak
# ==========================================

echo "=== Konfiguracja Flatpak ==="

# 1. Sprawdzenie i instalacja Flatpak
if ! command -v flatpak &>/dev/null; then
  echo "Flatpak nie jest zainstalowany. Instaluję..."
  sudo dnf install -y flatpak
else
  echo "Flatpak jest już zainstalowany."
fi

# 2. Sprawdzenie i dodanie Flathub
if ! flatpak remotes --system --columns=name | grep -qx "flathub"; then
  echo "Dodaję repozytorium Flathub..."
  sudo flatpak remote-add --system --if-not-exists flathub \
    https://flathub.org/repo/flathub.flatpakrepo
else
  echo "Repozytorium Flathub jest już skonfigurowane."
fi

# 3. Lista aplikacji do instalacji
APPS=(
  "md.obsidian.Obsidian"
  # "org.mozilla.firefox"
  # "com.visualstudio.code"
)

# 4. Instalacja aplikacji
echo "=== Instalacja aplikacji Flatpak ==="

for APP in "${APPS[@]}"; do
  if flatpak info --system "$APP" &>/dev/null; then
    echo "$APP jest już zainstalowany. Pomijam."
  else
    echo "Instaluję $APP..."
    sudo flatpak install --system -y flathub "$APP"
  fi
done

echo "=== Flatpak: zakończono ==="
