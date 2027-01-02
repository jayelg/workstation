#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/boot/plymouth
export COMPONENT_DIR

source /ctx/lib/witness.helper.sh
recheck_witnesses 'boot/plymouth'
keep_witness 'boot/plymouth' 'plymouth' '/usr/bin/plymouth'
