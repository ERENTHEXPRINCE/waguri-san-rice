# My Purple Rice

Arch Linux + Hyprland, black and purple (#3a025b).

![Desktop](screenshots/desktop.png)

## What's included
- Waybar (vertical, left side)
- Kitty (0.75 opacity)
- Hyprland + hyprpaper
- VSCodium theme settings
- Rofi search

## Install
sudo pacman -S git stow

git clone 

https://github.com/ERENTHEXPRINCE/dotfiles ~/dotfiles

cd ~/dotfiles

stow waguri kitty hypr hyprpaper vscodium bash

sudo pacman -S --needed - < packages/pacman.txt

yay -S --needed - < packages/aur.txt

