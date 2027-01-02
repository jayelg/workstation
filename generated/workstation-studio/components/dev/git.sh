#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/dev/git
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'git' 'git-delta' 'git-lfs'

install_packages 'git-credential-libsecret'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'dev/git'
