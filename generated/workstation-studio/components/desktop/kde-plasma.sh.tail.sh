#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/desktop/kde-plasma
export COMPONENT_DIR

# ---- witness for plasma-desktop ----
if [ ! -e '/usr/bin/plasmashell' ]; then
    echo "component desktop/kde-plasma provides plasma-desktop, and its witness /usr/bin/plasmashell is missing" >&2
    exit 1
fi
