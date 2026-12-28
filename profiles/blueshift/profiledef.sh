#!/usr/bin/env bash
# shellcheck disable=SC2034
## archiso profile: blueshift (v0.1 "Andromeda") — archiso 92 (releng-based)

iso_name="blueshift"
iso_label="BLUESHIFT_$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y%m)"
iso_publisher="BlueShift OS <https://github.com/nothing12-glitch/blueshift-os>"
iso_application="BlueShift OS Live"
iso_version="$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y.%m)-andromeda"
install_dir="blueshift"
build_targets=(iso)

# BIOS через syslinux (як releng), UEFI через GRUB (SPEC #6)
bootmodes=('bios.syslinux'
           'uefi.grub')

pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'zstd' '-Xcompression-level' '19')
bootstrap_tarball_compression=('zstd' '-c' '-T0' '--auto-threads=logical' '--long' '-19')

# AppArmor з коробки (SPEC #45)
kernel_parameters="apparmor=1 security=apparmor"

file_permissions=(
  ["/etc/shadow"]="0:0:400"
  ["/root"]="0:0:750"
  ["/etc/sudoers.d/10-live"]="0:0:440"
)
