#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/hardware/yubikey
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'opensc' 'pamu2fcfg' 'yubikey-manager'

install_packages 'pam-u2f' 'pam_yubico' 'pcsc-lite' 'pcsc-lite-ccid'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'hardware/yubikey'
