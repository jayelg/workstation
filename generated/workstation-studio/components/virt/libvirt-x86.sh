#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/virt/libvirt-x86
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'edk2-ovmf' 'libvirt-daemon-config-network' 'libvirt-daemon-kvm' 'libvirt-nss' 'qemu-img' 'swtpm' 'virt-manager' 'virt-viewer'
