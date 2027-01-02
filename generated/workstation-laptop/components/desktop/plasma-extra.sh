#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/desktop/plasma-extra
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'kinfocenter' 'kde-partitionmanager' 'plasma-vault' 'gocryptfs' 'cryfs' 'kdegraphics-thumbnailers' 'kdeplasma-addons'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'desktop/plasma-extra'
