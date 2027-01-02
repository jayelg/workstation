#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/system/mergerfs
export COMPONENT_DIR

export ASSET_MERGERFS_VERSION="2.42.0"
export ASSET_MERGERFS_URL="https://github.com/trapexit/mergerfs/releases/download/2.42.0/mergerfs-2.42.0-1.fc44.x86_64.rpm"
export ASSET_MERGERFS_SHA256="5b01fba27b22f4a0b16fe4ebef335e73f47593d8c77e3813cc1cafb65d807c62"

source /ctx/components/system/mergerfs/component.sh

source /ctx/lib/witness.helper.sh
recheck_witnesses 'system/mergerfs'
