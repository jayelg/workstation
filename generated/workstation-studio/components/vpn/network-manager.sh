#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/vpn/network-manager
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'plasma-nm-openvpn' 'plasma-nm-openconnect'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'vpn/network-manager'
