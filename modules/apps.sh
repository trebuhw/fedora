#!/bin/bash
# Programy użytkowe
#
# Na Fedora whiptail > newt (uzywane do skrypt backup)
#
sudo dnf install -y \
  arp-scan \
  bat \
  blueman \
  btop \
  chromium \
  clean-rpm-gpg-pubkey \
  codium \
  curl \
  eza \
  fastfetch \
  file-roller \
  fish \
  ghostty \
  gnome-keyring-pam \
  google-chrome-stable \
  gparted \
  gthumb \
  htop \
  i3lock \
  iwd \
  kitty \
  lm_sensors \
  meld \
  ncdu \
  neovim \
  network-manager-applet \
  newt \
  nwg-look \
  pamixer \
  papirus-icon-theme \
  pavucontrol \
  playerctl \
  ps_mem \
  scrot \
  seahorse \
  speedtest-cli \
  starship \
  stow \
  sxiv \
  Thunar \
  thunar-archive-plugin \
  thunar-volman \
  thunderbird \
  tldr \
  trash-cli \
  tumbler \
  ueberzugpp \
  unison \
  wget \
  wmctrl \
  vim-enhanced \
  xfce-polkit \
  xwininfo \
  yazi \
  zathura \
  zathura-pdf-poppler \
  zoxide

# Programy wymagające dodatkowej logiki instalacyjnej (patrz: apps.d/)
APPS_D_DIR="$(dirname "$(readlink -f "$0")")/apps.d"

if [ -d "$APPS_D_DIR" ]; then
  for script in "$APPS_D_DIR"/*.sh; do
    [ -f "$script" ] || continue
    echo "==> Instaluję: $(basename "$script")"
    if bash "$script"; then
      echo "==> OK: $(basename "$script")"
    else
      echo "!! Błąd podczas instalacji $(basename "$script") — pomijam i kontynuuję." >&2
    fi
  done
fi
