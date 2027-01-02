#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/media-codecs/rpm-fusion
export COMPONENT_DIR

source /ctx/components/media-codecs/rpm-fusion/repo.sh

source /ctx/lib/packages.helper.sh

install_packages 'ffmpeg' 'ffmpeg-libs'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'media-codecs/rpm-fusion'
