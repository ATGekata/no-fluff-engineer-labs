#!/usr/bin/env bash
# EP-01 Clean Teardown: kill demo process, unmount loop volume, remove temp image.
set -euo pipefail

IMG="/tmp/ep01_demo.img"
MNT="/mnt/demo"
PIDFILE="/tmp/ep01_demo.pid"

if [[ "${EUID}" -ne 0 ]]; then
  echo "[ERR] Run with sudo: sudo ./rollback.sh" >&2
  exit 1
fi

if [[ -f "${PIDFILE}" ]]; then
  PID="$(cat "${PIDFILE}")"
  if kill -0 "${PID}" 2>/dev/null; then
    echo "[1/3] Stopping demo process PID ${PID}..."
    kill "${PID}" 2>/dev/null || true
    sleep 0.5
    kill -9 "${PID}" 2>/dev/null || true
  fi
  rm -f "${PIDFILE}"
fi

# Fallback cleanup in case PID file wasn't written yet
pkill -f "sleep 36000" 2>/dev/null || true
sleep 0.5

if mountpoint -q "${MNT}"; then
  echo "[2/3] Unmounting ${MNT}..."
  umount "${MNT}"
fi

echo "[3/3] Removing temp image ${IMG} and mountpoint ${MNT}..."
rm -f "${IMG}"
rmdir "${MNT}" 2>/dev/null || true
echo "Cleanup complete."
