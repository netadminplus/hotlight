# HotLight — Development Chunks

**Last updated:** 2026-11-28  
**Rule:** Build → Test → Report → PM approves → Next chunk. Never skip.

---

## Quick Reference Table

| # | Chunk | What it delivers | Done when |
|---|-------|-----------------|-----------|
| **C1** | Foundation + Captive Portal | Working hotspot install, login flow, splash page | `opkg install hotlight` works; device connects, sees splash page, logs in, reaches internet |
| **C2** | Full Auth + User Management | All 7 auth methods, user DB, profiles, rate limiting, all timeouts | All 7 auth methods verified; bandwidth cap and session timeout enforced |
| **C3** | Network Control | Walled garden, IP bindings, session accounting, scripts, SMTP | Walled garden domain bypass works; blocked MAC can't connect; on-login script fires |
| **C4** | LuCI Core Interface | First-run wizard, dashboard, users tab, profiles tab | Full hotspot setup done via browser in under 5 min — no SSH after install |
| **C5** | LuCI Complete Interface | All 11 LuCI tabs functional | Walled garden, IP bindings, splash upload, session log, settings, diagnostics all work |
| **C6** | RADIUS Module | External RADIUS auth + accounting + CoA | RADIUS server controls access; session records appear in RADIUS log |
| **C7** | Licensing System | Free tier enforced; paid key unlocks | 6th client blocked without key; editing license file reverts to free tier; bypass impossible |
| **C8** | Advertisement Module | Timed ad popups, advanced session export | Ad popup fires on schedule in real browser; JSON export valid |
| **C9** | Multi-arch Builds + Install Script | One install command on any OpenWrt CPU | `wget \| sh` succeeds on physical MIPS router, physical ARM router, and x86 VM |
| **C10** | QA + Documentation + Launch | All 36 MikroTik features verified; product publicly live | All 36 features confirmed on 3 architectures; README published; forum post live |

---

## Expert Notes (Architect)

Before every chunk starts:
1. No work begins without tasks checked in TASKS.md
2. No next chunk starts without PM "proceed" approval after report
3. If a bug in one chunk affects a future chunk — flag it in the report immediately

---

## C1 — Foundation + Captive Portal

**Covers:** OpenWrt SDK setup, package skeleton, CI pipeline (GitHub Actions), openNDS integration, hs-daemon C core, shell CGI FAS server, Lua auth library, UCI config schema, default splash page, hotlight-ctl CLI

**Architecture decision:** uhttpd in CGI mode (not mod-lua) — most reliable across all OpenWrt versions with no extra dependencies.

**Flow:**
```
Client connects to WiFi
  → Gets IP from dnsmasq
  → HTTP request intercepted by openNDS
  → Redirected to http://[router-ip]:2050/cgi-bin/hotlight.sh?clientid=...
  → Shell CGI renders login form
  → User submits credentials → validated against UCI user DB via Lua
  → ndsctl auth [clientid] → openNDS opens firewall for that client
  → Client reaches internet
```

---

## C2 — Full Auth + User Management

**Covers:** MAC auth, cookie auth, MAC-cookie, trial access, rate limiting (tc HTB with burst), data volume limits, concurrent session limit (shared-users), keepalive timeout

---

## C3 — Network Control

**Covers:** Walled garden HTTP (domain + regex), walled garden IP/port, IP bindings (bypass/block/NAT), session accounting (bytes/packets/uptime), on-login/on-logout hooks, SMTP redirect, RFC 7710 Option 114

---

## C4 — LuCI Core Interface

**Covers:** LuCI app skeleton with MVC structure, first-run wizard (5 steps), dashboard (live sessions + stats), users tab (CRUD + usage), profiles tab (CRUD)

---

## C5 — LuCI Complete Interface

**Covers:** Walled Garden tab, IP Bindings tab, Splash Page tab (upload + live preview), Session Log tab (export CSV), Settings tab (license key), Diagnostics tab (daemon health check)

---

## C6 — RADIUS Module

**Covers:** FreeRADIUS3 client lib, RADIUS PAP/CHAP auth, Acct-Start/Stop/Interim, CoA (Change of Authorization), multi-realm domain routing, billing presets (daloRADIUS, Splynx, User Manager), RADIUS config tab in LuCI

---

## C7 — Licensing System

**Covers:** HMAC-SHA256 signed license token, license daemon (hs-license), 5-client free tier hard limit, 30-day offline grace period, license API server backend, key generation system, LuCI license activation, Gumroad/Lemon Squeezy payment integration

---

## C8 — Advertisement Module

**Covers:** Forced ad popup at configurable intervals, ad LuCI config page, advanced JSON/CSV session export API

---

## C9 — Multi-arch Builds + Install Script

**Covers:** GitHub Actions CI for mips_24kc, mipsel_24kc, aarch64, arm_cortex-a7, x86_64 — .ipk (v24.10) + .apk (v25) — setup.sh install script — physical device testing on MIPS and ARM

---

## C10 — QA + Documentation + Launch

**Covers:** End-to-end verification of all 36 MikroTik features on 3 architectures, GitHub README, hotlight.io landing page, package feed setup, OpenWrt Forum announcement, Reddit posts, YouTube launch video script
