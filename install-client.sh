#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

NONINTERACTIVE=0
[[ "${1:-}" == "--yes" || "${1:-}" == "-y" ]] && { NONINTERACTIVE=1; shift; }

SRV="${1:-}"
if [[ -z "$SRV" ]]; then
    if [[ "$NONINTERACTIVE" -eq 0 && -t 0 ]]; then
        read -rp "Enter Tor gateway hostname or LAN IP [tor-gateway]: " INPUT_SRV
        SRV="${INPUT_SRV:-tor-gateway}"
    else
        SRV="tor-gateway"
    fi
fi

mkdir -p "${HOME}/.local/bin" "${HOME}/.config"
install -m 0755 "$DIR/client/torctl" "${HOME}/.local/bin/torctl"
ln -sf "${HOME}/.local/bin/torctl" "${HOME}/.local/bin/tor-service"
install -m 0755 "$DIR/client/tor-notify-local" "${HOME}/.local/bin/tor-notify-local"
printf 'TOR_SERVER="%s"\n' "$SRV" > "${HOME}/.config/lan-tor-proxy.conf"
echo "Client installed for ${SRV}! Test with: torctl status"
