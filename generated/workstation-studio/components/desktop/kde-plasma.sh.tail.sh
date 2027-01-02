#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/desktop/kde-plasma
export COMPONENT_DIR

source /ctx/lib/witness.helper.sh
recheck_witnesses 'desktop/kde-plasma'
keep_witness 'desktop/kde-plasma' 'plasma-desktop' '/usr/bin/plasmashell'
