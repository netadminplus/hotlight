# HotLight — Master Task List

**Project:** HotLight — MikroTik Hotspot for OpenWrt  
**Last updated:** 2026-11-27  
**Rules:** One task In Progress at a time. Every new instruction = new task first. Never drop unanswered questions.

---

## ❓ Unanswered Questions (PM input needed — never drop these)

| # | Question | Asked | Status |
|---|----------|-------|--------|
| Q1 | Pricing tiers confirmed? Suggested: Free (5 clients) / €19 Personal (50 clients) / €49 Business (unlimited) | 2026-11-26 | ⏸ Waiting |
| Q2 | License API hosted where? (your own server, or a hosted service like Railway/Render?) | 2026-11-26 | ⏸ Waiting |

---

## ⏸ Waiting — Needs PM Action

| # | Task | Waiting for | Priority |
|---|------|------------|---------|
| W1 | Register hotlight.io domain | PM to register on Namecheap — takes 3 min | 🔥 Urgent |
| W2 | Create GitHub repository "hotlight" | PM to create under their GitHub account | 🔥 Urgent |
| W3 | Confirm pricing tiers (Q1) | PM answer to Q1 | Medium |
| W4 | Confirm license API hosting (Q2) | PM answer to Q2 | Low (needed for Phase 5 only) |

---

## 🔴 Blocked

| # | Task | Blocked by |
|---|------|-----------|
| B1 | Write package Makefile with correct package name | W2 — need GitHub repo URL first |
| B2 | License daemon implementation | W4 — need to know API hosting |
| B3 | License API server | W4 — need to know API hosting |

---

## 🟡 In Progress

| # | Task | Phase |
|---|------|-------|
| T01 | Set up OpenWrt SDK development environment | Pre-dev |

---

## ⚪ Todo — Ordered by Priority

### Pre-Development

| # | Task | Depends on | Priority |
|---|------|-----------|---------|
| T02 | Create OpenWrt SDK Docker build environment | T01 | 🔥 |
| T03 | Create package directory structure for HotLight | T01 | 🔥 |
| T04 | Write base Makefile for luci-app-hotlight | B1 unblocked | 🔥 |
| T05 | Write base Makefile for hotlight-core package | B1 unblocked | 🔥 |

### Phase 1 — Core Hotspot Engine

| # | Task | Depends on | Priority |
|---|------|-----------|---------|
| T06 | Integrate openNDS as captive portal engine | T03 | 🔥 |
| T07 | Configure dnsmasq for DNS interception and DHCP | T06 | 🔥 |
| T08 | Implement iptables/nftables firewall rule manager | T06 | 🔥 |
| T09 | Implement hs-daemon core skeleton (C daemon, UCI config) | T03 | 🔥 |
| T10 | Implement HTTP-PAP authentication in hs-daemon | T09 | 🔥 |
| T11 | Implement HTTP-CHAP authentication (MD5) in hs-daemon | T09 | 🔥 |
| T12 | Implement HTTPS login page support (uhttpd + mbedTLS) | T09 | 🔥 |
| T13 | Implement MAC address authentication | T09 | High |
| T14 | Implement Cookie authentication | T09 | High |
| T15 | Implement MAC-Cookie authentication | T14 | High |
| T16 | Implement Trial user logic (temp users, auto-cleanup) | T09 | High |
| T17 | Implement local user database (UCI flat-file) | T09 | 🔥 |
| T18 | Implement user profiles system | T17 | 🔥 |
| T19 | Implement session management (idle/keepalive/session timeout) | T09 | 🔥 |
| T20 | Implement data volume limits (bytes in/out/total per user) | T08 | High |
| T21 | Implement concurrent session limits (shared-users) | T17 | High |
| T22 | Implement per-user rate limiting — tc HTB with burst | T08 | 🔥 |
| T23 | Implement walled garden — HTTP domain-based (dnsmasq + iptables) | T08 | High |
| T24 | Implement walled garden — IP/port-based (iptables rules) | T08 | High |
| T25 | Implement IP bindings — bypass, block, static NAT | T08 | High |
| T26 | Implement session accounting (bytes, packets, uptime tracking) | T09 | High |
| T27 | Implement on-login script hook | T09 | Medium |
| T28 | Implement on-logout script hook with session variables | T09 | Medium |
| T29 | Implement SMTP redirect (iptables port 25 redirect) | T08 | Medium |
| T30 | Implement DHCP-based captive portal (RFC 7710 Option 114 via dnsmasq) | T07 | Medium |
| T31 | Create basic default splash page HTML template | T12 | 🔥 |
| T32 | Implement splash page variable substitution (username, mac, etc.) | T31 | High |
| T33 | Build and test Phase 1 on x86_64 VM | T32 | 🔥 |

### Phase 2 — LuCI Web UI

| # | Task | Depends on | Priority |
|---|------|-----------|---------|
| T34 | Create LuCI app skeleton (luci-app-hotlight, MVC structure) | T33 | 🔥 |
| T35 | Implement first-run wizard (5 pages: Welcome, Network, Splash, Profile, Done) | T34 | 🔥 |
| T36 | Implement Dashboard page (live sessions, client count, bandwidth) | T34 | 🔥 |
| T37 | Implement Users tab (add/edit/delete/view usage) | T34 | 🔥 |
| T38 | Implement Profiles tab (add/edit/delete profiles) | T34 | 🔥 |
| T39 | Implement Walled Garden tab (add/remove domains and IPs) | T34 | High |
| T40 | Implement IP Bindings tab (bypass/block/NAT rules) | T34 | High |
| T41 | Implement Splash Page tab (upload HTML/CSS, live preview) | T34 | High |
| T42 | Implement Session Log tab (history table, CSV export) | T34 | Medium |
| T43 | Implement Settings tab (license key entry, enable/disable) | T34 | 🔥 |
| T44 | Implement Diagnostics tab (daemon status, test connectivity) | T34 | Medium |
| T45 | Build and test full LuCI UI on x86_64 VM | T44 | 🔥 |

### Phase 3 — RADIUS Module (hotlight-radius package)

| # | Task | Depends on | Priority |
|---|------|-----------|---------|
| T46 | Integrate FreeRADIUS3 client library into hs-daemon | T33 | High |
| T47 | Implement RADIUS authentication (PAP/CHAP over RADIUS) | T46 | High |
| T48 | Implement RADIUS accounting (Acct-Start/Stop/Interim) | T46 | High |
| T49 | Implement RADIUS CoA — Change of Authorization support | T47 | Medium |
| T50 | Implement domain-based RADIUS routing | T47 | Medium |
| T51 | Add RADIUS billing presets (daloRADIUS, Splynx, User Manager) | T47 | Medium |
| T52 | Implement RADIUS LuCI configuration page | T45 | High |

### Phase 4 — Advanced Features

| # | Task | Depends on | Priority |
|---|------|-----------|---------|
| T53 | Implement advertisement module (popup at configurable intervals) | T33 | Medium |
| T54 | Implement advertisement LuCI configuration page | T53 | Medium |
| T55 | Implement advanced session JSON/CSV export API | T42 | Low |

### Phase 5 — Licensing System

| # | Task | Depends on | Priority |
|---|------|-----------|---------|
| T56 | Design license key format (router MAC + features + expiry, signed) | T33 | High |
| T57 | Implement license daemon (hs-license) — validates key, enforces limits | T56 | High |
| T58 | Implement free tier hard limit (5 concurrent clients, feature gates) | T57 | 🔥 |
| T59 | Implement offline grace period (30-day local cache) | T57 | High |
| T60 | Build license API server backend (validate key, return signed response) | B2 unblocked | High |
| T61 | Build license key generation system (admin tool on your server) | T60 | High |
| T62 | Implement license key activation in LuCI Settings tab | T57 | High |
| T63 | Set up payment integration (Gumroad or Lemon Squeezy) for key sales | T61 | High |

### Phase 6 — Multi-Architecture Builds

| # | Task | Depends on | Priority |
|---|------|-----------|---------|
| T64 | Set up OpenWrt SDK CI pipeline (GitHub Actions) | W2 unblocked | High |
| T65 | Build and test: mips_24kc (MIPS big-endian — Atheros AR9xxx) | T64 | 🔥 |
| T66 | Build and test: mipsel_24kc (MIPS little-endian — MT7621/MT7628) | T64 | 🔥 |
| T67 | Build and test: aarch64_cortex-a53 (ARM64) | T64 | 🔥 |
| T68 | Build and test: arm_cortex-a7 (ARM32) | T64 | High |
| T69 | Build and test: x86_64 | T64 | 🔥 |
| T70 | Produce .ipk packages for OpenWrt v24.10 | T65 | 🔥 |
| T71 | Produce .apk packages for OpenWrt v25 | T65 | High |
| T72 | Write and test install script (setup.sh — wget \| sh) | T70 | 🔥 |
| T73 | Test install script on physical MIPS router | T72 | 🔥 |
| T74 | Test install script on physical ARM router | T72 | 🔥 |
| T75 | Test install script on x86 VM | T72 | 🔥 |

### Phase 7 — QA & Launch

| # | Task | Depends on | Priority |
|---|------|-----------|---------|
| T76 | End-to-end hotspot test on physical MIPS router | T73 | 🔥 |
| T77 | End-to-end hotspot test on physical ARM router | T74 | 🔥 |
| T78 | End-to-end hotspot test on x86 VM | T75 | 🔥 |
| T79 | Validate all 36 MikroTik features work on each architecture | T76 | 🔥 |
| T80 | Write installation documentation | T79 | High |
| T81 | Write GitHub README (badges, install command, features, screenshots) | T80 | High |
| T82 | Set up hotlight.io landing page (download + buy) | W1 unblocked | High |
| T83 | Set up package feed hosting (packages.hotlight.io) | T70 | High |
| T84 | Write OpenWrt Forum announcement post | T81 | High |
| T85 | Write Reddit announcement (r/openwrt, r/homelab, r/selfhosted) | T81 | Medium |
| T86 | Produce YouTube launch video script | T79 | 🔥 |
| T87 | Record and publish YouTube installation guide video | T86 | 🔥 |

---

## ✅ Done

| # | Task | Completed |
|---|------|-----------|
| D1 | Product naming research and selection → HotLight | 2026-11-27 |
| D2 | MikroTik Hotspot full feature inventory (36 features) | 2026-11-26 |
| D3 | OpenWrt capabilities and architecture research | 2026-11-26 |
| D4 | Technical feasibility — all 36 features × all architectures confirmed | 2026-11-27 |
| D5 | Market research — no viable competitor exists | 2026-11-27 |
| D6 | Product strategy — build new, proprietary license, freemium model | 2026-11-27 |
| D7 | PRD — complete product requirements document | 2026-11-26 |
| D8 | Architecture document — components, data flow, tech decisions | 2026-11-26 |
| D9 | User story — install experience and YouTube video plan | 2026-11-27 |
| D10 | Confirm OpenWrt minimum version — v24.10 first, v25 second, v23 backport | 2026-11-27 |
| D11 | Trademark research — OpenWrt name cannot be used in product name | 2026-11-27 |
| D12 | Set up task management system (RULES.md + TASKS.md) | 2026-11-27 |

---

## 📊 Progress Summary

| Phase | Total Tasks | Done | In Progress | Remaining |
|-------|------------|------|-------------|-----------|
| Pre-Development | 5 | 0 | 1 | 4 |
| Phase 1 — Core Engine | 28 | 0 | 0 | 28 |
| Phase 2 — LuCI UI | 12 | 0 | 0 | 12 |
| Phase 3 — RADIUS | 7 | 0 | 0 | 7 |
| Phase 4 — Advanced | 3 | 0 | 0 | 3 |
| Phase 5 — Licensing | 8 | 0 | 0 | 8 |
| Phase 6 — Multi-arch | 12 | 0 | 0 | 12 |
| Phase 7 — QA & Launch | 12 | 0 | 0 | 12 |
| **Total** | **87** | **0** | **1** | **86** |
