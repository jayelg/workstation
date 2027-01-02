#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/vpn/mullvad
export COMPONENT_DIR

export ASSET_REPO_KEY_VERSION="stable"
export ASSET_REPO_KEY_URL="https://repository.mullvad.net/rpm/mullvad-keyring.asc"
export ASSET_REPO_KEY_SHA256="67cee5d3e6d566c121c2c812d594ba673aaf73e6a679ab6d254f03e8210c49d1"

source /ctx/components/vpn/mullvad/repo.sh

source /ctx/lib/packages.helper.sh

BUILDC_ENABLE_REPO='mullvad-stable' install_packages 'mullvad-vpn'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'vpn/mullvad'
