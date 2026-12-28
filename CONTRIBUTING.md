# Contributing

## Як
1. гілка від `main`, один логічний блок змін на PR;
2. зміни в `profiles/`, `calamares/`, `packages/` — обов'язково з
   приміткою, як тестувати (build-local + qemu-smoke);
3. стилістика конфігів — як у решті репо (коментарі-групи, UA допускається).

## Чи не приймається
- Пакунки з AUR у `packages.x86_64` (образ збирається лише з офіційних
  репо + `blueshift-core`) — див. SPEC #34.
- Будь-яка телеметрія, «оптимізації» закритими раннерами.

## Комміт-гігієна
LF скрізь (.gitattributes вже дбє). Не лаяти CRLF у own-репо — git їх
нормалізує сам.

## Pitfall: systemd symlinks
`airootfs/etc/systemd/system/*.wants/` містить mode-120000 симлінки. На Windows вони
не checkout-уються (git показує " D") — **ніколи не роби `git add -u` з цими
шляхами**; якщо зnikли з індексу — перестворити через
`git update-index --add --cacheinfo 120000,...` (див. історію commit 1ab8ffd).
