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
    m18["desktop/kde-plasma"]
    m19["desktop/trim-kde"]
    m20["desktop/plasma-network-audio"]
    m21["desktop/plasma-disks"]
    m22["flatpak"]
    m23["flatpak/install"]
    m24["flatpak/app/bitwarden"]
    m25["media-codecs/fedora-free"]
    m26["media-codecs"]
    m27["cli/common"]
    m28["cli/extra"]
    m29["cli/brew"]
    m30["cli/distrobox"]
    m31["dev/git"]
    m32["network/common"]
    m33["network/services"]
    m34["network/tailscale"]
    m35["vpn/mullvad"]
    m36["hardware/hardware-tools"]
    m37["hardware/intel-wifi"]
    m38["hardware/logitech"]
    m39["hardware/yubikey"]
    m40["hardware/solaar"]
    m41["virt/libvirt"]
    m42["app/vscodium"]
    m43["app/filelight"]
    m44["apps/store/discover"]
    m45["trivalent"]
    m46["workstation"]
    m47["hardware/nvidia/common"]
    m48["hardware/nvidia/driver/fedora"]
    m49["hardware/nvidia/driver"]
    m50["workstation-studio"]
    base -->|"initramfs-generation"| m4
    base -->|"package-manager/dnf5"| m5
    base -->|"package-manager/dnf5"| m7
    base -->|"package-manager/dnf5"| m12
    base -->|"podman"| m17
    base -->|"package-manager/dnf5"| m19
    base -->|"package-manager/dnf5"| m26
    base -->|"package-manager/dnf5"| m34
    base -->|"package-manager/dnf5"| m35
    base -->|"package-manager/dnf5"| m42
    base -->|"package-manager/dnf5"| m44
    base -->|"package-manager/dnf5, selinux-policy"| m45
    base -->|"package-manager/dnf5"| m48
    m0 -->|"build-environment"| m1
    m0 -->|"build-environment"| m5
    m0 -->|"build-environment"| m9
    m0 -->|"build-environment"| m18
    m0 -->|"build-environment"| m25
    m0 -->|"build-environment"| m26
    m0 -->|"build-environment/dnf"| m34
    m0 -->|"build-environment/dnf"| m35
    m0 -->|"build-environment"| m39
    m0 -->|"build-environment/dnf"| m42
    m0 -->|"build-environment/dnf"| m44
    m0 -->|"build-environment"| m45
    m0 -->|"build-environment/dnf"| m48
    m1 -->|"plymouth"| m3
    m2 -.->|"initramfs-input"| m4
    m4 -->|"initramfs-rebuild"| m5
    m5 -.->|"secureboot-key"| m48
    m7 -->|"kernel-devel"| m48
    m8 -->|"signature-policy"| m9
    m15 -->|"just"| m16
    m18 -->|"plasma-desktop"| m19
    m18 -.->|"plasma-desktop"| m19
    m18 -->|"plasma-desktop"| m20
    m18 -->|"plasma-desktop"| m21
    m18 -->|"graphical-session"| m24
    m18 -->|"graphical-session"| m35
    m18 -->|"graphical-session"| m42
    m18 -->|"plasma-desktop"| m44
    m18 -->|"graphical-session"| m45
    m22 -->|"flatpak"| m23
    m22 -->|"flatpak"| m24
    m22 -->|"flatpak"| m44
    m22 -->|"flatpak"| m45
    m25 -->|"media-codec-source"| m26
    base ==>|"imports"| m0
    m1 ==>|"imports"| m4
    m5 ==>|"imports"| m4
    m6 ==>|"imports"| m2
    m6 ==>|"imports"| m3
    m15 ==>|"imports"| m16
    m22 ==>|"imports"| m23
    m26 ==>|"imports"| m25
    m46 ==>|"imports"| base
    m46 ==>|"imports"| m5
    m46 ==>|"imports"| m1
    m46 ==>|"imports"| m6
    m46 ==>|"imports"| m7
    m46 ==>|"imports"| m8
    m46 ==>|"imports"| m9
    m46 ==>|"imports"| m10
    m46 ==>|"imports"| m11
    m46 ==>|"imports"| m12
    m46 ==>|"imports"| m13
    m46 ==>|"imports"| m14
    m46 ==>|"imports"| m15
    m46 ==>|"imports"| m16
    m46 ==>|"imports"| m17
    m46 ==>|"imports"| m18
    m46 ==>|"imports"| m19
    m46 ==>|"imports"| m20
    m46 ==>|"imports"| m21
    m46 ==>|"imports"| m22
    m46 ==>|"imports"| m24
    m46 ==>|"imports"| m26
    m46 ==>|"imports"| m27
    m46 ==>|"imports"| m28
    m46 ==>|"imports"| m29
    m46 ==>|"imports"| m30
    m46 ==>|"imports"| m31
    m46 ==>|"imports"| m32
    m46 ==>|"imports"| m33
    m46 ==>|"imports"| m34
    m46 ==>|"imports"| m35
    m46 ==>|"imports"| m36
    m46 ==>|"imports"| m37
    m46 ==>|"imports"| m38
    m46 ==>|"imports"| m39
    m46 ==>|"imports"| m40
    m46 ==>|"imports"| m41
    m46 ==>|"imports"| m42
    m46 ==>|"imports"| m43
    m46 ==>|"imports"| m44
    m46 ==>|"imports"| m45
    m48 ==>|"imports"| m47
    m49 ==>|"imports"| m48
    m50 ==>|"lists"| m46
    m50 ==>|"lists"| m6
    m50 ==>|"lists"| m49
```

## Capabilities

| Name | Kind | Provided by | Required by | After |
|---|---|---|---|---|
| `apparmor-policy` | capability |  |  | `hardware/yubikey` |
| `base-image` | capability | `base` |  |  |
| `boot-chain-uki` | file | `boot/uki` |  |  |
| `bootc` | capability | `base` |  |  |
| `bootupctl` | capability | `base` |  |  |
| `build-environment` | capability | `build-environment/dnf` | `boot/plymouth`, `boot/uki`, `updates/auto-updates`, `desktop/kde-plasma`, `media-codecs/fedora-free`, `media-codecs`, `hardware/yubikey`, `trivalent` |  |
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
| `media-codec-source` | capability | `media-codecs/fedora-free` | `media-codecs` |  |
| `nvidia-driver` | file | `hardware/nvidia/driver/fedora` |  |  |
| `nvidia-kmod` | file | `hardware/nvidia/driver/fedora` |  |  |
| `os-release` | capability | `os-release` |  |  |
| `package-manager/dnf5` | capability | `base` | `boot/uki`, `kernel/devel`, `system/mergerfs`, `desktop/trim-kde`, `media-codecs`, `network/tailscale`, `vpn/mullvad`, `app/vscodium`, `apps/store/discover`, `trivalent`, `hardware/nvidia/driver/fedora` |  |
| `pcr-key` | file | `boot/uki` |  |  |
| `plasma-desktop` | file | `desktop/kde-plasma` | `desktop/trim-kde`, `desktop/plasma-network-audio`, `desktop/plasma-disks`, `apps/store/discover` | `desktop/trim-kde` |
| `plymouth` | file | `boot/plymouth` | `branding/boot-splash` |  |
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
| `boot/rebuild-initramfs` | `boot/uki` | imports |
| `os-release` | `branding` | imports |
| `branding/boot-splash` | `branding` | imports |
| `system/menu/just/runner` | `system/menu/just` | imports |
| `flatpak/install` | `flatpak` | imports |
| `media-codecs/fedora-free` | `media-codecs` | imports |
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
| `hardware/nvidia/common` | `hardware/nvidia/driver/fedora` | imports |
| `hardware/nvidia/driver/fedora` | `hardware/nvidia/driver` | imports |
| `workstation` | `workstation-studio` | lists |
| `branding` | `workstation-studio` | lists |
| `hardware/nvidia/driver` | `workstation-studio` | lists |
