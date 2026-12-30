#!/bin/bash

check() {
    return 0
}

depends() {
    echo systemd
}

# systemd waits 45 seconds for the gpt-auto-root device.
# The device appears only after the user enters the PIN.
# Without this file, a slow PIN entry ends the boot in the emergency shell.
install() {
    # dracut sets both variables.
    # shellcheck disable=SC2154
    local dropin="$initdir$systemdsystemunitdir/dev-gpt\\x2dauto\\x2droot.device.d"
    mkdir -p "$dropin"
    printf '[Unit]\nJobTimeoutSec=infinity\n' > "$dropin/50-wait-for-pin.conf"
}
