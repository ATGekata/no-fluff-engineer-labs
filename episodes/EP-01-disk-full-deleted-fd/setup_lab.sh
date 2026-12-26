#!/usr/bin/env bash
# EP-01 Lab Setup: safe isolated loop-disk demo of deleted-but-open file (df vs du).
# Run ONLY on a personal lab VM (Rocky Linux / AlmaLinux / Ubuntu), NEVER on production!
set -euo pipefail

IMG="/tmp/ep01_demo.img"
MNT="/mnt/demo"
PIDFILE="/tmp/ep01_demo.pid"
SIZE_MB=1600
FILL_MB=1450

if [[ "${EUID}" -ne 0 ]]; then
  echo "[ERR] Run with sudo: sudo ./setup_lab.sh" >&2
  exit 1
fi

if [[ -f "${PIDFILE}" ]] && kill -0 "$(cat "${PIDFILE}")" 2>/dev/null; then
  echo "[WARN] Lab is already running (PID $(cat "${PIDFILE}")). Run sudo ./rollback.sh first." >&2
  exit 1
fi

echo "[1/4] Creating isolated ${SIZE_MB} MiB ext4 image at ${IMG}..."
dd if=/dev/zero of="${IMG}" bs=1M count="${SIZE_MB}" status=none
mkfs.ext4 -F -q "${IMG}"

echo "[2/4] Mounting loop volume at ${MNT}..."
mkdir -p "${MNT}"
mount -o loop "${IMG}" "${MNT}"

echo "[3/4] Spawning background writer (O_APPEND -> rm -f -> write ${FILL_MB} MiB)..."
nohup bash -c '
  exec 3>>"'"${MNT}"'/app_ghost.log"
  rm -f "'"${MNT}"'/app_ghost.log"
  dd if=/dev/zero bs=1M count='"${FILL_MB}"' >&3 2>/dev/null || true
  echo $$ > "'"${PIDFILE}"'"
  exec sleep 36000
' >/dev/null 2>&1 &

# Wait briefly until dd finishes writing
sleep 3
for _ in $(seq 1 30); do
  if [[ -f "${PIDFILE}" ]] && kill -0 "$(cat "${PIDFILE}")" 2>/dev/null; then
    break
  fi
  sleep 0.5
done

echo "[4/4] Lab ready! Compare df vs du:"
echo "---"
df -h "${MNT}"
echo "---"
du -xhd1 "${MNT}"
echo "---"
echo "Done. Run 'sudo ./diagnose.sh' to investigate, and 'sudo ./rollback.sh' to clean up."
