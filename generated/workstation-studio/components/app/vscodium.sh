#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/app/vscodium
export COMPONENT_DIR

if [ -f /etc/yum.repos.d/vscodium.repo ]; then
    echo "repo vscodium is already configured"
else
    source /ctx/components/app/vscodium/fedora/repo.sh
fi

source /ctx/lib/packages.helper.sh

BUILDC_ENABLE_REPO='vscodium' install_packages 'codium'

source /ctx/components/app/vscodium/fedora/component.sh

source /ctx/lib/witness.helper.sh
recheck_witnesses 'app/vscodium'
