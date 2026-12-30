#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/base-image/fedora-bootc
export COMPONENT_DIR

export OPT_VERSION="45"

# ---- witness for initramfs-generation ----
if [ ! -e '/usr/bin/dracut' ]; then
    echo "component base-image/fedora-bootc provides initramfs-generation, and its witness /usr/bin/dracut is missing" >&2
    exit 1
fi

# ---- witness for selinux-policy ----
if [ ! -e '/usr/sbin/semodule' ]; then
    echo "component base-image/fedora-bootc provides selinux-policy, and its witness /usr/sbin/semodule is missing" >&2
    exit 1
fi

# ---- witness for ssh ----
if [ ! -e '/usr/sbin/sshd' ]; then
    echo "component base-image/fedora-bootc provides ssh, and its witness /usr/sbin/sshd is missing" >&2
    exit 1
fi

# ---- witness for bootc ----
if [ ! -e '/usr/bin/bootc' ]; then
    echo "component base-image/fedora-bootc provides bootc, and its witness /usr/bin/bootc is missing" >&2
    exit 1
fi

# ---- witness for bootupctl ----
if [ ! -e '/usr/bin/bootupctl' ]; then
    echo "component base-image/fedora-bootc provides bootupctl, and its witness /usr/bin/bootupctl is missing" >&2
    exit 1
fi

# ---- witness for podman ----
if [ ! -e '/usr/bin/podman' ]; then
    echo "component base-image/fedora-bootc provides podman, and its witness /usr/bin/podman is missing" >&2
    exit 1
fi

# ---- witness for crun ----
if [ ! -e '/usr/bin/crun' ]; then
    echo "component base-image/fedora-bootc provides crun, and its witness /usr/bin/crun is missing" >&2
    exit 1
fi

# ---- witness for package-manager/dnf5 ----
if [ ! -e '/usr/bin/dnf5' ]; then
    echo "component base-image/fedora-bootc provides package-manager/dnf5, and its witness /usr/bin/dnf5 is missing" >&2
    exit 1
fi
