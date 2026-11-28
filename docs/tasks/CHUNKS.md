# HotLight — Development Chunks

**Last updated:** 2026-11-28  
**Rule:** Build → Test → Report → Debug → PM approves → Next chunk. Never skip steps.

---

## Expert Notes (Architect's Assessment)

Before the chunks, three architectural decisions confirmed:

1. **hs-daemon written in C** — not Lua, not shell. OpenWrt embedded devices need a compiled daemon for session management and firewall control. Shell scripts would be too slow and unreliable for concurrent client management.
2. **UCI flat-file for config, SQLite for session DB** — UCI is OpenWrt's native config system (all tools already know it). Session data (active connections, byte counters) goes in a lightweight SQLite DB in `/tmp/` (RAM, fast) with periodic flush to `/etc/hotlight/` (persistent).
3. **Chunk order is non-negotiable** — each chunk's output is the foundation for the next. RADIUS depends on the auth system. LuCI depends on the daemon. Licensing depends on the daemon. No chunk can be skipped.

---

## Missing Tasks Identified (Added Before Starting)

These were missing from the original 87 tasks and must be added:

| # | Missing Task | Why needed | Chunk |
|---|-------------|-----------|-------|
| M1 | Design UCI config schema for hotlight | Config structure must be decided before any code is written | Before C1 |
| M2 | Design hs-daemon internal API (IPC between LuCI and daemon) | LuCI calls the daemon — interface must be defined first | Before C4 |
| M3 | Set up x86_64 QEMU/VM test environment for OpenWrt | Need a way to test without physical hardware | C1 |
| M4 | Design default splash page (HTML/CSS — professional look) | First impression of the product | C1 |
| M5 | Move CI/CD pipeline setup to Chunk 1 | Should be building from day one, not Phase 6 | C1 |

---

## The 10 Development Chunks

### CHUNK 1 — Foundation + Working Captive Portal
**"Install it, connect to WiFi, get the splash page, log in, reach the internet"**

Covers: SDK setup, package skeleton, Makefile, CI pipeline, openNDS integration, dnsmasq config, iptables manager, hs-daemon core, HTTP-PAP + HTTP-CHAP auth, HTTPS splash page, default splash page design, x86_64 VM test

Tasks: M1, M3, M4, M5, T01–T12, T31, T32, T33

**Done when:** `opkg install hotlight` on OpenWrt x86_64 VM → connect a device → splash page appears → user logs in with username/password → device reaches internet → verified in logs

---

### CHUNK 2 — Full Authentication + User Management
**"All 7 login methods work. Users, profiles, session limits all enforced."**

Covers: MAC auth, cookie auth, MAC-cookie auth, trial access, local user database (UCI), user profiles, session timeout, idle timeout, keepalive, data volume limits, concurrent session limits, rate limiting (tc HTB with burst)

Tasks: T13–T22

**Done when:** All 7 auth methods tested. Create a user, assign a profile with 2Mbps limit and 1-hour session timeout → user gets limited bandwidth → auto-logged out after 1 hour → data volume limit enforced → verified on VM

---

### CHUNK 3 — Network Control
**"Walled garden bypasses work. IP bindings work. Full network-layer control."**

Covers: Walled garden HTTP domain-based, walled garden IP/port-based, IP bindings (bypass/block/static NAT), session accounting (bytes/packets/uptime), on-login/on-logout scripts, SMTP redirect, RFC 7710 Option 114

Tasks: T23–T30

**Done when:** Add a domain to walled garden → unauthenticated device reaches it without login. Block a MAC address → device cannot connect. Rate-limited user shows correct byte counts. on-login script fires and writes to a log file.

---

### CHUNK 4 — LuCI Core Interface
**"The whole product is now configurable from a browser. No SSH needed after install."**

Covers: LuCI app skeleton, first-run wizard (5 steps), Dashboard (live sessions), Users tab (CRUD), Profiles tab (CRUD), UCI↔daemon IPC design (M2)

Tasks: M2, T34, T35, T36, T37, T38, T45

**Done when:** Fresh install → open browser → wizard completes setup in under 5 minutes → Dashboard shows live session → add a user via UI → user logs in → appears in dashboard → no SSH required for any of this

---

### CHUNK 5 — LuCI Complete Interface
**"Every feature is accessible and configurable from the web UI."**

Covers: Walled Garden tab, IP Bindings tab, Splash Page tab (upload + live preview), Session Log tab (with CSV export), Settings tab (license key), Diagnostics tab

Tasks: T39–T44

**Done when:** Upload a custom HTML splash page via UI → preview shows immediately. Add walled garden rule via UI → works. Export session log as CSV → valid file. All 11 LuCI tabs functional.

---

### CHUNK 6 — RADIUS Module
**"Enterprise authentication works. External RADIUS server controls access and accounting."**

Covers: FreeRADIUS3 client integration, RADIUS PAP/CHAP auth, accounting (Start/Stop/Interim), CoA support, domain-based routing, billing presets (daloRADIUS, Splynx), RADIUS LuCI config page

Tasks: T46–T52

**Done when:** Configure a FreeRADIUS server → hotlight authenticates users against it → accounting records appear in RADIUS log → CoA disconnect works → verified with daloRADIUS preset

---

### CHUNK 7 — Licensing System
**"Free tier is enforced. Paid license key unlocks full product. No config file bypass possible."**

Covers: License key format design (HMAC-SHA256 signed token), license daemon, free tier hard limit (5 clients), offline grace period, license API server backend, key generation system, LuCI license activation, Gumroad/Lemon Squeezy payment setup

Tasks: T56–T63

**Done when:** Without key → 6th client blocked with "hotspot full" message. Paste valid key in LuCI → 6th client connects. Delete/edit the license file → reverts to free tier (signature invalid). Kill daemon → hotspot stops entirely.

---

### CHUNK 8 — Advertisement Module
**"Paid users can monetize their hotspot by showing timed ads."**

Covers: Advertisement module (forced popup at intervals), advertisement LuCI page, advanced JSON/CSV session export

Tasks: T53–T55

**Done when:** Configure 5-minute ad interval → authenticated user gets popup after 5 minutes → verified on a real browser. Session export returns valid JSON.

---

### CHUNK 9 — Multi-Architecture Builds + Install Script
**"One install command works on every OpenWrt router regardless of CPU."**

Covers: GitHub Actions CI pipeline, builds for mips_24kc, mipsel_24kc, aarch64, arm_cortex-a7, x86_64, .ipk (v24.10) + .apk (v25) packages, install script (setup.sh), physical device testing on MIPS and ARM

Tasks: T64–T75

**Done when:** `wget -O - https://packages.hotlight.io/setup.sh | sh` succeeds on:
- x86_64 VM ✅
- Physical MIPS router (Atheros-based) ✅  
- Physical ARM router ✅

---

### CHUNK 10 — QA, Documentation + Launch
**"Every MikroTik feature verified. Docs written. Product is live."**

Covers: End-to-end testing all 36 MikroTik features on 3 architectures, installation documentation, GitHub README, hotlight.io landing page, package feed setup, OpenWrt forum announcement, Reddit announcement, YouTube launch video script

Tasks: T76–T87

**Done when:** All 36 features verified on MIPS + ARM + x86. README published. Forum post live. YouTube script ready.

---

## Chunk Summary

| # | Chunk | Key Output | Testable? |
|---|-------|-----------|----------|
| C1 | Foundation + Captive Portal | Working hotspot install on VM | ✅ Login works |
| C2 | Auth + User Management | All 7 auth methods + rate limiting | ✅ All enforced |
| C3 | Network Control | Walled garden + IP bindings | ✅ Bypass works |
| C4 | LuCI Core | Wizard + Dashboard + Users | ✅ Browser-only setup |
| C5 | LuCI Complete | All 11 tabs functional | ✅ Full UI |
| C6 | RADIUS | Enterprise auth + accounting | ✅ RADIUS verified |
| C7 | Licensing | Freemium enforced | ✅ Bypass blocked |
| C8 | Advertisements | Ad popups + export | ✅ Ad fires |
| C9 | Multi-arch + Install | Works on real hardware | ✅ All CPUs |
| C10 | QA + Launch | Product live | ✅ All 36 features |
