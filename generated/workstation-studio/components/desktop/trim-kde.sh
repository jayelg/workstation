#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/desktop/trim-kde
export COMPONENT_DIR

source /ctx/components/desktop/trim-kde/component.sh

source /ctx/lib/witness.helper.sh
recheck_witnesses 'desktop/trim-kde'
