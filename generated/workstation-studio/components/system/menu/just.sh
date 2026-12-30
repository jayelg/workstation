#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/system/menu/just
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'just'

# ---- witness for just ----
if [ ! -e '/usr/bin/just' ]; then
    echo "component system/menu/just provides just, and its witness /usr/bin/just is missing" >&2
    exit 1
fi
