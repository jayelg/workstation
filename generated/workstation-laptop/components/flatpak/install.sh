#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/flatpak/install
export COMPONENT_DIR

OPT_FLATPAKS=()

source /ctx/components/flatpak/install/component.sh

source /ctx/lib/witness.helper.sh
recheck_witnesses 'flatpak/install'
