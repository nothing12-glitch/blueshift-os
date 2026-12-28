# BlueShift OS

Десктопний дистрибутив на базі Arch: **KDE Plasma 6** (Wayland), керований
rolling через **date-pinned репо**, everything-ISO з **Calamares**.
Нуль телеметрії. NVIDIA/AMD/weak-залізо — з коробки.

- Рішення: [docs/SPEC.md](docs/SPEC.md) · План: [docs/ROADMAP.md](docs/ROADMAP.md)
- Безпека: [SECURITY.md](SECURITY.md) · Контриб'ют: [CONTRIBUTING.md](CONTRIBUTING.md)

```
profiles/blueshift/        профіль archiso (packages, airootfs-overlay)
  airootfs/etc/            live-система: locale, sddm-автологін, sudoers,
                           pacman.conf.d, calamares/ (settings+modules+branding)
calamares/                 (резерв для екстра-ассетів поза overlay)
packages/                  власні пакети: theme, wallpapers, welcome(Stub)
scripts/                   build-local.sh · qemu-smoke.sh · pin-snapshot.sh
.github/workflows/         build-iso.yml (self-hosted, nspawn+KVM)
docs/                      SPEC, ROADMAP
```

## Швидко (потрібен Arch)

```bash
sudo pacman -S --needed archiso git
SNAPSHOT=2026-12-28 bash scripts/build-local.sh     # -> out/*.iso
bash scripts/qemu-smoke.sh out/blueshift-x86_64.iso # критерій: graph.target+SDDM
```

## Модель оновлень

Користувач: звичайний `pacman -Syu` з pinned-репо поточного снапшота
(EOL 3 міс.). Мейнтейнер: staging (чистий Arch) → QEMU smoke → ручний тест
на залізі → `scripts/pin-snapshot.sh` «виріджує» снапшот у публічний.
Свіжий ISO — для чистих встановлень.

## Версії
0.1 Andromeda · 0.2 Cassiopeia · 1.0 Draco (серія сузір'їв)
