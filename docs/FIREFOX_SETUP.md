# Firefox & App Proxy Setup

1. Set FoxyProxy / ZeroOmega to `SOCKS5`, host `<server-ip>`, port `9050`, blank user/pass.
2. Enable **Proxy DNS when using SOCKS v5** (`network.proxy.socks_remote_dns = true`).
3. CLI apps: `ALL_PROXY="socks5h://<server-ip>:9050" curl -I https://torproject.org`
