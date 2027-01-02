#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/flatpak/app/bitwarden
export COMPONENT_DIR

mkdir -p /usr/share/flatpak-defaults/apps.list.d
cat /ctx/components/flatpak/app/bitwarden/flatpaks.list > /usr/share/flatpak-defaults/apps.list.d/0500-flatpak-app-bitwarden.part

source /ctx/lib/witness.helper.sh
recheck_witnesses 'flatpak/app/bitwarden'
