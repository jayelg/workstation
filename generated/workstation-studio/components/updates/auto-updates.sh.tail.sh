#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/updates/auto-updates
export COMPONENT_DIR

mkdir -p /usr/share/just/justfile.apps.d
cat /ctx/components/updates/auto-updates/justfile.inc > /usr/share/just/justfile.apps.d/0500-updates-auto-updates.part

source /ctx/lib/witness.helper.sh
recheck_witnesses 'updates/auto-updates'
