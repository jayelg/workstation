#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/desktop/plasma-disks
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'plasma-disks'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'desktop/plasma-disks'
