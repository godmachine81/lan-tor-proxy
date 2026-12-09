# Firefox & Browser Extension Setup

1. Install **FoxyProxy Standard** or **ZeroOmega** in Firefox.
2. Create a proxy profile: Type `SOCKS5`, Host `<server-ip>`, Port `9050`, blank username/password.
3. Enable **Proxy DNS when using SOCKS v5** (or set `network.proxy.socks_remote_dns = true` in `about:config`) to prevent DNS leaks.
4. Switch to the Tor profile and visit `check.torproject.org` to confirm.
