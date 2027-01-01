[English](./README.md) | **Русский**

# Инженер без воды — Linux & SRE Labs (`@NoFluffEngineer`)

[![YouTube](https://img.shields.io/badge/YouTube-%40NoFluffEngineer-FF0000?logo=youtube&logoColor=white)](https://www.youtube.com/@NoFluffEngineer)
[![Telegram](https://img.shields.io/badge/Telegram-%40NoFluffEngineer-26A5E4?logo=telegram&logoColor=white)](https://t.me/NoFluffEngineer)
[![VK Видео](https://img.shields.io/badge/VK_%D0%92%D0%B8%D0%B4%D0%B5%D0%BE-%40nofluffengineer-0077FF?logo=vk&logoColor=white)](https://vkvideo.ru/@nofluffengineer)
[![RUTUBE](https://img.shields.io/badge/RUTUBE-30192398-00A8E8)](https://rutube.ru/channel/30192398)
[![License: MIT](https://img.shields.io/badge/License-MIT-10B981.svg)](./LICENSE)

> **Учебные стенды, скрипты диагностики, схемы и шпаргалки от Алексея (Alex), Linux-инженера, к выпускам YouTube-канала [«Инженер без воды»](https://www.youtube.com/@NoFluffEngineer).**
> Практический Linux, Homelab (`Proxmox VE`, `TrueNAS SCALE`, `ZFS`, `OpenWrt`) и локальный ИИ — от реальных поломок к надёжной инфраструктуре. Без мотивационных клише и «воды».

---

## Выпуски и лабораторные стенды

| Выпуск | Рубрика | Тема | Материалы |
| :---: | :---: | :--- | :--- |
| **`EP-01`** | Боевой Linux | **Диск забит на 100% (`df -h`), а `du` показывает пустоту** — поиск удалённого открытого файла через `lsof +L1` и `/proc/<PID>/fd`, очистка без рестарта и ловушка `O_APPEND` / `sparse file` | [Открыть лабу →](./episodes/EP-01-disk-full-deleted-fd/) |

---

## Правила безопасности

- **Только личный учебный стенд!** Все скрипты `setup_lab.sh` предназначены исключительно для изолированной учебной ВМ (`Rocky Linux 9/10`, `AlmaLinux`, `Ubuntu`). **Не запускайте их на рабочих серверах.**
- Каждый сценарий моделирует сбой безопасно (например, через изолированный loop-образ в `/mnt/demo`), не затрагивая корневой раздел `/` хоста, и включает скрипт полного отката `rollback.sh`.
- Все материалы обезличены и проверены на отсутствие паролей, токенов, корпоративных конфигураций и приватных данных.

---

## Ссылки

- **YouTube:** [youtube.com/@NoFluffEngineer](https://www.youtube.com/@NoFluffEngineer)
- **VK Видео:** [vkvideo.ru/@nofluffengineer](https://vkvideo.ru/@nofluffengineer)
- **Группа ВК:** [vk.ru/nofluffengineer](https://vk.ru/nofluffengineer)
- **RUTUBE:** [rutube.ru/channel/30192398](https://rutube.ru/channel/30192398)
- **Telegram (конспекты и команды):** [t.me/NoFluffEngineer](https://t.me/NoFluffEngineer)
- **Связь:** `NoFluffEngineer@outlook.com`
