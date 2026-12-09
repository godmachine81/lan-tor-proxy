Name: lan-tor-proxy
Version: 1.0.0
Release: 1%{?dist}
Summary: LAN Tor SOCKS5 Gateway & Notifier
License: MIT
BuildArch: noarch
Requires: tor curl python3 iproute libnotify
%description
LAN-restricted Tor SOCKS5 proxy (:9050) with stream isolation, torctl CLI, and desktop alerts.
