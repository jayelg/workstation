#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/hardware/hardware-tools
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'alsa-utils' 'dmidecode' 'intel-lpmd' 'lshw' 'pciutils' 'powerstat'

install_packages 'alsa-ucm' 'lm_sensors'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'hardware/hardware-tools'
