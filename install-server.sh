#!/usr/bin/env bash
set -euo pipefail
[[ "$EUID" -ne 0 ]] && { echo "Run as root: sudo ./install-server.sh [--yes] [notify_user] [user@client_host]"; exit 1; }
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

NONINTERACTIVE=0
[[ "${1:-}" == "--yes" || "${1:-}" == "-y" ]] && { NONINTERACTIVE=1; shift; }

NOTIFY_USER="${1:-}"
REMOTE_TARGET="${2:-}"

if [[ "$NONINTERACTIVE" -eq 0 && $# -eq 0 && -t 0 ]]; then
    DEFAULT_USER="${SUDO_USER:-}"
    read -rp "Local username for desktop notifications [${DEFAULT_USER:-none}]: " INPUT_USER
    NOTIFY_USER="${INPUT_USER:-$DEFAULT_USER}"
    read -rp "Optional remote SSH notification target (user@client_host, or leave blank): " REMOTE_TARGET
elif [[ -z "$NOTIFY_USER" ]]; then
    NOTIFY_USER="${SUDO_USER:-}"
fi

if command -v dnf >/dev/null 2>&1; then dnf install -y tor curl python3 iproute libnotify
elif command -v apt-get >/dev/null 2>&1; then apt-get update && apt-get install -y tor curl python3 iproute2 libnotify-bin
elif command -v pacman >/dev/null 2>&1; then pacman -Sy --noconfirm tor curl python iproute2 libnotify
elif command -v zypper >/dev/null 2>&1; then zypper install -y tor curl python3 iproute2 libnotify-tools; fi

mkdir -p /etc/tor /var/log/tor /etc/systemd/system/tor.service.d
install -m 0644 "$DIR/tor/torrc" /etc/tor/torrc
install -m 0755 "$DIR/server/torctl" /usr/local/bin/torctl
ln -sf /usr/local/bin/torctl /usr/local/bin/tor-service
install -m 0755 "$DIR/server/tor-lan-watcher" /usr/local/bin/tor-lan-watcher
printf 'COOLDOWN=300\nNOTIFY_USERS="%s"\nREMOTE_TARGETS="%s"\n' "$NOTIFY_USER" "$REMOTE_TARGET" > /etc/lan-tor-proxy.conf
install -m 0644 "$DIR/systemd/tor-limits.conf" /etc/systemd/system/tor.service.d/limits.conf
install -m 0644 "$DIR/systemd/tor-lan-watcher.service" /etc/systemd/system/tor-lan-watcher.service
systemctl daemon-reload && systemctl enable --now tor.service tor-lan-watcher.service
echo "Server installed! Check status with: torctl status"
