#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/network/services
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'cifs-utils' 'iw' 'wireguard-tools'

install_packages 'avahi-gobject' 'avahi-tools'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'network/services'
