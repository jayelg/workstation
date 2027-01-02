#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/cli/extra
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'bat' 'btop' 'direnv' 'fd-find' 'fzf' 'jq' 'ncdu' 'ripgrep' 'zoxide'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'cli/extra'
