#!/bin/bash

set -e

echo "Iniciando o script de automação para Arch Linux..."

sudo pacman -Syu --noconfirm

echo "Instalando pacotes oficiais e ferramentas de compilação..."

sudo pacman -S --needed --noconfirm base-devel git mousepad mpv audacius btop python python-pip uv ruff vim alacritty wget curl unzip unrar

echo "Instalando AUR helper (yay)..."

cd /tmp
rm -rf yay
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si --noconfirm
cd /tmp
rm -rf yay

echo "Instalando pacotes do AUR..."
yay -S --needed --noconfirm helium-browser-bin luciole-git

echo "Instalando e importando o meu rice..."

yay -S hyprland-git hyprpaper-git hyprpicker-git hyprland-plugins-git waybar-hyprland-git wlogout-git swaylock-effects-git swaybg-git swayidle-git grimblast-git mako-git
git clone https://github.com/Bield-04/hyprland-rice.git

echo "Tudo pronto! Instalação concluída com sucesso."
