# Security — BlueShift OS

## Модель
- **Нуль телеметрії** (SPEC #46): образ не збирає і не відправляє нічого.
  Діагностика — локальні journald-логи + systemd-coredump.
- **UFW** увімкнений із deny-incoming; **AppArmor** з профілями
  Firefox/Chromium; **LUKS** — опція при встановленні; **Secure Boot** — шим.
- Пакунки репо `blueshift-core` підписані GPG-ключем
  «BlueShift Signing <ci@blueshift>»; `SigLevel = PackageRequired`.

## Що не вважається вразливістю
- Поломки через пропрієтарні NVIDIA-драйвери (відомо, моніториться снапшотами).
- Античіт/DRM-несумісність ігор — це обмеження вендорів, див. матрицю.

## Reporting
Вразливість — приватно: GitHub Security Advisory на
`nothing12-glitch/blueshift-os`. Не створювати публічний issue з деталями.

## Ключ / репо
Збій ключа підпису: наступний снапшот виходить з новим ключем;
старі image продовжують оновлюватись до EOL зі старим (перехідний
подвійний `SigLevel` у pacman.conf).
