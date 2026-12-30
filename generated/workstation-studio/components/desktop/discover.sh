#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/desktop/discover
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'plasma-discover' 'plasma-discover-flatpak'
