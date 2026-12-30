#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/flatpak
export COMPONENT_DIR

# ---- witness for flatpak ----
if [ ! -e '/usr/bin/flatpak' ]; then
    echo "component flatpak provides flatpak, and its witness /usr/bin/flatpak is missing" >&2
    exit 1
fi
