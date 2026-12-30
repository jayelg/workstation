# On overlay storage, libsemanage cannot replace a policy store that a lower layer holds.
# The %post scriptlet of each later policy package then fails and dnf still reports success.
# This layer rebuilds the store on a tmpfs from every policy package in the image.
source /ctx/lib/selinux.helper.sh
ensure_checkpolicy
work=/tmp/policy-root
mkdir -p "$work/etc"
cp -a /etc/selinux "$work/etc/"
rm -rf "$work"/etc/selinux/targeted/{previous,tmp}
base=/tmp/trivalent_local_fixes
cat > "$base.te" << 'TE'
module trivalent_local_fixes 1.0;

require {
	type unconfined_trivalent_t;
	type unconfined_trivalent_script_t;
	type cgroup_t;
	type fusefs_t;
	type proc_t;
	type sysctl_dev_t;
	type unconfined_t;
	class filesystem { remount associate };
	class dir search;
}

allow unconfined_trivalent_script_t cgroup_t:filesystem remount;
allow unconfined_trivalent_script_t fusefs_t:filesystem remount;
allow unconfined_trivalent_script_t proc_t:filesystem associate;

allow unconfined_trivalent_t sysctl_dev_t:dir search;
allow unconfined_trivalent_t unconfined_t:dir search;
TE
checkmodule -M -m -o "$base.mod" "$base.te"
semodule_package -o "$base.pp" -m "$base.mod"
mapfile -t modules < <(rpm -qla '*-selinux' | grep -E '^/usr/share/selinux/packages/.*\.pp(\.bz2)?$')
semodule -n -p "$work" -s targeted -X 200 -i "${modules[@]}" "$base.pp"
rm -rf /etc/selinux/targeted
cp -a "$work/etc/selinux/targeted" /etc/selinux/targeted
diff -r "$work/etc/selinux/targeted" /etc/selinux/targeted
loaded="$(semodule -s targeted -lfull)"
for module in "${modules[@]}"; do
    name="$(basename "$module" .bz2)"
    grep -qE "^200 ${name%.pp} " <<< "$loaded" || {
        echo "the SELinux module ${name%.pp} is not in the image's policy" >&2
        exit 1
    }
done
