#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/branding/logo
export COMPONENT_DIR

source /ctx/components/branding/logo/component.sh

source /ctx/lib/witness.helper.sh
recheck_witnesses 'branding/logo'
