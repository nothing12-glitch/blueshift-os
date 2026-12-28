# BlueShift OS

Десктопний дистрибутив на базі Arch: KDE Plasma 6 (Wayland), керований
rolling через date-pinned репо, everything-ISO з Calamares.

- Рішення проєкту: [docs/SPEC.md](docs/SPEC.md)
- Профіль archiso: `profiles/blueshift/`
- Конфіги інсталятора: `calamares/` (заповнити з templates на dry-run)
- Збірка: `.github/workflows/build-iso.yml` (self-hosted runner — mkarchiso
  потребує привілейованого nspawn)

## Локальна збірка (dry-run)

```bash
# потрібен Arch (або WSL2-бокс з systemd):
sudo pacman -S --needed archiso git
cp -r profiles/blueshift /usr/share/archiso/configs/
sudo mkarchiso -v -w /tmp/blueshift-work -o out /usr/share/archiso/configs/blueshift
```

## Власні пакети (поки TODO)

- `blueshift-theme` — SDDM/Kvantum/Colloid-фork кольору «синій зсув»
- `blueshift-wallpapers` — згенерований бренд-арт
- `blueshift-welcome` — візарж першого запуску (existing BlueShift проєкт)

## Модели оновлень

Користувач: `pacman -Syu` з pinned-репо поточного снапшота (3 міс. EOL).
Мейнтейнер: staging (чистий Arch) → QEMU smoke → тест на залізі →
`scripts/pin-snapshot.sh` «виріджує» снапшот у публічний.
