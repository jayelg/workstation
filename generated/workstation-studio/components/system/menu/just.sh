#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/system/menu/just
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'just'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'system/menu/just'
keep_witness 'system/menu/just' 'just' '/usr/bin/just'
