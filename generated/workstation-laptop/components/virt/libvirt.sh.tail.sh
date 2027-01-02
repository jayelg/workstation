#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/virt/libvirt
export COMPONENT_DIR

source /ctx/lib/witness.helper.sh
recheck_witnesses 'virt/libvirt'
keep_witness 'virt/libvirt' 'libvirt' '/usr/bin/virsh'
