#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRV="${1:-}"
[[ -z "$SRV" ]] && read -rp "Enter Tor gateway hostname or LAN IP: " SRV
mkdir -p "${HOME}/.local/bin" "${HOME}/.config"
install -m 0755 "$DIR/client/torctl" "${HOME}/.local/bin/torctl"
ln -sf "${HOME}/.local/bin/torctl" "${HOME}/.local/bin/tor-service"
install -m 0755 "$DIR/client/tor-notify-local" "${HOME}/.local/bin/tor-notify-local"
printf 'TOR_SERVER="%s"\n' "$SRV" > "${HOME}/.config/lan-tor-proxy.conf"
