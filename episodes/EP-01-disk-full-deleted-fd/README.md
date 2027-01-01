**English** | [Русский](./README.ru.md)

# `EP-01` — Disk at 100% (`df -h`), Yet `du` Looks Empty

> **Episode #1 on [No Fluff Engineer](https://www.youtube.com/@NoFluffEngineerEN)** · Track: **Production Linux & Networking**
> **Level:** `L2 → L3 Linux` · **Lab OS:** `Rocky Linux 9/10` (applies to most Linux distributions)

![Linux VFS, inode, and deleted open file descriptors diagram](./diagram_vfs_fd_en.png)

---

## 1. Symptom

Monitoring alerts that `/mnt/demo` is nearly **100% full** — services fail to write logs with `No space left on device`.
Yet `du -xhd1 /mnt/demo` and `ls -la /mnt/demo` report only a few kilobytes used.
Rebooting the host or killing the running service is **not** an option.

---

## 2. Safe Lab Reproduction

> **Warning:** Run this **only** on a personal lab VM. The script creates an isolated `1600 MiB` (`~1.6 GiB`) loop image (`/tmp/ep01_demo.img`), mounts it at `/mnt/demo`, and fills **only** that volume — zero risk to your root filesystem `/` or SSH.

```bash
chmod +x setup_lab.sh diagnose.sh rollback.sh
sudo ./setup_lab.sh
```

What [`setup_lab.sh`](./setup_lab.sh) does:
1. Creates and formats an isolated ext4 image at `/tmp/ep01_demo.img` (`1600 MiB`).
2. Mounts it on `/mnt/demo`.
3. Spawns a background process (`sleep 36000`) that opens `/mnt/demo/app_ghost.log` in append mode (`O_APPEND`), **immediately unlinks the directory entry** (`rm -f`), writes `1450 MiB` into open descriptor `FD 3`, and stays alive in memory.

---

## 3. Diagnostics (Read-Only)

Run the bundled diagnostic script [`diagnose.sh`](./diagnose.sh) or execute the checks manually:

```bash
sudo ./diagnose.sh
```

### Manual Step-by-Step
```bash
# 1. Confirm the df vs du mismatch (-x stays on the same filesystem)
df -h /mnt/demo
du -xhd1 /mnt/demo | sort -h
ls -la /mnt/demo

# 2. Find deleted files still held open by running processes
lsof +L1 /mnt/demo

# Fallback without lsof (minimal server images):
ls -l /proc/*/fd 2>/dev/null | grep "(deleted)"

# 3. Inspect the target inode and actual allocated disk blocks
ps -fp <PID>
ls -l /proc/<PID>/fd/<FD>
stat -L /proc/<PID>/fd/<FD>   # check Links: 0 and Blocks
```

---

## 4. Fix Without Restarting the Service

Reclaim the disk blocks immediately while keeping the original `PID` and start time (`lstart`) intact:

```bash
# Truncate the open file directly via the kernel file descriptor
: > /proc/<PID>/fd/<FD>

# Confirm space is freed and the PID did not change
stat -L /proc/<PID>/fd/<FD>   # Size: 0, Blocks: 0
df -h /mnt/demo
ps -o pid,lstart,cmd -p <PID>
```

### Permanent Fix (`logrotate`)
Configure proper rotation under `/etc/logrotate.d/<app>`:
- **Preferred:** reopen the log file via signal in `postrotate`:
  ```conf
  /var/log/myapp/*.log {
      daily
      rotate 14
      compress
      missingok
      notifempty
      create 0640 myapp myapp
      sharedscripts
      postrotate
          /bin/systemctl reload myapp.service >/dev/null 2>&1 || true
      endscript
  }
  ```
- **Fallback** (when the service cannot reopen logs on `SIGHUP`/`reload`): use `copytruncate` *(carries a small race window where lines written between copy and truncate can be lost)*.

---

## 5. Under the Hood: `dentry` vs `inode` and the `O_APPEND` / Sparse File Trap

1. **`unlink()` / `rm` does not free the `inode`** while any process holds an open file descriptor (`FD`) to it in the Linux kernel. Only the directory entry (`dentry`) is removed, dropping the hard-link count to `Links: 0`.
2. **Classic L3/DevOps interview trap (`O_APPEND` vs `O_WRONLY`):**
   - If the descriptor was opened **without `O_APPEND`** (`O_WRONLY`), truncating with `: >` leaves the process's file offset at the old position (e.g., `1450 MiB`). The very next `100`-byte write creates a **sparse file** — `ls -lh` immediately jumps back to `1450 MiB + 100 B`, even though real disk block allocation (`du` / `stat -L` → `Blocks`) stays minimal.
   - If the descriptor was opened **with `O_APPEND`** (standard log files and `>>` in our `setup_lab.sh`), the kernel atomically seeks the offset to the current EOF (`0`) before every write — no sparse hole is created.

---

## 6. Full Lab Cleanup

```bash
sudo ./rollback.sh
```

---

## Links

- **YouTube (EN):** [@NoFluffEngineerEN](https://www.youtube.com/@NoFluffEngineerEN)
- **GitHub:** [no-fluff-engineer-labs](https://github.com/ATGekata/no-fluff-engineer-labs)
- **Back to all episodes:** [README.md](../../README.md)
