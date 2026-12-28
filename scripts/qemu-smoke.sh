#!/usr/bin/env bash
# qemu-smoke.sh — критерій готовності снапшота (SPEC #59, #60):
# ISO має дійти до "Reached target Graphical Interface" і підняти SDDM.
# Виклик: scripts/qemu-smoke.sh out/blueshift-x86_64.iso
set -uo pipefail

ISO="${1:?usage: $0 <path-to.iso>}"
LOG="$(mktemp /tmp/blueshift-smoke.XXXXXX.log)"
TIMEOUT="${SMOKE_TIMEOUT:-240}"
MEM="${SMOKE_MEM:-4096}"

cleanup() { [[ -n "${QPID:-}" ]] && kill "$QPID" 2>/dev/null; rm -f "$LOG"; }
trap cleanup EXIT

echo "==> boot smoke: $ISO (RAM ${MEM}MB, timeout ${TIMEOUT}s)"
qemu-system-x86_64 \
  -enable-kvm -m "$MEM" -cdrom "$ISO" -boot d \
  -display none -serial "file:$LOG" -net none &
QPID=$!

deadline=$(( $(date +%s) + TIMEOUT ))
result="FAIL"
while (( $(date +%s) < deadline )); do
  kill -0 "$QPID" 2>/dev/null || break
  if grep -q "Reached target Graphical Interface" "$LOG"; then
    if grep -qE "sddm.*Started|Started SDDM" "$LOG"; then
      result="PASS"
      break
    fi
  fi
  sleep 3
done

echo "--- останні 20 рядків serial-логу ---"
tail -20 "$LOG"

if [[ "$result" == PASS ]]; then
  echo "==> SMOKE PASS: graph.target + SDDM"
  exit 0
else
  echo "==> SMOKE FAIL"
  exit 1
fi
