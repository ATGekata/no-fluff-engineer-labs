#!/usr/bin/env bash
# EP-01 Read-Only Diagnostics: compare df vs du and locate deleted open file descriptors.
set -euo pipefail

MNT="${1:-/mnt/demo}"

echo "=== 1. Filesystem usage (df -h) ==="
df -h "${MNT}"

echo ""
echo "=== 2. Directory tree usage (du -xhd1) ==="
du -xhd1 "${MNT}" | sort -h

echo ""
echo "=== 3. Visible files (ls -la) ==="
ls -la "${MNT}"

echo ""
echo "=== 4. Deleted-but-open files ==="
if command -v lsof >/dev/null 2>&1; then
  lsof +L1 "${MNT}" || echo "(no deleted open files found under ${MNT})"
else
  echo "(lsof not installed — using pure /proc fallback)"
  ls -l /proc/*/fd 2>/dev/null | grep "(deleted)" || echo "(no deleted open files found in /proc)"
fi

echo ""
echo "Hint: inspect inode metadata via 'stat -L /proc/<PID>/fd/<FD>'"
echo "Safe truncate without restart: ': > /proc/<PID>/fd/<FD>'"
