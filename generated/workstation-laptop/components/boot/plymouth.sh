#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/boot/plymouth
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'plymouth'

install_packages 'plymouth-theme-spinner'

source /ctx/components/boot/plymouth/component.sh
