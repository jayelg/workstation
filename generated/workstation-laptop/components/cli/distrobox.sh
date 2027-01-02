#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/cli/distrobox
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'distrobox'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'cli/distrobox'
