#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/flatpak
export COMPONENT_DIR

source /ctx/lib/witness.helper.sh
recheck_witnesses 'flatpak'
keep_witness 'flatpak' 'flatpak' '/usr/bin/flatpak'
