# The base image ships a finished initramfs.
# The UKI build copies that file, so Plymouth and the dracut modules of this image need a rebuild.
kver=$(ls /usr/lib/modules)
initramfs="/usr/lib/modules/${kver}/initramfs.img"
DRACUT_NO_XATTR=1 dracut --force --kver "$kver" "$initramfs"

listing=$(lsinitrd "$initramfs")
for path in usr/lib/bootc/initramfs-setup usr/bin/systemd-cryptsetup usr/bin/plymouth \
    'usr/lib/systemd/system/dev-gpt\x2dauto\x2droot.device.d/50-wait-for-pin.conf'; do
    if ! grep -qF " ${path}" <<< "$listing"; then
        echo "the initramfs carries no ${path}" >&2
        exit 1
    fi
done
