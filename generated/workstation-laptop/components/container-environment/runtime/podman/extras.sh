#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/container-environment/runtime/podman/extras
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'podman-compose' 'slirp4netns'

install_packages 'podman-machine' 'podman-tui'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'container-environment/runtime/podman/extras'
