#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/media-codecs/fedora-free
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'ffmpeg-free'
