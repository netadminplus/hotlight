# OpenWrt Hotspot — Product Requirements Document

**Date:** 2026-11-26  
**Status:** Draft  

---

## #1 Executive Summary & Feasibility

**YES — 100% possible.** Every MikroTik Hotspot feature can be replicated on OpenWrt as a self-contained installable software package, including local user management, RADIUS integration, bandwidth limits, walled garden, login page customization, and a full web UI. No feature is blocked by hardware or OS constraints.

- **Product:** OpenWrt Hotspot — an installable `.apk`/`.ipk` package for OpenWrt routers
- **Goal:** Replicate MikroTik Hotspot feature-for-feature on any OpenWrt-supported device
- **Web UI:** Full configuration wizard and dashboard via LuCI (OpenWrt's native web interface)
- **Licensing:** Free tier (up to 5 clients) and Paid tier (unlimited clients, license key from your website)
- **Architecture support:** Every CPU OpenWrt supports — ARM, MIPS, x86, RISC-V, PowerPC (1,160+ devices)

---

## #2 MikroTik Hotspot — Full Feature Inventory

Sources: [MikroTik official docs](https://help.mikrotik.com/docs/spaces/ROS/pages/56459266/HotSpot+-+Captive+portal) | [MikroTik manual](https://manual.mikrotik.com/docs/authentication-authorization-accounting/hotspot-captive-portal/)

| # | Feature | Description |
|---|---------|-------------|
| 1 | HTTP-CHAP Auth | Username/password login via browser with MD5 hashing |
| 2 | HTTP-PAP Auth | Plain-text username/password login over HTTP |
| 3 | HTTPS Auth | Encrypted login page with SSL certificate |
| 4 | MAC Authentication | Auto-login by device MAC address |
| 5 | MAC-Cookie Auth | Persistent device login via cookie + MAC pairing |
| 6 | Cookie Auth | Auto re-login from prior session cookie |
| 7 | Trial Access | Time-limited access with no account (prefix T-) |
| 8 | Local User Database | Create/manage users locally on the router |
| 9 | RADIUS Integration | External auth + accounting via RADIUS server |
| 10 | User Profiles | Shared settings groups (rate limit, timeout, shared users) |
| 11 | Per-user Rate Limiting | Upload/download caps with burst support |
| 12 | Session Timeout | Auto-logout after max session duration |
| 13 | Idle Timeout | Logout on inactivity |
| 14 | Keepalive Timeout | Detect and remove dead sessions |
| 15 | Data Volume Limits | limit-bytes-total, limit-uptime per user |
| 16 | Concurrent Session Limit | Max simultaneous logins per account (shared-users) |
| 17 | Walled Garden (HTTP) | Allow domains/URLs without login (wildcard + regex) |
| 18 | Walled Garden (IP) | Allow IPs/ports/protocols without login |
| 19 | IP Bindings | Bypass, block, or static-NAT specific MACs/IPs |
| 20 | DHCP-based Captive Portal | RFC 7710 Option 114 advertisement |
| 21 | Login Page Customization | Custom HTML/CSS branding for splash page |
| 22 | HTTPS Login Page | SSL-secured splash page |
| 23 | Advertisements | Forced popups at configurable intervals |
| 24 | on-login Script | Run script when user authenticates |
| 25 | on-logout Script | Run script on disconnect with session variables |
| 26 | Session Accounting | Track uptime, bytes in/out, packet counts |
| 27 | RADIUS Accounting | Send session records to RADIUS server |
| 28 | RADIUS Interim Updates | Periodic accounting updates to RADIUS |
| 29 | Dynamic Firewall Chains | hotspot, hs-unauth, hs-auth, pre-hotspot chains |
| 30 | DNS Interception | Redirect DNS queries to captive portal |
| 31 | SMTP Redirect | Force outbound SMTP through router |
| 32 | Active Session View | Real-time list of logged-in users |
| 33 | Cookie / Host Management | View/expire active session cookies |
| 34 | Host Tracking | Track all devices (authed and unauthed) |
| 35 | Multi-interface Support | Bridge multiple ports under one hotspot |
| 36 | Domain-based RADIUS | Route auth to different RADIUS per domain |

---

## #3 Free vs Paid Tier

| Capability | Free Tier | Paid Tier |
|-----------|-----------|-----------|
| Max concurrent clients | 5 | Unlimited |
| Local user database | Yes | Yes |
| RADIUS integration | No | Yes |
| Bandwidth limits per user | Yes | Yes |
| Walled garden | Yes | Yes |
| Login page customization | Basic (logo + colors) | Full HTML/CSS |
| Advertisement module | No | Yes |
| on-login / on-logout scripts | No | Yes |
| Session accounting export | No | Yes |
| Support | Community | Email/ticket |

**License enforcement:**
- License key purchased from your website
- Key entered in LuCI web UI
- `hs-daemon` calls your license API on first boot to validate
- Result cached locally; re-validated every 7 days
- Validation fails: 72-hour grace period, then drops to free tier (no outage)
- No internet: 30-day offline grace period

**Pricing model (suggested — PM to confirm):**
- Free: 0, forever, 5 clients
- Personal: one-time or annual, up to 50 clients
- Business: annual, unlimited clients + RADIUS + ads module

---

## #4 Web UI Requirements

The web interface is a LuCI app (`luci-app-hotspot`). Accessible from the router's existing admin panel.

**Setup Wizard (first-run):**
1. Welcome screen + license key entry (or skip for free tier)
2. Select hotspot interface (WiFi / LAN / bridge)
3. Set network name, IP pool, DNS
4. Configure splash page (upload logo, set colors, preview)
5. Set default profile (bandwidth limits, session timeout)
6. Review summary → Apply

**Main Tabs:**

| Tab | What it does |
|-----|-------------|
| Dashboard | Live view: active sessions, client count, bandwidth usage |
| Users | Add/edit/delete local users; assign profiles; view usage stats |
| Profiles | Create/edit profiles (rate limits, timeouts, shared-users) |
| Walled Garden | Manage allowed hosts/IPs without login |
| IP Bindings | Bypass, block, or static-NAT specific devices |
| Splash Page | Live preview + HTML/CSS editor (paid) or basic logo/color (free) |
| RADIUS | Configure RADIUS server address, secret, accounting (paid) |
| Advertisements | Ad schedule, URL, interval (paid) |
| Session Log | Historical session records with export |
| Settings | License key, hotspot enable/disable, advanced options |

**UI Requirements:**
- Mobile-responsive
- Works on OpenWrt's default uhttpd (no nginx required)
- No external CDN dependencies (all assets bundled)
- Works offline during setup

---

## #5 Development Roadmap

| Phase | Deliverable | Scope |
|-------|------------|-------|
| Phase 1 | Core Hotspot Engine | openNDS, local user DB, basic splash page, session management, rate limiting |
| Phase 2 | LuCI Web UI | Setup wizard, Users tab, Profiles tab, Dashboard |
| Phase 3 | RADIUS Module | CoovaChilli integration, RADIUS auth + accounting |
| Phase 4 | Advanced Features | Walled garden UI, IP bindings, scripts, advertisement module |
| Phase 5 | Licensing System | License daemon, API endpoint, free/paid enforcement |
| Phase 6 | Multi-arch Builds | OpenWrt SDK pipeline, .ipk + .apk output for all architectures |
| Phase 7 | QA & Launch | Test on 5+ device models, install docs, publish |
