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
    m16["flatpak"]
    m17["flatpak/install"]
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
    m35["virt/libvirt"]
    m36["app/vscodium"]
    m37["app/filelight"]
    m38["apps/store/discover"]
    m39["trivalent"]
    m40["workstation"]
    m41["os-release"]
    m42["boot/rebuild-initramfs"]
    m43["boot/uki"]
    m44["hardware/nvidia/common"]
    m45["hardware/nvidia/driver/fedora"]
    m46["hardware/nvidia/driver"]
    m47["workstation-studio"]
    base -->|"package-manager/dnf5"| m2
    base -->|"package-manager/dnf5"| m7
    base -->|"podman"| m12
    base -->|"package-manager/dnf5"| m14
    base -->|"package-manager/dnf5"| m20
    base -->|"package-manager/dnf5"| m28
    base -->|"package-manager/dnf5"| m29
    base -->|"package-manager/dnf5"| m36
    base -->|"package-manager/dnf5"| m38
    base -->|"package-manager/dnf5, selinux-policy"| m39
    base -->|"initramfs-generation"| m42
    base -->|"package-manager/dnf5"| m43
    base -->|"package-manager/dnf5"| m45
    m0 -->|"build-environment"| m1
    m0 -->|"build-environment"| m4
    m0 -->|"build-environment"| m13
    m0 -->|"build-environment"| m19
    m0 -->|"build-environment"| m20
    m0 -->|"build-environment/dnf"| m28
    m0 -->|"build-environment/dnf"| m29
    m0 -->|"build-environment"| m33
    m0 -->|"build-environment/dnf"| m36
    m0 -->|"build-environment/dnf"| m38
    m0 -->|"build-environment"| m39
    m0 -->|"build-environment"| m43
    m0 -->|"build-environment/dnf"| m45
    m2 -->|"kernel-devel"| m45
    m3 -->|"signature-policy"| m4
    m10 -->|"just"| m11
    m13 -->|"plasma-desktop"| m14
    m13 -.->|"plasma-desktop"| m14
    m13 -->|"plasma-desktop"| m15
    m13 -->|"graphical-session"| m18
    m13 -->|"graphical-session"| m29
    m13 -->|"graphical-session"| m36
    m13 -->|"plasma-desktop"| m38
    m13 -->|"graphical-session"| m39
    m16 -->|"flatpak"| m17
    m16 -->|"flatpak"| m18
    m16 -->|"flatpak"| m38
    m16 -->|"flatpak"| m39
    m19 -->|"media-codec-source"| m20
    m41 -.->|"initramfs-input"| m42
    m42 -->|"initramfs-rebuild"| m43
    m43 -.->|"secureboot-key"| m45
    base ==>|"imports"| m0
    m1 ==>|"imports"| m42
    m10 ==>|"imports"| m11
    m16 ==>|"imports"| m17
    m20 ==>|"imports"| m19
    m40 ==>|"imports"| base
    m40 ==>|"imports"| m43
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
    m40 ==>|"imports"| m16
    m40 ==>|"imports"| m18
    m40 ==>|"imports"| m20
    m40 ==>|"imports"| m21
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
    m45 ==>|"imports"| m44
    m46 ==>|"imports"| m45
    m47 ==>|"lists"| m40
    m47 ==>|"lists"| m41
    m47 ==>|"lists"| m46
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
| `plasma-desktop` | file | `desktop/kde-plasma` | `desktop/trim-kde`, `desktop/plasma-network-audio`, `apps/store/discover` | `desktop/trim-kde` |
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
