#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/apps/store/discover
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

source /ctx/components/apps/store/discover/fedora/packages.sh

source /ctx/lib/witness.helper.sh
recheck_witnesses 'apps/store/discover'
