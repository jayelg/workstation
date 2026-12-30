#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

COMPONENT_DIR=/ctx/components/desktop/kde-plasma
export COMPONENT_DIR

source /ctx/lib/packages.helper.sh

install_packages 'plasma-desktop' 'plasma-workspace' 'plasma-workspace-wallpapers' 'kscreen' 'breeze-icon-theme' 'xdg-desktop-portal-kde' 'plasma-nm' 'plasma-pa' 'plasma-systemmonitor' 'bluedevil' 'plasma-browser-integration' 'plasma-firewall' 'dolphin' 'konsole' 'ark' 'kate' 'ksystemlog' 'kamera' 'gvfs' 'gvfs-fuse' 'firewalld' 'accountsservice' 'tuned' 'tuned-ppd' 'thermald' 'switcheroo-control' 'udisks2' 'upower' 'xdg-user-dirs' 'pipewire' 'wireplumber' 'bluez' 'pinentry-qt'

install_packages 'plasma-login-manager' 'kcm-plasmalogin' 'plasma-setup' 'kwin' 'kscreenlocker' 'plasma-breeze' 'kde-gtk-config' 'kde-settings-plasmalogin' 'kde-settings-pulseaudio' 'polkit-kde' 'pam-kwallet' 'kwalletmanager5' 'plasma-print-manager' 'plasma-firewall-firewalld' 'spectacle' 'kate-plugins' 'kate-krunner-plugin' 'gvfs-client' 'input-remapper' 'systemd-oomd-defaults' 'pipewire-pulseaudio' 'NetworkManager-wifi' 'NetworkManager-bluetooth' 'wpa_supplicant'

source /ctx/components/desktop/kde-plasma/component.sh
