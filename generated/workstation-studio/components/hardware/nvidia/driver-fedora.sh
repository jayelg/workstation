#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/hardware/nvidia/driver-fedora
export COMPONENT_DIR

export OPT_VERSION="620.85.02"
export OPT_KERNEL_MODULES="build"
export ASSET_DRIVER_KEY_VERSION="slaanesh"
export ASSET_DRIVER_KEY_URL="https://negativo17.org/repos/RPM-GPG-KEY-slaanesh"
export ASSET_DRIVER_KEY_SHA256="cd037a2d00bd3126e808d53921e28ca7bafabc1834abd675d4ad4b5b4d850f49"

source /ctx/components/hardware/nvidia/driver-fedora/repo.sh

source /ctx/lib/packages.helper.sh

source /ctx/components/hardware/nvidia/driver-fedora/packages.sh

source /ctx/components/hardware/nvidia/driver-fedora/component.sh

# ---- witness for nvidia-kmod ----
if [ ! -e '/usr/lib/systemd/system/nvidia-nodes.service' ]; then
    echo "component hardware/nvidia/driver-fedora provides nvidia-kmod, and its witness /usr/lib/systemd/system/nvidia-nodes.service is missing" >&2
    exit 1
fi

# ---- witness for nvidia-driver ----
if [ ! -e '/usr/bin/nvidia-smi' ]; then
    echo "component hardware/nvidia/driver-fedora provides nvidia-driver, and its witness /usr/bin/nvidia-smi is missing" >&2
    exit 1
fi
