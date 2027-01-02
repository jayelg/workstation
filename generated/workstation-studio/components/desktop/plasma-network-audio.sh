#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/desktop/plasma-network-audio
export COMPONENT_DIR

export ASSET_PLASMA_NETWORK_AUDIO_VERSION="v0.1-alpha.1"
export ASSET_PLASMA_NETWORK_AUDIO_URL="https://github.com/johngrantdev/plasma-network-audio/releases/download/v0.1-alpha.1/plasma-network-audio-0.1-0.alpha_1.fc44.x86_64.rpm"
export ASSET_PLASMA_NETWORK_AUDIO_SHA256="685cffb92549d8eb8c31e598782ae29c99f859bfd8adef842ee9ee8821864b4e"

source /ctx/components/desktop/plasma-network-audio/component.sh

source /ctx/lib/witness.helper.sh
recheck_witnesses 'desktop/plasma-network-audio'
