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
    m2["kernel/devel"]
    m3["security/signature-policy"]
    m4["updates/auto-updates"]
    m5["system/zram-swap"]
    m6["system/nfs"]
    m7["system/mergerfs"]
    m8["system/disable-sshd"]
    m9["system/workarounds"]
    m10["system/menu/just"]
    m11["system/menu/just/runner"]
    m12["container-environment/runtime/podman/extras"]
    m13["desktop/kde-plasma"]
    m14["desktop/trim-kde"]
    m15["desktop/plasma-network-audio"]
    m16["desktop/plasma-disks"]
    m17["flatpak"]
    m18["flatpak/install"]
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
    m36["virt/libvirt"]
    m37["app/vscodium"]
    m38["app/filelight"]
    m39["apps/store/discover"]
    m40["trivalent"]
    m41["workstation"]
    m42["os-release"]
    m43["boot/rebuild-initramfs"]
    m44["boot/uki"]
    m45["hardware/nvidia/common"]
    m46["hardware/nvidia/driver/fedora"]
    m47["hardware/nvidia/driver"]
    m48["workstation-studio"]
    base -->|"package-manager/dnf5"| m2
    base -->|"package-manager/dnf5"| m7
    base -->|"podman"| m12
    base -->|"package-manager/dnf5"| m14
    base -->|"package-manager/dnf5"| m21
    base -->|"package-manager/dnf5"| m29
    base -->|"package-manager/dnf5"| m30
    base -->|"package-manager/dnf5"| m37
    base -->|"package-manager/dnf5"| m39
    base -->|"package-manager/dnf5, selinux-policy"| m40
    base -->|"initramfs-generation"| m43
    base -->|"package-manager/dnf5"| m44
    base -->|"package-manager/dnf5"| m46
    m0 -->|"build-environment"| m1
    m0 -->|"build-environment"| m4
    m0 -->|"build-environment"| m13
    m0 -->|"build-environment"| m20
    m0 -->|"build-environment"| m21
    m0 -->|"build-environment/dnf"| m29
    m0 -->|"build-environment/dnf"| m30
    m0 -->|"build-environment"| m34
    m0 -->|"build-environment/dnf"| m37
    m0 -->|"build-environment/dnf"| m39
    m0 -->|"build-environment"| m40
    m0 -->|"build-environment"| m44
    m0 -->|"build-environment/dnf"| m46
    m2 -->|"kernel-devel"| m46
    m3 -->|"signature-policy"| m4
    m10 -->|"just"| m11
    m13 -->|"plasma-desktop"| m14
    m13 -.->|"plasma-desktop"| m14
    m13 -->|"plasma-desktop"| m15
    m13 -->|"plasma-desktop"| m16
    m13 -->|"graphical-session"| m19
    m13 -->|"graphical-session"| m30
    m13 -->|"graphical-session"| m37
    m13 -->|"plasma-desktop"| m39
    m13 -->|"graphical-session"| m40
    m17 -->|"flatpak"| m18
    m17 -->|"flatpak"| m19
    m17 -->|"flatpak"| m39
    m17 -->|"flatpak"| m40
    m20 -->|"media-codec-source"| m21
    m42 -.->|"initramfs-input"| m43
    m43 -->|"initramfs-rebuild"| m44
    m44 -.->|"secureboot-key"| m46
    base ==>|"imports"| m0
    m1 ==>|"imports"| m43
    m10 ==>|"imports"| m11
    m17 ==>|"imports"| m18
    m21 ==>|"imports"| m20
    m41 ==>|"imports"| base
    m41 ==>|"imports"| m44
    m41 ==>|"imports"| m1
    m41 ==>|"imports"| m2
    m41 ==>|"imports"| m3
    m41 ==>|"imports"| m4
    m41 ==>|"imports"| m5
    m41 ==>|"imports"| m6
    m41 ==>|"imports"| m7
    m41 ==>|"imports"| m8
    m41 ==>|"imports"| m9
    m41 ==>|"imports"| m10
    m41 ==>|"imports"| m11
    m41 ==>|"imports"| m12
    m41 ==>|"imports"| m13
    m41 ==>|"imports"| m14
    m41 ==>|"imports"| m15
    m41 ==>|"imports"| m16
    m41 ==>|"imports"| m17
    m41 ==>|"imports"| m19
    m41 ==>|"imports"| m21
    m41 ==>|"imports"| m22
    m41 ==>|"imports"| m23
    m41 ==>|"imports"| m24
    m41 ==>|"imports"| m25
    m41 ==>|"imports"| m26
    m41 ==>|"imports"| m27
    m41 ==>|"imports"| m28
    m41 ==>|"imports"| m29
    m41 ==>|"imports"| m30
    m41 ==>|"imports"| m31
    m41 ==>|"imports"| m32
    m41 ==>|"imports"| m33
    m41 ==>|"imports"| m34
    m41 ==>|"imports"| m35
    m41 ==>|"imports"| m36
    m41 ==>|"imports"| m37
    m41 ==>|"imports"| m38
    m41 ==>|"imports"| m39
    m41 ==>|"imports"| m40
    m44 ==>|"imports"| m43
    m46 ==>|"imports"| m45
    m47 ==>|"imports"| m46
    m48 ==>|"lists"| m41
    m48 ==>|"lists"| m42
    m48 ==>|"lists"| m47
```

## Capabilities

| Name | Kind | Provided by | Required by | After |
|---|---|---|---|---|
| `apparmor-policy` | capability |  |  | `hardware/yubikey` |
| `base-image` | capability | `base` |  |  |
| `boot-chain-uki` | file | `boot/uki` |  |  |
| `bootc` | capability | `base` |  |  |
| `bootupctl` | capability | `base` |  |  |
| `build-environment` | capability | `build-environment/dnf` | `boot/plymouth`, `updates/auto-updates`, `desktop/kde-plasma`, `media-codecs/fedora-free`, `media-codecs`, `hardware/yubikey`, `trivalent`, `boot/uki` |  |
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
| `media-codec-source` | capability | `media-codecs/fedora-free` | `media-codecs` |  |
| `nvidia-driver` | file | `hardware/nvidia/driver/fedora` |  |  |
| `nvidia-kmod` | file | `hardware/nvidia/driver/fedora` |  |  |
| `os-release` | capability | `os-release` |  |  |
| `package-manager/dnf5` | capability | `base` | `kernel/devel`, `system/mergerfs`, `desktop/trim-kde`, `media-codecs`, `network/tailscale`, `vpn/mullvad`, `app/vscodium`, `apps/store/discover`, `trivalent`, `boot/uki`, `hardware/nvidia/driver/fedora` |  |
| `pcr-key` | file | `boot/uki` |  |  |
| `plasma-desktop` | file | `desktop/kde-plasma` | `desktop/trim-kde`, `desktop/plasma-network-audio`, `desktop/plasma-disks`, `apps/store/discover` | `desktop/trim-kde` |
| `plymouth` | file | `boot/plymouth` |  |  |
| `podman` | capability | `base` | `container-environment/runtime/podman/extras` |  |
| `rechunking` | capability | `base` |  |  |
| `rpm` | capability | `base` |  |  |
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

## Imports

| Component | By | How |
|---|---|---|
| `build-environment/dnf` | `base-image/fedora-bootc` | imports |
| `boot/rebuild-initramfs` | `boot/plymouth` | imports |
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
| `desktop/plasma-network-audio` | `workstation` | imports |
| `desktop/plasma-disks` | `workstation` | imports |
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
| `virt/libvirt` | `workstation` | imports |
| `app/vscodium` | `workstation` | imports |
| `app/filelight` | `workstation` | imports |
| `apps/store/discover` | `workstation` | imports |
| `trivalent` | `workstation` | imports |
| `boot/rebuild-initramfs` | `boot/uki` | imports |
| `hardware/nvidia/common` | `hardware/nvidia/driver/fedora` | imports |
| `hardware/nvidia/driver/fedora` | `hardware/nvidia/driver` | imports |
| `workstation` | `workstation-studio` | lists |
| `os-release` | `workstation-studio` | lists |
| `hardware/nvidia/driver` | `workstation-studio` | lists |
