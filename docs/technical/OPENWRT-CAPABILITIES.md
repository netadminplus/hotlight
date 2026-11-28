# OpenWrt Capabilities & Research Notes

**Date:** 2026-11-26  
**Sources:** OpenWrt official docs, community research, pistack.xyz comparison guide

---

## Supported Architectures

- ARM 32-bit and ARM 64-bit (Raspberry Pi, IPQ40xx, MediaTek Filogic, Rockchip)
- MIPS 32-bit and MIPS 64-bit (Atheros AR7/AR9, MediaTek MT7621/MT7628, Realtek)
- x86 / x86_64 (PC-based routers, virtualized environments)
- RISC-V
- PowerPC
- **1,160+ distinct devices across 63+ SoC platforms**

---

## Package Manager

| Version | Package Manager | File Format |
|---------|----------------|-------------|
| OpenWrt v24 and earlier | opkg | .ipk |
| OpenWrt v25+ | apk | .apk (APKv3/ADB format) |

> Note: .ipk packages from v24 do NOT install on v25+. Must build both formats.

---

## Relevant Built-in Tools

| Tool | Purpose |
|------|---------|
| iptables / nftables (Firewall4) | Packet filtering, NAT, traffic marking |
| tc (traffic control) | Per-connection bandwidth shaping |
| dnsmasq | DHCP + DNS server |
| uhttpd | Lightweight web server for splash pages |
| LuCI | Web UI framework for OpenWrt config |
| OpenSSL / mbedTLS | SSL/TLS for HTTPS login pages |
| UCI | Unified configuration interface (flat-file config system) |

---

## Available Captive Portal Packages

| Package | RADIUS | Bandwidth | Walled Garden | Accounting | Status |
|---------|--------|-----------|---------------|------------|--------|
| openNDS | Via FAS | Yes (iptables) | Yes | Via FAS | Actively maintained |
| CoovaChilli | Built-in | Yes | Yes | Full RADIUS | Maintenance mode |
| Nodogsplash | No | Yes (iptables) | Yes | Basic | Active but simple |

**Recommendation:** Use openNDS as primary engine. Use CoovaChilli only for the RADIUS module.

---

## OpenWrt SSH Access Status

- IP: 192.168.1.1, Port: 22
- Status: **Connection refused** during investigation (device may be offline or SSH disabled)
- Architecture data sourced from official documentation instead
