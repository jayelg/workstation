#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/network/common
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'mtr' 'tcpdump' 'traceroute' 'whois'

install_packages 'nmap-ncat'
