#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/boot/plymouth
export COMPONENT_DIR

# ---- witness for plymouth ----
if [ ! -e '/usr/bin/plymouth' ]; then
    echo "component boot/plymouth provides plymouth, and its witness /usr/bin/plymouth is missing" >&2
    exit 1
fi
