#!/usr/bin/env bash
# build-local.sh — збірка на нативному Arch (SPEC #54).
# Підставляє дату снапшота і кидає профіль у архiso-шлях.
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
SNAPSHOT="${SNAPSHOT:-$(date +%Y-%m-%d)}"
PROFILE=/usr/share/archiso/configs/blueshift
# у контейнері (root) sudo немає і не потрібен
SUDO=""
[[ $EUID -ne 0 ]] && SUDO="sudo"

command -v mkarchiso >/dev/null || { echo "sudo pacman -S archiso"; exit 1; }

rm -rf "$PROFILE"
cp -r "$REPO/profiles/blueshift" "$PROFILE"
sed -i "s|\$SNAPSHOT|$SNAPSHOT|" \
  "$PROFILE/airootfs/etc/pacman.conf.d/99-blueshift.conf"

# systemd-unit symlinks мають бути в файлівій системі, не лише в git-індексі
cd "$PROFILE/airootfs/etc/systemd/system"
for s in NetworkManager bluetooth ufw apparmor cups; do
  mkdir -p multi-user.target.wants
  ln -sfn "/usr/lib/systemd/system/$s.service" "multi-user.target.wants/$s.service"
done
mkdir -p display-manager.target.wants
ln -sfn /usr/lib/systemd/system/sddm.service display-manager.target.wants/sddm.service

cd "$REPO"
$SUDO mkarchiso -v -w ./work -o out "$PROFILE"
echo "==> ISO у $REPO/out/. Наступний крок: scripts/qemu-smoke.sh out/*.iso"
