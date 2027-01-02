#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/hardware/solaar
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'solaar'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'hardware/solaar'
