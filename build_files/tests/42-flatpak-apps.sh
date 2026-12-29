#!/usr/bin/env bash
# Smoke test of 42-flatpak-apps.sh: the image's apps, and nothing else, in the
# default Flatpak list; the installer reads that list, and its self-test.
#
# Usage: run by tests/run.sh inside the image (offline, on the cleaned tree).
# Output: one `OK: <what>` or `FAIL: <what>` line per check, on stdout.
# Exit status: 0 on any outcome; the runner judges the FAIL lines.
set -euo pipefail

# shellcheck source=lib.sh
source "$(dirname "$(realpath "$0")")/lib.sh"

IMAGE_APPS=/usr/share/bazzite-63/flatpak-apps
MANAGER=/usr/libexec/bazzite-63-flatpak-manager
APPS="org.mozilla.thunderbird me.proton.Pass io.dbeaver.DBeaverCommunity org.remmina.Remmina"
APPS+=" com.parsecgaming.parsec com.discordapp.Discord"

check_install_list() {
    local listed

    listed=$(paste -sd ' ' "$IMAGE_APPS" 2> /dev/null || true)

    if [ "$listed" = "$APPS" ]; then
        echo "OK: $IMAGE_APPS lists the image's apps"
    else
        echo "FAIL: $IMAGE_APPS: ${listed:-missing}"
    fi

    if grep -qxF "INSTALL_LIST=\${INSTALL_LIST:-$IMAGE_APPS}" "$MANAGER"; then
        echo "OK: $MANAGER installs that list"
    else
        echo "FAIL: $MANAGER does not read $IMAGE_APPS"
    fi
}

check_install_list
check_self_test flatpak-manager "$MANAGER"
