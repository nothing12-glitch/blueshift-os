#!/usr/bin/env bash
# diag-repos.sh — що реально є в синхронізованих базах
set -uo pipefail
echo "== repos =="
ls /var/lib/pacman/sync/
echo "== per-repo counts =="
pacman -Sl | awk '{print $1}' | sort | uniq -c
echo "== probes =="
for p in calamares calamares-git bottles ttf-inter ttf-font-inter steam-native-runtime \
         protonup-qt protonupqt heroic paru neofetch fastfetch plasma-meta \
         networkmanager-openvpn snap-pac plymouth kvantum-qt5 lib32-gamemode; do
  hit=$(pacman -Sl | grep -w "$p" | head -2 | tr "\n" ";")
  echo "$p => ${hit:-NONE}"
done
