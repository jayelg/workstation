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
    m3["branding"]
    m4["kernel/devel"]
    m5["security/signature-policy"]
    m6["updates/auto-updates"]
    m7["system/zram-swap"]
    m8["system/nfs"]
    m9["system/mergerfs"]
    m10["system/disable-sshd"]
    m11["system/workarounds"]
    m12["system/menu/just"]
    m13["system/menu/just/runner"]
    m14["container-environment/runtime/podman/extras"]
    m15["media-codecs/rpm-fusion"]
    m16["media-codecs"]
    m17["desktop/kde-plasma"]
    m18["branding/logo"]
    m19["branding/boot-splash"]
    m20["boot/rebuild-initramfs"]
    m21["boot/uki"]
    m22["desktop/trim-kde"]
    m23["desktop/plasma-network-audio"]
    m24["desktop/plasma-disks"]
    m25["desktop/plasma-extra"]
    m26["flatpak"]
    m27["flatpak/install"]
    m28["flatpak/app/bitwarden"]
    m29["cli/common"]
    m30["cli/extra"]
    m31["cli/brew"]
    m32["cli/distrobox"]
    m33["dev/git"]
    m34["network/common"]
    m35["network/services"]
    m36["network/tailscale"]
    m37["vpn/mullvad"]
    m38["vpn/network-manager"]
    m39["hardware/hardware-tools"]
    m40["hardware/intel-wifi"]
    m41["hardware/logitech"]
    m42["hardware/yubikey"]
    m43["hardware/solaar"]
    m44["virt/libvirt"]
    m45["app/vscodium"]
    m46["app/filelight"]
    m47["app/kde-connect"]
    m48["apps/store/discover"]
    m49["trivalent"]
    m50["workstation"]
    m51["hardware/nvidia/common"]
    m52["hardware/nvidia/driver/fedora"]
    m53["hardware/nvidia/driver"]
    m54["workstation-studio"]
    base -->|"package-manager/dnf5"| m4
    base -->|"package-manager/dnf5"| m9
    base -->|"podman"| m14
    base -->|"package-manager/dnf5"| m15
    base -->|"package-manager/dnf5"| m16
    base -->|"package-manager/dnf5"| m18
    base -->|"initramfs-generation"| m20
    base -->|"package-manager/dnf5"| m21
    base -->|"package-manager/dnf5"| m22
    base -->|"package-manager/dnf5"| m36
    base -->|"package-manager/dnf5"| m37
    base -->|"package-manager/dnf5"| m45
    base -->|"package-manager/dnf5"| m48
    base -->|"package-manager/dnf5, selinux-policy"| m49
    base -->|"package-manager/dnf5"| m52
    m0 -->|"build-environment"| m1
    m0 -->|"build-environment"| m6
    m0 -->|"build-environment"| m15
    m0 -->|"build-environment"| m16
    m0 -->|"build-environment"| m17
    m0 -->|"build-environment"| m21
    m0 -->|"build-environment/dnf"| m36
    m0 -->|"build-environment/dnf"| m37
    m0 -->|"build-environment"| m42
    m0 -->|"build-environment/dnf"| m45
    m0 -->|"build-environment/dnf"| m48
    m0 -->|"build-environment"| m49
    m0 -->|"build-environment/dnf"| m52
    m1 -->|"plymouth"| m19
    m2 -.->|"initramfs-input"| m20
    m4 -->|"kernel-devel"| m52
    m5 -->|"signature-policy"| m6
    m12 -->|"just"| m13
    m15 -->|"media-codec-source"| m16
    m17 -->|"plasma-desktop"| m18
    m17 -.->|"plasma-desktop"| m18
    m17 -->|"plasma-desktop"| m22
    m17 -.->|"plasma-desktop"| m22
    m17 -->|"plasma-desktop"| m23
    m17 -->|"plasma-desktop"| m24
    m17 -->|"plasma-desktop"| m25
    m17 -->|"graphical-session"| m28
    m17 -->|"graphical-session"| m37
    m17 -->|"plasma-desktop"| m38
    m17 -->|"graphical-session"| m45
    m17 -->|"plasma-desktop"| m47
    m17 -->|"plasma-desktop"| m48
    m17 -->|"graphical-session"| m49
    m18 -.->|"branding-logo"| m19
    m20 -->|"initramfs-rebuild"| m21
    m21 -.->|"secureboot-key"| m52
    m26 -->|"flatpak"| m27
    m26 -->|"flatpak"| m28
    m26 -->|"flatpak"| m48
    m26 -->|"flatpak"| m49
    base ==>|"imports"| m0
    m1 ==>|"imports"| m20
    m3 ==>|"imports"| m2
    m3 ==>|"imports"| m18
    m3 ==>|"imports"| m19
    m12 ==>|"imports"| m13
    m21 ==>|"imports"| m20
    m26 ==>|"imports"| m27
    m50 ==>|"imports"| base
    m50 ==>|"imports"| m21
    m50 ==>|"imports"| m1
    m50 ==>|"imports"| m3
    m50 ==>|"imports"| m4
    m50 ==>|"imports"| m5
    m50 ==>|"imports"| m6
    m50 ==>|"imports"| m7
    m50 ==>|"imports"| m8
    m50 ==>|"imports"| m9
    m50 ==>|"imports"| m10
    m50 ==>|"imports"| m11
    m50 ==>|"imports"| m12
    m50 ==>|"imports"| m13
    m50 ==>|"imports"| m14
    m50 ==>|"imports"| m16
    m50 ==>|"imports"| m15
    m50 ==>|"imports"| m17
    m50 ==>|"imports"| m22
    m50 ==>|"imports"| m23
    m50 ==>|"imports"| m24
    m50 ==>|"imports"| m25
    m50 ==>|"imports"| m26
    m50 ==>|"imports"| m28
    m50 ==>|"imports"| m29
    m50 ==>|"imports"| m30
    m50 ==>|"imports"| m31
    m50 ==>|"imports"| m32
    m50 ==>|"imports"| m33
    m50 ==>|"imports"| m34
    m50 ==>|"imports"| m35
    m50 ==>|"imports"| m36
    m50 ==>|"imports"| m37
    m50 ==>|"imports"| m38
    m50 ==>|"imports"| m39
    m50 ==>|"imports"| m40
    m50 ==>|"imports"| m41
    m50 ==>|"imports"| m42
    m50 ==>|"imports"| m43
    m50 ==>|"imports"| m44
    m50 ==>|"imports"| m45
    m50 ==>|"imports"| m46
    m50 ==>|"imports"| m47
    m50 ==>|"imports"| m48
    m50 ==>|"imports"| m49
    m52 ==>|"imports"| m51
    m53 ==>|"imports"| m52
    m54 ==>|"lists"| m50
    m54 ==>|"lists"| m3
    m54 ==>|"lists"| m53
```

## Capabilities

| Name | Kind | Provided by | Required by | After |
|---|---|---|---|---|
| `apparmor-policy` | capability |  |  | `hardware/yubikey` |
| `base-image` | capability | `base` |  |  |
| `boot-chain-uki` | file | `boot/uki` |  |  |
| `bootc` | capability | `base` |  |  |
| `bootupctl` | capability | `base` |  |  |
| `branding-logo` | capability | `branding/logo` |  | `branding/boot-splash` |
| `build-environment` | capability | `build-environment/dnf` | `boot/plymouth`, `updates/auto-updates`, `media-codecs/rpm-fusion`, `media-codecs`, `desktop/kde-plasma`, `boot/uki`, `hardware/yubikey`, `trivalent` |  |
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
| `kernel` | capability |  |  | `kernel/devel`, `boot/rebuild-initramfs` |
| `kernel-devel` | file, build only | `kernel/devel` | `hardware/nvidia/driver/fedora` |  |
| `libvirt` | file | `virt/libvirt` |  |  |
| `lineage/fedora` | capability | `base` |  |  |
| `luks-initramfs` | capability | `base` |  |  |
| `media-codec-source` | capability | `media-codecs/rpm-fusion` | `media-codecs` |  |
| `nvidia-driver` | file | `hardware/nvidia/driver/fedora` |  |  |
| `nvidia-kmod` | file | `hardware/nvidia/driver/fedora` |  |  |
| `os-release` | capability | `os-release` |  |  |
| `package-manager/dnf5` | capability | `base` | `kernel/devel`, `system/mergerfs`, `media-codecs/rpm-fusion`, `media-codecs`, `branding/logo`, `boot/uki`, `desktop/trim-kde`, `network/tailscale`, `vpn/mullvad`, `app/vscodium`, `apps/store/discover`, `trivalent`, `hardware/nvidia/driver/fedora` |  |
| `pcr-key` | file | `boot/uki` |  |  |
| `plasma-desktop` | file | `desktop/kde-plasma` | `branding/logo`, `desktop/trim-kde`, `desktop/plasma-network-audio`, `desktop/plasma-disks`, `desktop/plasma-extra`, `vpn/network-manager`, `app/kde-connect`, `apps/store/discover` | `branding/logo`, `desktop/trim-kde` |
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
| `os-release` | `branding` | imports |
| `branding/logo` | `branding` | imports |
| `branding/boot-splash` | `branding` | imports |
| `system/menu/just/runner` | `system/menu/just` | imports |
| `boot/rebuild-initramfs` | `boot/uki` | imports |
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
| `app/kde-connect` | `workstation` | imports |
| `apps/store/discover` | `workstation` | imports |
| `trivalent` | `workstation` | imports |
| `hardware/nvidia/common` | `hardware/nvidia/driver/fedora` | imports |
| `hardware/nvidia/driver/fedora` | `hardware/nvidia/driver` | imports |
| `workstation` | `workstation-studio` | lists |
| `branding` | `workstation-studio` | lists |
| `hardware/nvidia/driver` | `workstation-studio` | lists |
