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
    m1["boot/uki"]
    m2["boot/plymouth"]
    m3["kernel/devel"]
    m4["security/signature-policy"]
    m5["updates/auto-updates"]
    m6["system/zram-swap"]
    m7["system/nfs"]
    m8["system/mergerfs"]
    m9["system/disable-sshd"]
    m10["system/workarounds"]
    m11["system/menu/just"]
    m12["system/menu/just/runner"]
    m13["container-environment/runtime/podman/extras"]
    m14["desktop/kde-plasma"]
    m15["desktop/trim-kde"]
    m16["desktop/plasma-network-audio"]
    m17["flatpak"]
    m18["desktop/discover"]
    m19["flatpak/install"]
    m20["flatpak/app/bitwarden"]
    m21["media-codecs/fedora-free"]
    m22["media-codecs"]
    m23["cli/common"]
    m24["cli/extra"]
    m25["cli/brew"]
    m26["cli/distrobox"]
    m27["dev/git"]
    m28["network/common"]
    m29["network/services"]
    m30["network/tailscale"]
    m31["vpn/mullvad"]
    m32["hardware/hardware-tools"]
    m33["hardware/intel-wifi"]
    m34["hardware/logitech"]
    m35["hardware/yubikey"]
    m36["hardware/solaar"]
    m37["virt/libvirt-x86"]
    m38["app/vscodium"]
    m39["trivalent"]
    m40["workstation"]
    m41["os-release"]
    m42["hardware/nvidia/common"]
    m43["hardware/nvidia/driver-fedora"]
    m44["hardware/nvidia"]
    m45["workstation-studio"]
    base -->|"initramfs-generation, package-manager/dnf5"| m1
    base -->|"package-manager/dnf5"| m3
    base -->|"package-manager/dnf5"| m8
    base -->|"podman"| m13
    base -->|"package-manager/dnf5"| m15
    base -->|"package-manager/dnf5"| m18
    base -->|"package-manager/dnf5"| m22
    base -->|"package-manager/dnf5"| m30
    base -->|"package-manager/dnf5"| m31
    base -->|"package-manager/dnf5"| m38
    base -->|"package-manager/dnf5, selinux-policy"| m39
    base -->|"package-manager/dnf5"| m43
    m0 -->|"build-environment"| m1
    m0 -->|"build-environment"| m2
    m0 -->|"build-environment"| m5
    m0 -->|"build-environment"| m14
    m0 -->|"build-environment"| m21
    m0 -->|"build-environment"| m22
    m0 -->|"build-environment, build-environment/dnf"| m30
    m0 -->|"build-environment/dnf"| m31
    m0 -->|"build-environment"| m35
    m0 -->|"build-environment, build-environment/dnf"| m38
    m0 -->|"build-environment"| m39
    m0 -->|"build-environment/dnf"| m43
    m1 -.->|"secureboot-key"| m43
    m3 -->|"kernel-devel"| m43
    m4 -->|"signature-policy"| m5
    m11 -->|"just"| m12
    m14 -->|"plasma-desktop"| m15
    m14 -.->|"plasma-desktop"| m15
    m14 -->|"plasma-desktop"| m16
    m14 -->|"plasma-desktop"| m18
    m14 -->|"graphical-session"| m20
    m14 -->|"graphical-session"| m31
    m14 -->|"graphical-session"| m38
    m14 -->|"graphical-session"| m39
    m17 -->|"flatpak"| m18
    m17 -->|"flatpak"| m19
    m17 -->|"flatpak"| m20
    m17 -->|"flatpak"| m39
    base ==>|"imports"| m0
    m11 ==>|"imports"| m12
    m17 ==>|"imports"| m19
    m22 ==>|"imports"| m21
    m40 ==>|"imports"| base
    m40 ==>|"imports"| m1
    m40 ==>|"imports"| m2
    m40 ==>|"imports"| m3
    m40 ==>|"imports"| m4
    m40 ==>|"imports"| m5
    m40 ==>|"imports"| m6
    m40 ==>|"imports"| m7
    m40 ==>|"imports"| m8
    m40 ==>|"imports"| m9
    m40 ==>|"imports"| m10
    m40 ==>|"imports"| m11
    m40 ==>|"imports"| m12
    m40 ==>|"imports"| m13
    m40 ==>|"imports"| m14
    m40 ==>|"imports"| m15
    m40 ==>|"imports"| m18
    m40 ==>|"imports"| m16
    m40 ==>|"imports"| m17
    m40 ==>|"imports"| m20
    m40 ==>|"imports"| m22
    m40 ==>|"imports"| m23
    m40 ==>|"imports"| m24
    m40 ==>|"imports"| m25
    m40 ==>|"imports"| m26
    m40 ==>|"imports"| m27
    m40 ==>|"imports"| m28
    m40 ==>|"imports"| m29
    m40 ==>|"imports"| m30
    m40 ==>|"imports"| m31
    m40 ==>|"imports"| m32
    m40 ==>|"imports"| m33
    m40 ==>|"imports"| m34
    m40 ==>|"imports"| m35
    m40 ==>|"imports"| m36
    m40 ==>|"imports"| m37
    m40 ==>|"imports"| m38
    m40 ==>|"imports"| m39
    m43 ==>|"imports"| m42
    m44 ==>|"imports"| m43
    m45 ==>|"lists"| m40
    m45 ==>|"lists"| m41
    m45 ==>|"lists"| m44
    m45 ==>|"lists"| m43
```

## Capabilities

| Name | Kind | Provided by | Required by | After |
|---|---|---|---|---|
| `apparmor-policy` | capability |  |  | `hardware/yubikey` |
| `base-image` | capability | `base` |  |  |
| `boot-chain-uki` | file | `boot/uki` |  |  |
| `bootc` | capability | `base` |  |  |
| `bootupctl` | capability | `base` |  |  |
| `build-environment` | capability | `build-environment/dnf` | `boot/uki`, `boot/plymouth`, `updates/auto-updates`, `desktop/kde-plasma`, `media-codecs/fedora-free`, `media-codecs`, `network/tailscale`, `hardware/yubikey`, `app/vscodium`, `trivalent` |  |
| `build-environment/dnf` | capability | `build-environment/dnf` | `network/tailscale`, `vpn/mullvad`, `app/vscodium`, `hardware/nvidia/driver-fedora` |  |
| `build-environment/enablerepo` | capability | `build-environment/dnf` |  |  |
| `build-environment/package-groups` | capability | `build-environment/dnf` |  |  |
| `container-runtime` | capability | `base` |  |  |
| `cosign-key` | file | `security/signature-policy` |  |  |
| `crun` | capability | `base` |  |  |
| `display-manager` | capability | `desktop/kde-plasma` |  |  |
| `distro/fedora` | capability | `base` |  |  |
| `flatpak` | file | `flatpak` | `desktop/discover`, `flatpak/install`, `flatpak/app/bitwarden`, `trivalent` |  |
| `graphical-session` | capability | `desktop/kde-plasma` | `flatpak/app/bitwarden`, `vpn/mullvad`, `app/vscodium`, `trivalent` |  |
| `initramfs-generation` | capability | `base` | `boot/uki` |  |
| `just` | file | `system/menu/just` | `system/menu/just/runner` |  |
| `kernel` | capability |  |  | `kernel/devel` |
| `kernel-devel` | file, build only | `kernel/devel` | `hardware/nvidia/driver-fedora` |  |
| `lineage/fedora` | capability | `base` |  |  |
| `luks-initramfs` | capability | `base` |  |  |
| `nvidia-driver` | file | `hardware/nvidia/driver-fedora` |  |  |
| `nvidia-kmod` | file | `hardware/nvidia/driver-fedora` |  |  |
| `os-release` | capability | `os-release` |  |  |
| `package-manager/dnf5` | capability | `base` | `boot/uki`, `kernel/devel`, `system/mergerfs`, `desktop/trim-kde`, `desktop/discover`, `media-codecs`, `network/tailscale`, `vpn/mullvad`, `app/vscodium`, `trivalent`, `hardware/nvidia/driver-fedora` |  |
| `pcr-key` | file | `boot/uki` |  |  |
| `plasma-desktop` | file | `desktop/kde-plasma` | `desktop/trim-kde`, `desktop/plasma-network-audio`, `desktop/discover` | `desktop/trim-kde` |
| `plymouth` | file | `boot/plymouth` |  |  |
| `podman` | capability | `base` | `container-environment/runtime/podman/extras` |  |
| `rechunking` | capability | `base` |  |  |
| `rpm` | capability | `base` |  |  |
| `secureboot-key` | file | `boot/uki` |  | `hardware/nvidia/driver-fedora` |
| `selinux-policy` | capability | `base` | `trivalent` |  |
| `signature-policy` | capability | `security/signature-policy` | `updates/auto-updates` |  |
| `ssh` | capability | `base` |  |  |
| `wayland` | capability | `desktop/kde-plasma` |  |  |

## Skipped

Each of these components marks its capabilities `replace=#false`. The base or
an earlier component provides every one of them. Nothing builds a skipped
component.

| Component | Present from |
|---|---|
| `container-environment/runtime/podman` | `podman` from `base-image/fedora-bootc` |

## Imports

| Component | By | How |
|---|---|---|
| `build-environment/dnf` | `base-image/fedora-bootc` | imports |
| `system/menu/just/runner` | `system/menu/just` | imports |
| `flatpak/install` | `flatpak` | imports |
| `media-codecs/fedora-free` | `media-codecs` | imports |
| `base-image/fedora-bootc` | `workstation` | imports |
| `boot/uki` | `workstation` | imports |
| `boot/plymouth` | `workstation` | imports |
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
| `desktop/kde-plasma` | `workstation` | imports |
| `desktop/trim-kde` | `workstation` | imports |
| `desktop/discover` | `workstation` | imports |
| `desktop/plasma-network-audio` | `workstation` | imports |
| `flatpak` | `workstation` | imports |
| `flatpak/app/bitwarden` | `workstation` | imports |
| `media-codecs` | `workstation` | imports |
| `cli/common` | `workstation` | imports |
| `cli/extra` | `workstation` | imports |
| `cli/brew` | `workstation` | imports |
| `cli/distrobox` | `workstation` | imports |
| `dev/git` | `workstation` | imports |
| `network/common` | `workstation` | imports |
| `network/services` | `workstation` | imports |
| `network/tailscale` | `workstation` | imports |
| `vpn/mullvad` | `workstation` | imports |
| `hardware/hardware-tools` | `workstation` | imports |
| `hardware/intel-wifi` | `workstation` | imports |
| `hardware/logitech` | `workstation` | imports |
| `hardware/yubikey` | `workstation` | imports |
| `hardware/solaar` | `workstation` | imports |
| `virt/libvirt-x86` | `workstation` | imports |
| `app/vscodium` | `workstation` | imports |
| `trivalent` | `workstation` | imports |
| `hardware/nvidia/common` | `hardware/nvidia/driver-fedora` | imports |
| `hardware/nvidia/driver-fedora` | `hardware/nvidia` | imports |
| `workstation` | `workstation-studio` | lists |
| `os-release` | `workstation-studio` | lists |
| `hardware/nvidia` | `workstation-studio` | lists |
| `hardware/nvidia/driver-fedora` | `workstation-studio` | lists |
