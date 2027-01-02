#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/base-image/fedora-bootc
export COMPONENT_DIR

export OPT_VERSION="45"

source /ctx/lib/witness.helper.sh
keep_witness 'base-image/fedora-bootc' 'initramfs-generation' '/usr/bin/dracut'
keep_witness 'base-image/fedora-bootc' 'selinux-policy' '/usr/sbin/semodule'
keep_witness 'base-image/fedora-bootc' 'ssh' '/usr/sbin/sshd'
keep_witness 'base-image/fedora-bootc' 'bootc' '/usr/bin/bootc'
check_witness 'base-image/fedora-bootc' 'bootupctl' '/usr/bin/bootupctl'
keep_witness 'base-image/fedora-bootc' 'podman' '/usr/bin/podman'
keep_witness 'base-image/fedora-bootc' 'crun' '/usr/bin/crun'
keep_witness 'base-image/fedora-bootc' 'package-manager/dnf5' '/usr/bin/dnf5'
