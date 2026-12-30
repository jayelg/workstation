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
    m8["system/disable-sshd"]
    m9["system/workarounds"]
    m10["system/menu/just"]
    m11["system/menu/just/runner"]
    m12["container-environment/runtime/podman/extras"]
    m13["desktop/kde-plasma"]
    m14["desktop/trim-kde"]
    m15["desktop/plasma-network-audio"]
    m16["flatpak"]
    m17["flatpak/install"]
    m18["flatpak/app/bazaar"]
    m19["flatpak/app/bitwarden"]
    m20["media-codecs/fedora-free"]
    m21["media-codecs"]
    m22["cli/common"]
    m23["cli/extra"]
    m24["cli/brew"]
    m25["cli/distrobox"]
    m26["dev/git"]
    m27["network/common"]
    m28["network/services"]
    m29["network/tailscale"]
    m30["vpn/mullvad"]
    m31["hardware/hardware-tools"]
    m32["hardware/intel-wifi"]
    m33["hardware/logitech"]
    m34["hardware/yubikey"]
    m35["hardware/solaar"]
    m36["virt/libvirt-x86"]
    m37["app/vscodium"]
    m38["trivalent"]
    m39["workstation"]
    m40["os-release"]
    m41["hardware/nvidia/common"]
    m42["hardware/nvidia/driver-fedora"]
    m43["hardware/nvidia"]
    m44["workstation-studio"]
    base -->|"initramfs-generation, package-manager/dnf5"| m1
    base -->|"package-manager/dnf5"| m3
    base -->|"podman"| m12
    base -->|"package-manager/dnf5"| m14
    base -->|"package-manager/dnf5"| m21
    base -->|"package-manager/dnf5"| m29
    base -->|"package-manager/dnf5"| m30
    base -->|"package-manager/dnf5"| m37
    base -->|"package-manager/dnf5, selinux-policy"| m38
    base -->|"package-manager/dnf5"| m42
    m0 -->|"build-environment"| m1
    m0 -->|"build-environment"| m2
    m0 -->|"build-environment"| m5
    m0 -->|"build-environment"| m13
    m0 -->|"build-environment"| m20
    m0 -->|"build-environment"| m21
    m0 -->|"build-environment, build-environment/dnf"| m29
    m0 -->|"build-environment/dnf"| m30
    m0 -->|"build-environment"| m34
    m0 -->|"build-environment, build-environment/dnf"| m37
    m0 -->|"build-environment"| m38
    m0 -->|"build-environment/dnf"| m42
    m1 -.->|"secureboot-key"| m42
    m3 -->|"kernel-devel"| m42
    m4 -->|"signature-policy"| m5
    m10 -->|"just"| m11
    m13 -->|"plasma-desktop"| m14
    m13 -.->|"plasma-desktop"| m14
    m13 -->|"plasma-desktop"| m15
    m13 -->|"graphical-session"| m18
    m13 -->|"graphical-session"| m19
    m13 -->|"graphical-session"| m30
    m13 -->|"graphical-session"| m37
    m13 -->|"graphical-session"| m38
    m16 -->|"flatpak"| m17
    m16 -->|"flatpak"| m18
    m16 -->|"flatpak"| m19
    m16 -->|"flatpak"| m38
    base ==>|"imports"| m0
    m10 ==>|"imports"| m11
    m16 ==>|"imports"| m17
    m21 ==>|"imports"| m20
    m39 ==>|"imports"| base
    m39 ==>|"imports"| m1
    m39 ==>|"imports"| m2
    m39 ==>|"imports"| m3
    m39 ==>|"imports"| m4
    m39 ==>|"imports"| m5
    m39 ==>|"imports"| m6
    m39 ==>|"imports"| m7
    m39 ==>|"imports"| m8
    m39 ==>|"imports"| m9
    m39 ==>|"imports"| m10
    m39 ==>|"imports"| m11
    m39 ==>|"imports"| m12
    m39 ==>|"imports"| m13
    m39 ==>|"imports"| m14
    m39 ==>|"imports"| m15
    m39 ==>|"imports"| m16
    m39 ==>|"imports"| m18
    m39 ==>|"imports"| m19
    m39 ==>|"imports"| m21
    m39 ==>|"imports"| m22
    m39 ==>|"imports"| m23
    m39 ==>|"imports"| m24
    m39 ==>|"imports"| m25
    m39 ==>|"imports"| m26
    m39 ==>|"imports"| m27
    m39 ==>|"imports"| m28
    m39 ==>|"imports"| m29
    m39 ==>|"imports"| m30
    m39 ==>|"imports"| m31
    m39 ==>|"imports"| m32
    m39 ==>|"imports"| m33
    m39 ==>|"imports"| m34
    m39 ==>|"imports"| m35
    m39 ==>|"imports"| m36
    m39 ==>|"imports"| m37
    m39 ==>|"imports"| m38
    m42 ==>|"imports"| m41
    m43 ==>|"imports"| m42
    m44 ==>|"lists"| m39
    m44 ==>|"lists"| m40
    m44 ==>|"lists"| m43
    m44 ==>|"lists"| m42
```

## Capabilities

| Name | Kind | Provided by | Required by | After |
|---|---|---|---|---|
| `apparmor-policy` | capability |  |  | `hardware/yubikey` |
| `base-image` | capability | `base` |  |  |
| `bazaar` | capability | `flatpak/app/bazaar` |  |  |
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
| `flatpak` | file | `flatpak` | `flatpak/install`, `flatpak/app/bazaar`, `flatpak/app/bitwarden`, `trivalent` |  |
| `graphical-session` | capability | `desktop/kde-plasma` | `flatpak/app/bazaar`, `flatpak/app/bitwarden`, `vpn/mullvad`, `app/vscodium`, `trivalent` |  |
| `initramfs-generation` | capability | `base` | `boot/uki` |  |
| `just` | file | `system/menu/just` | `system/menu/just/runner` |  |
| `kernel` | capability |  |  | `kernel/devel` |
| `kernel-devel` | file, build only | `kernel/devel` | `hardware/nvidia/driver-fedora` |  |
| `lineage/fedora` | capability | `base` |  |  |
| `luks-initramfs` | capability | `base` |  |  |
| `nvidia-driver` | file | `hardware/nvidia/driver-fedora` |  |  |
| `nvidia-kmod` | file | `hardware/nvidia/driver-fedora` |  |  |
| `os-release` | capability | `os-release` |  |  |
| `package-manager/dnf5` | capability | `base` | `boot/uki`, `kernel/devel`, `desktop/trim-kde`, `media-codecs`, `network/tailscale`, `vpn/mullvad`, `app/vscodium`, `trivalent`, `hardware/nvidia/driver-fedora` |  |
| `pcr-key` | file | `boot/uki` |  |  |
| `plasma-desktop` | file | `desktop/kde-plasma` | `desktop/trim-kde`, `desktop/plasma-network-audio` | `desktop/trim-kde` |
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
| `system/disable-sshd` | `workstation` | imports |
| `system/workarounds` | `workstation` | imports |
| `system/menu/just` | `workstation` | imports |
| `system/menu/just/runner` | `workstation` | imports |
| `container-environment/runtime/podman/extras` | `workstation` | imports |
| `desktop/kde-plasma` | `workstation` | imports |
| `desktop/trim-kde` | `workstation` | imports |
| `desktop/plasma-network-audio` | `workstation` | imports |
| `flatpak` | `workstation` | imports |
| `flatpak/app/bazaar` | `workstation` | imports |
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
