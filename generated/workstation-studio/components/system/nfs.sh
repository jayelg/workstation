#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/system/nfs
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'nfs-utils'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'system/nfs'
