#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/app/filelight
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'filelight'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'app/filelight'
