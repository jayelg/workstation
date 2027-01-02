#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/hardware/fingerprint
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'fprintd' 'fprintd-pam'

source /ctx/components/hardware/fingerprint/component.sh

source /ctx/lib/witness.helper.sh
recheck_witnesses 'hardware/fingerprint'
