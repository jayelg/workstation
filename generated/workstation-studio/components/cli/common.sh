#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/cli/common
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'bash-completion' 'bc' 'htop' 'pv' 'rsync' 'tmux' 'tree' 'wl-clipboard' 'zip'

install_packages '7zip-standalone' 'bsdunzip' 'vim-enhanced'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'cli/common'
