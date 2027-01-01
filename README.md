**English** | [Русский](./README.ru.md)

# No Fluff Engineer — Linux & SRE Labs

[![YouTube EN](https://img.shields.io/badge/YouTube%20EN-%40NoFluffEngineerEN-A855F7?logo=youtube&logoColor=white)](https://www.youtube.com/@NoFluffEngineerEN)
[![YouTube RU](https://img.shields.io/badge/YouTube%20RU-%40NoFluffEngineer-E63946?logo=youtube&logoColor=white)](https://www.youtube.com/@NoFluffEngineer)
[![License: MIT](https://img.shields.io/badge/License-MIT-C026D3.svg)](./LICENSE)

> **Reproducible lab environments, diagnostic scripts, architecture diagrams, and cheat sheets by Alex (Linux Systems Engineer) for [No Fluff Engineer](https://www.youtube.com/@NoFluffEngineerEN).**
> Practical Linux, Homelab (`Proxmox VE`, `TrueNAS SCALE`, `ZFS`, `OpenWrt`), and local AI — from real-world failures to reliable infrastructure. Zero fluff.

---

## Episodes & Labs

| Episode | Track | Topic | Lab |
| :---: | :---: | :--- | :--- |
| **`EP-01`** | Production Linux | **Disk at 100% (`df -h`), yet `du` looks empty** — tracking deleted open file descriptors with `lsof +L1` and `/proc/<PID>/fd`, freeing space without restart, and the `O_APPEND` / sparse file trap | [Open lab →](./episodes/EP-01-disk-full-deleted-fd/) |

---

## Safety Rules

- **Personal lab VM only.** Every `setup_lab.sh` script is built strictly for an isolated test VM (`Rocky Linux 9/10`, `AlmaLinux`, `Ubuntu`). **Never run them on production hosts.**
- Each scenario simulates the failure safely (e.g., an isolated loop-mounted image at `/mnt/demo`) without risking the host root filesystem `/`, and includes a full teardown script (`rollback.sh`).
- All labs and scripts are sanitized and free of passwords, tokens, proprietary configurations, or private data.

---

## Links

- **YouTube (EN):** [youtube.com/@NoFluffEngineerEN](https://www.youtube.com/@NoFluffEngineerEN)
- **GitHub:** [github.com/ATGekata/no-fluff-engineer-labs](https://github.com/ATGekata/no-fluff-engineer-labs)
- **Contact:** `NoFluffEngineer@outlook.com`
