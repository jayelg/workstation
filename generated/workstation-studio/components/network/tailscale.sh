#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/network/tailscale
export COMPONENT_DIR

if [ -f /etc/yum.repos.d/tailscale-stable.repo ]; then
    echo "repo tailscale-stable is already configured"
else
    source /ctx/components/network/tailscale/fedora/repo.sh
fi

source /ctx/lib/packages.helper.sh

BUILDC_ENABLE_REPO='tailscale-stable' install_packages 'tailscale'

source /ctx/components/network/tailscale/fedora/component.sh

source /ctx/lib/witness.helper.sh
recheck_witnesses 'network/tailscale'
