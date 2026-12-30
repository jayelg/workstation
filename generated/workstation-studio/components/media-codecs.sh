#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/media-codecs
export COMPONENT_DIR

export OPT_REPO="fedora-free"

source /ctx/lib/packages.helper.sh

install_packages 'libva-utils' 'pipewire-config-raop' 'pipewire-gstreamer' 'pipewire-utils'

source /ctx/components/media-codecs/component.sh
