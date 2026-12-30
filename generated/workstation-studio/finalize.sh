#!/usr/bin/env bash
# GENERATED FILE, do not edit.
set -euxo pipefail

# ---- /usr/share/flatpak-defaults/apps.list ----
parts=()
for part in /usr/share/flatpak-defaults/apps.list.d/0500-flatpak-app-bazaar.part /usr/share/flatpak-defaults/apps.list.d/0500-flatpak-app-bitwarden.part; do
    [ -f "$part" ] || continue
    parts+=("$part")
done
if [ ${#parts[@]} -gt 0 ]; then
    cat "${parts[@]}" > /usr/share/flatpak-defaults/apps.list
fi
rm -rf /usr/share/flatpak-defaults/apps.list.d

# ---- /usr/share/just/justfile.apps ----
parts=()
for part in /usr/share/just/justfile.apps.d/0500-updates-auto-updates.part; do
    [ -f "$part" ] || continue
    parts+=("$part")
done
if [ ${#parts[@]} -gt 0 ]; then
    cat "${parts[@]}" > /usr/share/just/justfile.apps
fi
rm -rf /usr/share/just/justfile.apps.d

# ---- boot/uki ----
COMPONENT_DIR=/ctx/components/boot/uki
export COMPONENT_DIR
export OPT_TRUST="db"
source /ctx/components/boot/uki/finalize.sh
unset OPT_TRUST

# ---- kernel/devel ----
COMPONENT_DIR=/ctx/components/kernel/devel
export COMPONENT_DIR
source /ctx/components/kernel/devel/finalize.sh

# ---- security/signature-policy ----
COMPONENT_DIR=/ctx/components/security/signature-policy
export COMPONENT_DIR
source /ctx/components/security/signature-policy/finalize.sh

# ---- updates/auto-updates ----
COMPONENT_DIR=/ctx/components/updates/auto-updates
export COMPONENT_DIR
source /ctx/components/updates/auto-updates/finalize.sh

# ---- os-release ----
COMPONENT_DIR=/ctx/components/os-release
export COMPONENT_DIR
export OPT_NAME="Workstation Studio"
export OPT_PRETTY_NAME=""
export OPT_DEFAULT_HOSTNAME="workstation-studio"
export OPT_HOME_URL=""
export OPT_DOCUMENTATION_URL=""
export OPT_SUPPORT_URL=""
export OPT_BUG_REPORT_URL=""
source /ctx/components/os-release/finalize.sh
unset OPT_NAME OPT_PRETTY_NAME OPT_DEFAULT_HOSTNAME OPT_HOME_URL OPT_DOCUMENTATION_URL OPT_SUPPORT_URL OPT_BUG_REPORT_URL

# ---- hardware/nvidia/common ----
COMPONENT_DIR=/ctx/components/hardware/nvidia/common
export COMPONENT_DIR
source /ctx/components/hardware/nvidia/common/finalize.sh

# ---- boot/uki witnesses ----

# ---- witness for boot-chain-uki ----
if [ ! -e '/boot/EFI/systemd/systemd-bootx64.efi' ]; then
    echo "component boot/uki provides boot-chain-uki, and its witness /boot/EFI/systemd/systemd-bootx64.efi is missing" >&2
    exit 1
fi

# ---- witness for secureboot-key ----
if [ ! -e '/usr/share/secureboot/sb_cert.der' ]; then
    echo "component boot/uki provides secureboot-key, and its witness /usr/share/secureboot/sb_cert.der is missing" >&2
    exit 1
fi

# ---- witness for pcr-key ----
if [ ! -e '/usr/share/secureboot/pcr.pub' ]; then
    echo "component boot/uki provides pcr-key, and its witness /usr/share/secureboot/pcr.pub is missing" >&2
    exit 1
fi

# ---- security/signature-policy witnesses ----

# ---- witness for cosign-key ----
if [ ! -e '/etc/pki/containers/cosign.pub' ]; then
    echo "component security/signature-policy provides cosign-key, and its witness /etc/pki/containers/cosign.pub is missing" >&2
    exit 1
fi

# systemd-tmpfiles decodes C escapes and `%` specifiers in a path, so a literal path must spell those bytes as escapes.
tmpfiles_escape() {
    local s=$1
    s=${s//\\/\\x5c}
    s=${s//%/%%}
    s=${s//$'\t'/\\x09}
    s=${s//$'\n'/\\x0a}
    s=${s//$'\r'/\\x0d}
    s=${s//$'\v'/\\x0b}
    s=${s//$'\f'/\\x0c}
    s=${s//\'/\\x27}
    s=${s//\"/\\x22}
    s=${s// /\\x20}
    printf '%s' "$s"
}

declare -A tmpfiles_declared=()
read_declared() {
    local verb path
    tmpfiles_declared=()
    while read -r verb path _; do
        case "$verb" in '' | \#*) continue ;; esac
        [ -n "$path" ] && tmpfiles_declared[$path]=1
    done < <(cat /usr/lib/tmpfiles.d/*.conf /etc/tmpfiles.d/*.conf 2> /dev/null)
}

claim() {
    [ -z "${tmpfiles_declared[$1]:-}" ] || return 1
    tmpfiles_declared[$1]=1
}

relocate() {
    local src=$1 store=$2 link=$3 verb=$4 conf=$5 esc
    rm -rf "$store"
    mkdir -p "$(dirname "$store")"
    cp -a "$src" "$store"
    esc="$(tmpfiles_escape "$link")"
    claim "$esc" || return 0
    printf '%s %s - - - - %s\n' "$verb" "$esc" "$(tmpfiles_escape "$store")" >> "$conf"
}

declare_dir() {
    local esc
    esc="$(tmpfiles_escape "$1")"
    claim "$esc" || return 0
    printf 'd %s 0755 root root -\n' "$esc" >> "$2"
}

shopt -s dotglob

tmpfiles=/usr/lib/tmpfiles.d/zz-opt-symlinks.conf
read_declared
declare_dir /var/opt "$tmpfiles"
for d in /opt/*/; do
    [ -d "$d" ] || continue
    name="$(basename "$d")"
    relocate "$d" "/usr/lib/opt/${name}" "/var/opt/${name}" L+ "$tmpfiles"
done
rm -rf /opt
mv /opt.bak /opt

if [ -L /usr/local.bak ]; then
    tmpfiles=/usr/lib/tmpfiles.d/zz-usrlocal-symlinks.conf
    read_declared
    declare_dir /var/usrlocal "$tmpfiles"
    for entry in /usr/local/*; do
        [ -e "$entry" ] || [ -L "$entry" ] || continue
        name="$(basename "$entry")"
        if [ -d "$entry" ] && [ ! -L "$entry" ]; then
            for child in "$entry"/*; do
                [ -e "$child" ] || [ -L "$child" ] || continue
                declare_dir "/var/usrlocal/${name}" "$tmpfiles"
                rel="${name}/$(basename "$child")"
                relocate "$child" "/usr/lib/usrlocal/${rel}" "/var/usrlocal/${rel}" L "$tmpfiles"
            done
            continue
        fi
        relocate "$entry" "/usr/lib/usrlocal/${name}" "/var/usrlocal/${name}" L "$tmpfiles"
    done
    # shellcheck disable=SC2114 # relocate already copied every entry of this /usr/local
    rm -rf /usr/local
    mv /usr/local.bak /usr/local
fi
shopt -u dotglob

apply_component_presets() {
    local scope="$1" dir="$2" flag=() f verb unit
    [ "$scope" = user ] && flag=(--global)
    for f in "$dir"/45-component-*.preset; do
        [ -f "$f" ] || continue
        while read -r verb unit; do
            case "$verb" in
                enable) systemctl "${flag[@]}" enable "$unit" ;;
                disable) systemctl "${flag[@]}" disable "$unit" ;;
                *) ;;
            esac
        done < "$f"
    done
}
apply_component_presets system /usr/lib/systemd/system-preset
apply_component_presets user /usr/lib/systemd/user-preset

var_conf=/usr/lib/tmpfiles.d/zz-var-autogen.conf

# `/var/cache`, `/var/log` and `/var/run` hold runtime state, so the tmpfiles conversion leaves them and the package database at `/var/lib/dpkg` alone.
var_keep=(/var/cache /var/log /var/run /var/lib/dpkg)

touch "$var_conf"
read_declared

var_prune=()
for keep in "${var_keep[@]}"; do
    var_prune+=(-path "$keep" -o)
done
unset 'var_prune[-1]'

var_remove=()
while IFS=$'\t' read -r -d '' type mode owner group path; do
    esc="$(tmpfiles_escape "$path")"
    claim "$esc" || continue
    var_remove+=("$path")
    case "$type" in
        d) printf 'd %s %s %s %s -\n' "$esc" "$mode" "$owner" "$group" >> "$var_conf" ;;
        l) printf 'L+ %s - - - - %s\n' "$esc" "$(tmpfiles_escape "$(readlink "$path")")" >> "$var_conf" ;;
        *) ;;
    esac
done < <(find /var -mindepth 1 -xdev \( "${var_prune[@]}" \) -prune -o -printf '%y\t%m\t%u\t%g\t%p\0')

for ((i = ${#var_remove[@]} - 1; i >= 0; i--)); do
    path="${var_remove[i]}"
    if [ -d "$path" ] && [ ! -L "$path" ]; then
        rmdir --ignore-fail-on-non-empty "$path"
    else
        rm -f "$path"
    fi
done
