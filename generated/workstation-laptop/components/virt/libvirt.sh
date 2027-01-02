#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/virt/libvirt
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'virt-manager' 'virt-v2v' 'virt-viewer'

install_packages 'libvirt' 'libvirt-nss' 'qemu-img' 'qemu-kvm'

source /ctx/components/virt/libvirt/component.sh
