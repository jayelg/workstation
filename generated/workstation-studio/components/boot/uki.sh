#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/boot/uki
export COMPONENT_DIR

export OPT_TRUST="db"
export OPT_MICROSOFT_KEYS="1"

source /ctx/lib/packages.helper.sh

install_packages 'systemd-ukify' 'binutils' 'systemd-boot-unsigned' 'sbsigntools' 'openssl' 'efitools' 'mokutil' 'util-linux'

install -D -m 0644 -- '/ctx/keys/usr/share/secureboot/sb_cert.der' '/usr/share/secureboot/sb_cert.der'

install -D -m 0644 -- '/ctx/keys/usr/share/secureboot/pcr.pub' '/usr/share/secureboot/pcr.pub'

source /ctx/components/boot/uki/component.sh

source /ctx/lib/witness.helper.sh
recheck_witnesses 'boot/uki'
