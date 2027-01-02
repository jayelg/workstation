#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/trivalent
export COMPONENT_DIR

if [ -f /etc/yum.repos.d/secureblue.repo ]; then
    echo "repo secureblue is already configured"
else
    source /ctx/components/trivalent/repo.sh
fi

source /ctx/lib/packages.helper.sh

BUILDC_ENABLE_REPO='secureblue' install_packages 'trivalent' 'trivalent-qt6-ui' 'trivalent-selinux'

source /ctx/components/trivalent/component.sh

source /ctx/lib/witness.helper.sh
recheck_witnesses 'trivalent'
