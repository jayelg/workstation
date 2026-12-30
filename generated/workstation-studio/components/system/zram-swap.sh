#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/system/zram-swap
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'zram-generator-defaults'
