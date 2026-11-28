# Technical Architecture

**Date:** 2026-11-26

---

## Package Structure

```
openwrt-hotspot-core       — hs-daemon + firewall scripts + splash pages
openwrt-hotspot-radius     — optional RADIUS module (CoovaChilli)
openwrt-hotspot-ads        — optional advertisement module
luci-app-hotspot           — LuCI web interface
```

---

## Core Components

| Component | Role | Technology |
|-----------|------|------------|
| `hs-daemon` | Central auth engine: session control, user lookup, event scripts | C or Lua daemon |
| User Database | Local user + profile storage | UCI flat-file (default) or SQLite (128MB+ RAM) |
| Captive Portal Engine | Intercept unauthenticated traffic, redirect to splash page | openNDS (primary) |
| Splash Page Server | Serve login/logout/status pages | uhttpd (built into OpenWrt) |
| Firewall Manager | Write/remove iptables/nftables rules per session | Shell scripts called by hs-daemon |
| Bandwidth Enforcer | Per-user rate limits | tc (traffic control) + iptables marks |
| RADIUS Client | External auth + accounting | CoovaChilli (RADIUS module) |
| License Daemon | Enforce free/paid tier limits | HTTPS check against license API |
| LuCI App | Web UI | Lua + JavaScript (standard LuCI pattern) |

---

## Authentication Flow

```
Device connects to WiFi
  → Gets IP from dnsmasq
  → HTTP request intercepted by openNDS
  → Redirect to splash page (uhttpd)
  → User submits credentials
  → splash page POSTs to hs-daemon
  → hs-daemon checks local DB or RADIUS
  → On success: writes iptables ACCEPT rule + tc rate limit for IP/MAC
  → Session tracked (timeout + byte counters)
  → On logout/timeout: removes firewall rule, logs session, runs on-logout script
```

---

## OpenWrt Architecture Support

| Architecture | Example Devices | Build Target |
|-------------|----------------|--------------|
| ARM 64-bit | Raspberry Pi 4, MediaTek Filogic, IPQ807x | aarch64_generic |
| ARM 32-bit | IPQ40xx, various older routers | arm_cortex-a7 |
| MIPS 32-bit | Atheros AR9xxx, MT7621, MT7628 | mips_24kc |
| MIPS 64-bit | Octeon | mips64_octeon |
| x86 / x86_64 | PC-based routers, VMs | x86_64 |
| RISC-V | Emerging SBCs | riscv64_riscv64 |
| PowerPC | Older enterprise routers | powerpc_8540 |

**Build system:** OpenWrt SDK — builds all architectures from one codebase automatically.  
**Package formats:** `.ipk` for OpenWrt v24 and earlier; `.apk` for v25+. CI must produce both.

---

## Key Technical Decisions

| Decision | Choice | Reason |
|----------|--------|--------|
| Primary captive portal engine | openNDS | Actively maintained, OpenWrt-native |
| RADIUS engine | CoovaChilli | Best RADIUS support on OpenWrt |
| User DB default | UCI flat-file | Works on 32MB RAM devices |
| Web server | uhttpd | Already installed on every OpenWrt device |
| Web UI framework | LuCI | Native OpenWrt framework, no extra deps |
| License check | HTTPS to your API | Simple, works on any device with internet |

---

## Limitations & Solutions

| Limitation | Solution |
|-----------|---------|
| No built-in hotspot daemon | Bundle openNDS + our hs-daemon |
| Package format v24/v25 split | Build both .ipk and .apk in CI |
| Low RAM (32–64 MB) | Flat-file DB, minimal uhttpd, on-demand LuCI |
| Low flash (8–16 MB) | Split into base + optional modules |
| No persistent storage on some devices | Write DB to /etc/hotspot/ (JFFS2 partition) |
| IPv6 | Out of scope — IPv4 only, matches MikroTik behavior |
| No centralized license server built-in | Custom license daemon with offline grace period |
