#!/usr/bin/env bash
# pin-snapshot.sh — «вирідження» чернетки-снапшота у публічний.
# Модель: staging = вільний pacman -Syu з Arch; release = пакування
# затверджених версій у власний date-pinned репо (R2 + Cloudflare).
# Викликається вручну після QEMU smoke + тесту на залізі.
set -euo pipefail

SNAPSHOT_NEW="$(date +%Y-%m-%d)"
SNAPSHOT_PREV="${1:-}"            # попередній затверджений снапшот, напр. 2026-11-28
REPO_ROOT="${REPO_ROOT:-./repo}"  # локальне дзеркало blueshift-core

if [[ -z "$SNAPSHOT_PREV" ]]; then
  echo "використання: $0 <попередній-дата-снапшот>" >&2
  exit 1
fi

echo "==> Крок 1: список пакунків, що змінились між $SNAPSHOT_PREV і Arch-testing..."
# TODO: diff по базах: comm -13 <(paketi prev) <(paketi arch)
echo "==> Крок 2: zck/copy затверджених .pkg.tar.zst у $REPO_ROOT/$SNAPSHOT_NEW/"
# TODO: rsync відібраних пакунків + repo-add blueshift-core.db
echo "==> Крок 3: оновити pacman.conf юзера/образу на SNAPSHOT=$SNAPSHOT_NEW"
# TODO: рендер 99-blueshift.conf з підставленою датою
echo "==> Готово. Не забыть: EOL-old = видалити pointer $SNAPSHOT_PREV після +3 міс."
