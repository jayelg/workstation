#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/hardware/thunderbolt
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'bolt' 'plasma-thunderbolt'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'hardware/thunderbolt'
