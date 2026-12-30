#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/boot/uki
export COMPONENT_DIR

export OPT_TRUST="db"

# ---- witness for boot-chain-uki ----
if [ ! -e '/boot/EFI/systemd/systemd-bootx64.efi' ]; then
    echo "component boot/uki provides boot-chain-uki, and its witness /boot/EFI/systemd/systemd-bootx64.efi is missing" >&2
    exit 1
fi

# ---- witness for secureboot-key ----
if [ ! -e '/usr/share/secureboot/sb_cert.der' ]; then
    echo "component boot/uki provides secureboot-key, and its witness /usr/share/secureboot/sb_cert.der is missing" >&2
    exit 1
fi

# ---- witness for pcr-key ----
if [ ! -e '/usr/share/secureboot/pcr.pub' ]; then
    echo "component boot/uki provides pcr-key, and its witness /usr/share/secureboot/pcr.pub is missing" >&2
    exit 1
fi
