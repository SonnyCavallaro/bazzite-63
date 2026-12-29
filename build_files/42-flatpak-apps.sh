#!/usr/bin/env bash
# This image's GUI apps are its default Flatpak list: Flatpaks update in
# place, without a rebuild or a reboot. `ujust install-default-flatpaks`
# (bazzite-63-flatpak-manager) installs the list on a host, on demand.
#
# Usage: run by build.sh; no arguments.
# Writes: the app ids, one per line, in /usr/share/bazzite-63/flatpak-apps.
# Exit status: 0 done; the build stops on the first command that fails.

# shellcheck source=lib/env.sh
source "$(dirname "$(realpath "$0")")/lib/env.sh"

IMAGE_APPS=/usr/share/bazzite-63/flatpak-apps
APPS=(
    org.mozilla.thunderbird
    me.proton.Pass
    io.dbeaver.DBeaverCommunity
    org.remmina.Remmina
    com.parsecgaming.parsec
    com.discordapp.Discord
)

mkdir -p "$(dirname "$IMAGE_APPS")"
printf '%s\n' "${APPS[@]}" > "$IMAGE_APPS"

log "flatpak-apps: ${#APPS[@]} apps in the default list"
