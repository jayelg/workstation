# `workstation-studio` capability graph

GENERATED FILE, do not edit.

An arrow points from a provider to what needs it, dotted for `after`,
which orders the build without requiring anything. Layers build left to
right.
A thick arrow points from a component to what it lists or imports.

```mermaid
graph LR
    base["quay.io/fedora/fedora-bootc:45"]
    m0["build-environment/dnf"]
    m1["boot/plymouth"]
    m2["os-release"]
    m3["branding/boot-splash"]
    m4["boot/rebuild-initramfs"]
    m5["boot/uki"]
    m6["branding"]
    m7["kernel/devel"]
    m8["security/signature-policy"]
    m9["updates/auto-updates"]
    m10["system/zram-swap"]
    m11["system/nfs"]
    m12["system/mergerfs"]
    m13["system/disable-sshd"]
    m14["system/workarounds"]
    m15["system/menu/just"]
    m16["system/menu/just/runner"]
    m17["container-environment/runtime/podman/extras"]
    m18["media-codecs/rpm-fusion"]
    m19["media-codecs"]
    m20["desktop/kde-plasma"]
    m21["desktop/trim-kde"]
    m22["desktop/plasma-network-audio"]
    m23["desktop/plasma-disks"]
    m24["desktop/plasma-extra"]
    m25["flatpak"]
    m26["flatpak/install"]
    m27["flatpak/app/bitwarden"]
    m28["cli/common"]
    m29["cli/extra"]
    m30["cli/brew"]
    m31["cli/distrobox"]
    m32["dev/git"]
    m33["network/common"]
    m34["network/services"]
    m35["network/tailscale"]
    m36["vpn/mullvad"]
    m37["vpn/network-manager"]
    m38["hardware/hardware-tools"]
    m39["hardware/intel-wifi"]
    m40["hardware/logitech"]
    m41["hardware/yubikey"]
    m42["hardware/solaar"]
    m43["virt/libvirt"]
    m44["app/vscodium"]
    m45["app/filelight"]
    m46["apps/store/discover"]
    m47["trivalent"]
    m48["workstation"]
    m49["hardware/nvidia/common"]
    m50["hardware/nvidia/driver/fedora"]
    m51["hardware/nvidia/driver"]
    m52["workstation-studio"]
    base -->|"initramfs-generation"| m4
    base -->|"package-manager/dnf5"| m5
    base -->|"package-manager/dnf5"| m7
    base -->|"package-manager/dnf5"| m12
    base -->|"podman"| m17
    base -->|"package-manager/dnf5"| m18
    base -->|"package-manager/dnf5"| m19
    base -->|"package-manager/dnf5"| m21
    base -->|"package-manager/dnf5"| m35
    base -->|"package-manager/dnf5"| m36
    base -->|"package-manager/dnf5"| m44
    base -->|"package-manager/dnf5"| m46
    base -->|"package-manager/dnf5, selinux-policy"| m47
    base -->|"package-manager/dnf5"| m50
    m0 -->|"build-environment"| m1
    m0 -->|"build-environment"| m5
    m0 -->|"build-environment"| m9
    m0 -->|"build-environment"| m18
    m0 -->|"build-environment"| m19
    m0 -->|"build-environment"| m20
    m0 -->|"build-environment/dnf"| m35
    m0 -->|"build-environment/dnf"| m36
    m0 -->|"build-environment"| m41
    m0 -->|"build-environment/dnf"| m44
    m0 -->|"build-environment/dnf"| m46
    m0 -->|"build-environment"| m47
    m0 -->|"build-environment/dnf"| m50
    m1 -->|"plymouth"| m3
    m2 -.->|"initramfs-input"| m4
    m4 -->|"initramfs-rebuild"| m5
    m5 -.->|"secureboot-key"| m50
    m7 -->|"kernel-devel"| m50
    m8 -->|"signature-policy"| m9
    m15 -->|"just"| m16
    m18 -->|"media-codec-source"| m19
    m20 -->|"plasma-desktop"| m21
    m20 -.->|"plasma-desktop"| m21
    m20 -->|"plasma-desktop"| m22
    m20 -->|"plasma-desktop"| m23
    m20 -->|"plasma-desktop"| m24
    m20 -->|"graphical-session"| m27
    m20 -->|"graphical-session"| m36
    m20 -->|"plasma-desktop"| m37
    m20 -->|"graphical-session"| m44
    m20 -->|"plasma-desktop"| m46
    m20 -->|"graphical-session"| m47
    m25 -->|"flatpak"| m26
    m25 -->|"flatpak"| m27
    m25 -->|"flatpak"| m46
    m25 -->|"flatpak"| m47
    base ==>|"imports"| m0
    m1 ==>|"imports"| m4
    m5 ==>|"imports"| m4
    m6 ==>|"imports"| m2
    m6 ==>|"imports"| m3
    m15 ==>|"imports"| m16
    m25 ==>|"imports"| m26
    m48 ==>|"imports"| base
    m48 ==>|"imports"| m5
    m48 ==>|"imports"| m1
    m48 ==>|"imports"| m6
    m48 ==>|"imports"| m7
    m48 ==>|"imports"| m8
    m48 ==>|"imports"| m9
    m48 ==>|"imports"| m10
    m48 ==>|"imports"| m11
    m48 ==>|"imports"| m12
    m48 ==>|"imports"| m13
    m48 ==>|"imports"| m14
    m48 ==>|"imports"| m15
    m48 ==>|"imports"| m16
    m48 ==>|"imports"| m17
    m48 ==>|"imports"| m19
    m48 ==>|"imports"| m18
    m48 ==>|"imports"| m20
    m48 ==>|"imports"| m21
    m48 ==>|"imports"| m22
    m48 ==>|"imports"| m23
    m48 ==>|"imports"| m24
    m48 ==>|"imports"| m25
    m48 ==>|"imports"| m27
    m48 ==>|"imports"| m28
    m48 ==>|"imports"| m29
    m48 ==>|"imports"| m30
    m48 ==>|"imports"| m31
    m48 ==>|"imports"| m32
    m48 ==>|"imports"| m33
    m48 ==>|"imports"| m34
    m48 ==>|"imports"| m35
    m48 ==>|"imports"| m36
    m48 ==>|"imports"| m37
    m48 ==>|"imports"| m38
    m48 ==>|"imports"| m39
    m48 ==>|"imports"| m40
    m48 ==>|"imports"| m41
    m48 ==>|"imports"| m42
    m48 ==>|"imports"| m43
    m48 ==>|"imports"| m44
    m48 ==>|"imports"| m45
    m48 ==>|"imports"| m46
    m48 ==>|"imports"| m47
    m50 ==>|"imports"| m49
    m51 ==>|"imports"| m50
    m52 ==>|"lists"| m48
    m52 ==>|"lists"| m6
    m52 ==>|"lists"| m51
```

## Capabilities

| Name | Kind | Provided by | Required by | After |
|---|---|---|---|---|
| `apparmor-policy` | capability |  |  | `hardware/yubikey` |
| `base-image` | capability | `base` |  |  |
| `boot-chain-uki` | file | `boot/uki` |  |  |
| `bootc` | capability | `base` |  |  |
| `bootupctl` | capability | `base` |  |  |
| `build-environment` | capability | `build-environment/dnf` | `boot/plymouth`, `boot/uki`, `updates/auto-updates`, `media-codecs/rpm-fusion`, `media-codecs`, `desktop/kde-plasma`, `hardware/yubikey`, `trivalent` |  |
| `build-environment/dnf` | capability | `build-environment/dnf` | `network/tailscale`, `vpn/mullvad`, `app/vscodium`, `apps/store/discover`, `hardware/nvidia/driver/fedora` |  |
| `build-environment/enablerepo` | capability | `build-environment/dnf` |  |  |
| `build-environment/package-groups` | capability | `build-environment/dnf` |  |  |
| `container-runtime` | capability | `base` |  |  |
| `cosign-key` | file | `security/signature-policy` |  |  |
| `crun` | capability | `base` |  |  |
| `display-manager` | capability | `desktop/kde-plasma` |  |  |
| `distro/fedora` | capability | `base` |  |  |
| `flatpak` | file | `flatpak` | `flatpak/install`, `flatpak/app/bitwarden`, `apps/store/discover`, `trivalent` |  |
| `graphical-session` | capability | `desktop/kde-plasma` | `flatpak/app/bitwarden`, `vpn/mullvad`, `app/vscodium`, `trivalent` |  |
| `initramfs-generation` | capability | `base` | `boot/rebuild-initramfs` |  |
| `initramfs-input` | capability | `os-release` |  | `boot/rebuild-initramfs` |
| `initramfs-rebuild` | capability | `boot/rebuild-initramfs` | `boot/uki` |  |
| `just` | file | `system/menu/just` | `system/menu/just/runner` |  |
| `kernel` | capability |  |  | `boot/rebuild-initramfs`, `kernel/devel` |
| `kernel-devel` | file, build only | `kernel/devel` | `hardware/nvidia/driver/fedora` |  |
| `libvirt` | file | `virt/libvirt` |  |  |
| `lineage/fedora` | capability | `base` |  |  |
| `luks-initramfs` | capability | `base` |  |  |
| `media-codec-source` | capability | `media-codecs/rpm-fusion` | `media-codecs` |  |
| `nvidia-driver` | file | `hardware/nvidia/driver/fedora` |  |  |
| `nvidia-kmod` | file | `hardware/nvidia/driver/fedora` |  |  |
| `os-release` | capability | `os-release` |  |  |
| `package-manager/dnf5` | capability | `base` | `boot/uki`, `kernel/devel`, `system/mergerfs`, `media-codecs/rpm-fusion`, `media-codecs`, `desktop/trim-kde`, `network/tailscale`, `vpn/mullvad`, `app/vscodium`, `apps/store/discover`, `trivalent`, `hardware/nvidia/driver/fedora` |  |
| `pcr-key` | file | `boot/uki` |  |  |
| `plasma-desktop` | file | `desktop/kde-plasma` | `desktop/trim-kde`, `desktop/plasma-network-audio`, `desktop/plasma-disks`, `desktop/plasma-extra`, `vpn/network-manager`, `apps/store/discover` | `desktop/trim-kde` |
| `plymouth` | file | `boot/plymouth` | `branding/boot-splash` |  |
| `podman` | capability | `base` | `container-environment/runtime/podman/extras` |  |
| `rechunking` | capability | `base` |  |  |
| `rpm` | capability | `base` |  |  |
| `rpm-fusion` | capability | `media-codecs/rpm-fusion` |  |  |
| `secureboot-key` | file | `boot/uki` |  | `hardware/nvidia/driver/fedora` |
| `selinux-policy` | capability | `base` | `trivalent` |  |
| `signature-policy` | capability | `security/signature-policy` | `updates/auto-updates` |  |
| `ssh` | capability | `base` |  |  |
| `wayland` | capability | `desktop/kde-plasma` |  |  |

## Skipped

Each of these components is a fallback. The base or another component provides
every capability that the component marks `role="fallback"`. The build leaves
out a skipped component.

| Component | Present from |
|---|---|
| `container-environment/runtime/podman` | `podman` from `base-image/fedora-bootc` |
| `media-codecs/fedora-free` | `media-codec-source` from `media-codecs/rpm-fusion` |

## Imports

| Component | By | How |
|---|---|---|
| `build-environment/dnf` | `base-image/fedora-bootc` | imports |
| `boot/rebuild-initramfs` | `boot/plymouth` | imports |
| `boot/rebuild-initramfs` | `boot/uki` | imports |
| `os-release` | `branding` | imports |
| `branding/boot-splash` | `branding` | imports |
| `system/menu/just/runner` | `system/menu/just` | imports |
| `flatpak/install` | `flatpak` | imports |
| `base-image/fedora-bootc` | `workstation` | imports |
| `boot/uki` | `workstation` | imports |
| `boot/plymouth` | `workstation` | imports |
| `branding` | `workstation` | imports |
| `kernel/devel` | `workstation` | imports |
| `security/signature-policy` | `workstation` | imports |
| `updates/auto-updates` | `workstation` | imports |
| `system/zram-swap` | `workstation` | imports |
| `system/nfs` | `workstation` | imports |
| `system/mergerfs` | `workstation` | imports |
| `system/disable-sshd` | `workstation` | imports |
| `system/workarounds` | `workstation` | imports |
| `system/menu/just` | `workstation` | imports |
| `system/menu/just/runner` | `workstation` | imports |
| `container-environment/runtime/podman/extras` | `workstation` | imports |
| `media-codecs` | `workstation` | imports |
| `media-codecs/rpm-fusion` | `workstation` | imports |
| `desktop/kde-plasma` | `workstation` | imports |
| `desktop/trim-kde` | `workstation` | imports |
| `desktop/plasma-network-audio` | `workstation` | imports |
| `desktop/plasma-disks` | `workstation` | imports |
| `desktop/plasma-extra` | `workstation` | imports |
| `flatpak` | `workstation` | imports |
| `flatpak/app/bitwarden` | `workstation` | imports |
| `cli/common` | `workstation` | imports |
| `cli/extra` | `workstation` | imports |
| `cli/brew` | `workstation` | imports |
| `cli/distrobox` | `workstation` | imports |
| `dev/git` | `workstation` | imports |
| `network/common` | `workstation` | imports |
| `network/services` | `workstation` | imports |
| `network/tailscale` | `workstation` | imports |
| `vpn/mullvad` | `workstation` | imports |
| `vpn/network-manager` | `workstation` | imports |
| `hardware/hardware-tools` | `workstation` | imports |
| `hardware/intel-wifi` | `workstation` | imports |
| `hardware/logitech` | `workstation` | imports |
| `hardware/yubikey` | `workstation` | imports |
| `hardware/solaar` | `workstation` | imports |
| `virt/libvirt` | `workstation` | imports |
| `app/vscodium` | `workstation` | imports |
| `app/filelight` | `workstation` | imports |
| `apps/store/discover` | `workstation` | imports |
| `trivalent` | `workstation` | imports |
| `hardware/nvidia/common` | `hardware/nvidia/driver/fedora` | imports |
| `hardware/nvidia/driver/fedora` | `hardware/nvidia/driver` | imports |
| `workstation` | `workstation-studio` | lists |
| `branding` | `workstation-studio` | lists |
| `hardware/nvidia/driver` | `workstation-studio` | lists |
