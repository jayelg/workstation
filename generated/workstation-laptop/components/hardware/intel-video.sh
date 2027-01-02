#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/hardware/intel-video
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'libva-intel-media-driver'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'hardware/intel-video'
