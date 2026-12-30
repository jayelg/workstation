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
    m9["system/menu/just"]
    m10["system/menu/just/runner"]
    m11["container-environment/runtime/podman/extras"]
    m12["desktop/kde-plasma"]
    m13["desktop/trim-kde"]
    m14["desktop/plasma-network-audio"]
    m15["flatpak"]
    m16["flatpak/install"]
    m17["flatpak/app/bazaar"]
    m18["flatpak/app/bitwarden"]
    m19["media-codecs/fedora-free"]
    m20["media-codecs"]
    m21["cli/common"]
    m22["cli/extra"]
    m23["cli/brew"]
    m24["cli/distrobox"]
    m25["dev/git"]
    m26["network/common"]
    m27["network/services"]
    m28["network/tailscale"]
    m29["vpn/mullvad"]
    m30["hardware/hardware-tools"]
    m31["hardware/intel-wifi"]
    m32["hardware/logitech"]
    m33["hardware/yubikey"]
    m34["hardware/solaar"]
    m35["virt/libvirt-x86"]
    m36["app/vscodium"]
    m37["trivalent"]
    m38["workstation"]
    m39["os-release"]
    m40["hardware/nvidia/common"]
    m41["hardware/nvidia/driver-fedora"]
    m42["hardware/nvidia"]
    m43["workstation-studio"]
    base -->|"initramfs-generation, package-manager/dnf5"| m1
    base -->|"package-manager/dnf5"| m3
    base -->|"podman"| m11
    base -->|"package-manager/dnf5"| m13
    base -->|"package-manager/dnf5"| m20
    base -->|"package-manager/dnf5"| m28
    base -->|"package-manager/dnf5"| m29
    base -->|"package-manager/dnf5"| m36
    base -->|"package-manager/dnf5, selinux-policy"| m37
    base -->|"package-manager/dnf5"| m41
    m0 -->|"build-environment"| m1
    m0 -->|"build-environment"| m2
    m0 -->|"build-environment"| m5
    m0 -->|"build-environment"| m12
    m0 -->|"build-environment"| m19
    m0 -->|"build-environment"| m20
    m0 -->|"build-environment, build-environment/dnf"| m28
    m0 -->|"build-environment/dnf"| m29
    m0 -->|"build-environment"| m33
    m0 -->|"build-environment, build-environment/dnf"| m36
    m0 -->|"build-environment"| m37
    m0 -->|"build-environment/dnf"| m41
    m1 -.->|"secureboot-key"| m41
    m3 -->|"kernel-devel"| m41
    m4 -->|"signature-policy"| m5
    m9 -->|"just"| m10
    m12 -->|"plasma-desktop"| m13
    m12 -.->|"plasma-desktop"| m13
    m12 -->|"plasma-desktop"| m14
    m12 -->|"graphical-session"| m17
    m12 -->|"graphical-session"| m18
    m12 -->|"graphical-session"| m29
    m12 -->|"graphical-session"| m36
    m12 -->|"graphical-session"| m37
    m15 -->|"flatpak"| m16
    m15 -->|"flatpak"| m17
    m15 -->|"flatpak"| m18
    m15 -->|"flatpak"| m37
    base ==>|"imports"| m0
    m9 ==>|"imports"| m10
    m15 ==>|"imports"| m16
    m20 ==>|"imports"| m19
    m38 ==>|"imports"| base
    m38 ==>|"imports"| m1
    m38 ==>|"imports"| m2
    m38 ==>|"imports"| m3
    m38 ==>|"imports"| m4
    m38 ==>|"imports"| m5
    m38 ==>|"imports"| m6
    m38 ==>|"imports"| m7
    m38 ==>|"imports"| m8
    m38 ==>|"imports"| m9
    m38 ==>|"imports"| m10
    m38 ==>|"imports"| m11
    m38 ==>|"imports"| m12
    m38 ==>|"imports"| m13
    m38 ==>|"imports"| m14
    m38 ==>|"imports"| m15
    m38 ==>|"imports"| m17
    m38 ==>|"imports"| m18
    m38 ==>|"imports"| m20
    m38 ==>|"imports"| m21
    m38 ==>|"imports"| m22
    m38 ==>|"imports"| m23
    m38 ==>|"imports"| m24
    m38 ==>|"imports"| m25
    m38 ==>|"imports"| m26
    m38 ==>|"imports"| m27
    m38 ==>|"imports"| m28
    m38 ==>|"imports"| m29
    m38 ==>|"imports"| m30
    m38 ==>|"imports"| m31
    m38 ==>|"imports"| m32
    m38 ==>|"imports"| m33
    m38 ==>|"imports"| m34
    m38 ==>|"imports"| m35
    m38 ==>|"imports"| m36
    m38 ==>|"imports"| m37
    m41 ==>|"imports"| m40
    m42 ==>|"imports"| m41
    m43 ==>|"lists"| m38
    m43 ==>|"lists"| m39
    m43 ==>|"lists"| m42
    m43 ==>|"lists"| m41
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
