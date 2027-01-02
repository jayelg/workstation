#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/security/signature-policy
export COMPONENT_DIR

install -D -m 0644 -- '/ctx/keys/etc/pki/containers/cosign.pub' '/etc/pki/containers/cosign.pub'

source /ctx/lib/witness.helper.sh
recheck_witnesses 'security/signature-policy'
