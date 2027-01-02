#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/hardware/nvidia/driver/fedora
export COMPONENT_DIR

export OPT_VERSION="620.85.02"
export OPT_KERNEL_MODULES="build"
export ASSET_DRIVER_KEY_VERSION="slaanesh"
export ASSET_DRIVER_KEY_URL="https://negativo17.org/repos/RPM-GPG-KEY-slaanesh"
export ASSET_DRIVER_KEY_SHA256="cd037a2d00bd3126e808d53921e28ca7bafabc1834abd675d4ad4b5b4d850f49"

source /ctx/components/hardware/nvidia/driver/fedora/repo.sh

source /ctx/lib/packages.helper.sh

source /ctx/components/hardware/nvidia/driver/fedora/packages.sh

source /ctx/components/hardware/nvidia/driver/fedora/component.sh

source /ctx/lib/witness.helper.sh
recheck_witnesses 'hardware/nvidia/driver/fedora'
keep_witness 'hardware/nvidia/driver/fedora' 'nvidia-kmod' '/usr/lib/systemd/system/nvidia-nodes.service'
keep_witness 'hardware/nvidia/driver/fedora' 'nvidia-driver' '/usr/bin/nvidia-smi'
