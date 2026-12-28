# BlueShift OS — Roadmap

## v0.1 «Andromeda» — технічний образ (сірий)
- [x] monorepo-скелет, SPEC рішень
- [x] archiso-профіль (packages, pacman.conf.d, live overlay)
- [x] Calamares overlay (стартові конфіги + текстовий slideshow)
- [x] scripts: build-local.sh, qemu-smoke.sh, pin-snapshot.sh (каркас)
- [x] packages/: blueshift-theme (кольорсхема), blueshift-wallpapers (арт), blueshift-welcome (заглушка)
- [ ] нативний Arch на окремому розділі (машина збірки) — **блокатор**
- [ ] перша `mkarchiso` збірка, green QEMU smoke
- [ ] тест на реальному залізі: NVIDIA-ноут + ігровий ПК

## v0.2 «Cassiopeia» — бренд
- [ ] SDDM тема, KDE-global-конфіг (панель, гарячі клавіші) через blueshift-theme
- [ ] Calamares branding-зображення (logo/icon/sidebar)
- [ ] blueshift-welcome: інтеграція існуючого BlueShift-візаржу
- [ ] власний GPG-ключ + перше pinned-репо на R2 (file:// → production)

## v1.0 «Draco» — публічний реліз
- [ ] щомісячний цикл снапшотів (pin-snapshot дописаний, repo-add автоматизовано)
- [ ] GitHub Releases + чексуми, docs-сайт (Pages) з сумісність-матрицею ігор
- [ ] Secure Boot шим для GRUB
- [ ] EOL-політика 3 міс. активна

## Постійне
- чикендж: кожен merge → `build-local.sh` green на збірочній машині
- раз на квартал: ревізія packages.x86_64 (прибрати мертве, додати килер-фічі)
