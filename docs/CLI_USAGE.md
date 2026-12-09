# CLI Usage & Proxy Routing

## Tor Control Commands (`torctl` / `tor-service`)
- `torctl status` — Show status, active country pin, and live Tor exit IP
- `torctl newip` — Rotate to a fresh Tor exit IP
- `torctl clean-ip` — Auto-rotate until finding an exit IP that passes Cloudflare cleanly
- `torctl country <code|any>`
- `torctl test <url>` — Test reachability and Cloudflare status for a specific URL over Tor — Pin or clear exit country codes
- `torctl start | stop | restart` — Manage the Tor service

## Routing Terminal Tools Through Tor
- `ALL_PROXY="socks5h://<server-ip>:9050" curl -I https://torproject.org` (fast header/connectivity check)
- `export ALL_PROXY="socks5h://<server-ip>:9050"` (route `curl`, `git`, `yt-dlp`, or Python scripts through Tor)
