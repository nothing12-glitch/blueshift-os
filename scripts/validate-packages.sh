#!/usr/bin/env bash
# validate-packages.sh — перевіряє packages.x86_64 проти доступних репо.
# Виклик всередині Arch-середовища (контейнер/машина збірки).
set -uo pipefail
REPO="$(cd "$(dirname "$0")/.." && pwd)"
mapfile -t PKGS < <(grep -vE '^[[:space:]]*(#|$)' "$REPO/profiles/blueshift/packages.x86_64")
echo "package count: ${#PKGS[@]}"
missing=0
for p in "${PKGS[@]}"; do
  pacman -Si "$p" >/dev/null 2>&1 && continue
  pacman -Sg | grep -qx "$p" && continue   # групи (plasma, ...) теж валідні
  echo "MISSING: $p"; missing=1
done
[[ $missing -eq 0 ]] && echo "ALL-PACKAGES-OK" || echo "FIX-LIST-ABOVE"
exit $missing
