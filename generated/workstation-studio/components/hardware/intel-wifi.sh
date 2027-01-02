#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/hardware/intel-wifi
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'iwlwifi-mvm-firmware' 'iwlwifi-mld-firmware'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'hardware/intel-wifi'
