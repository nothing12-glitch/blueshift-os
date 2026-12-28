## archiso profile: blueshift (v0.1 "Andromeda") — archiso >= 92 (profiledef.sh)
## Потребує archiso >= 0.22 (сучасна структура профілю)

## --- образ ---
iso_name="blueshift"
iso_label="BLUESHIFT_$(date +%Y%m)"
iso_publisher="BlueShift OS <https://github.com/nothing12-glitch/blueshift-os>"
iso_application="BlueShift OS Live"
iso_version="$(date +%Y.%m)-andromeda"
install_dir="blueshift"

## --- збірка ---
build_targets=(iso)
boot_modes=(uefi bios)
# AppArmor увімкнений з коробки (SPEC #45) — параметр ядра для всіх entry
kernel_parameters="apparmor=1 security=apparmor"

pacman_conf=(/etc/pacman.conf)
cross_arch=()
