# Market Research — Existing OpenWrt Hotspot Solutions

**Date:** 2026-11-26  
**Question:** Does an easy-to-install, wizard-driven, MikroTik-equivalent hotspot package already exist for OpenWrt?  
**Short Answer:** **No production-ready, commercially viable solution exists. The market gap is real.**

---

## Solutions Investigated

### 1. wrt-hotspot ⭐ Closest Existing Solution

**Source:** [github.com/usamakkhan/wrt-hotspot](https://github.com/usamakkhan/wrt-hotspot)

| Property | Detail |
|----------|--------|
| Inspired by | MikroTik Hotspot (explicitly stated) |
| OpenWrt versions | 24.10 (opkg/.ipk) and 25.12 (apk/.apk) |
| Version | 0.10.2 |
| GitHub stars | 0 (newly public) |
| Commits | 43 |
| License | GPL-2.0-or-later (open source, free) |
| Status | Active development, NOT production-tested on physical routers |

**What it supports:**

| Feature | Supported? |
|---------|-----------|
| LuCI web interface | Yes — 11 pages under Services → Hotspot |
| Setup wizard | Yes — Quick Setup wizard |
| Local users | Yes |
| Vouchers | Yes |
| RADIUS (optional) | Yes — wrt-hotspot-radius module |
| Walled garden | Yes |
| IP bindings | Yes |
| Bandwidth limits | Yes — wrt-hotspot-shaper (HTB + fq_codel) |
| Session/idle timeout | Yes |
| HTTP-PAP / CHAP / HTTPS auth | Yes |
| MAC auth | Yes |
| Cookie / MAC-cookie auth | Yes |
| Trial access | Yes |
| Login page customization | Yes — upload custom HTML/CSS/images |
| MikroTik login page templates | Yes — MikroTik's own hotspot HTML works directly |
| IPv6 | Yes — dual-stack, MAC-based |
| Session accounting | Yes — bytes/packets/uptime |
| RADIUS CoA (Change of Authorization) | Yes |
| RouterOS API subset (tcp/8728) | Yes — compatible with MikroTik billing systems |

**Limitations:**
- 0 GitHub stars — essentially unknown, no community
- Physical router testing is explicitly not guaranteed
- No commercial version, no paid tier, no licensing model
- No business model — purely a free open source hobby project
- No support, no documentation beyond README
- Lite mode on small routers uses nftables policing (not HTB), with tradeoffs
- IPv6 privacy addresses require individual binding
- Transparent HTTP proxies bypass accounting

**Verdict:** Technically impressive, covers most features. BUT: brand new, untested, no community, no business model, no support. Not a viable commercial product.

---

### 2. CoovaChilli + luci-app-coovachilli

**Source:** [github.com/coova/coova-chilli](https://github.com/coova/coova-chilli) | [luci-app-coovachilli](https://github.com/Maizil41/luci-app-coova-chilli)

| Property | Detail |
|----------|--------|
| Type | Open source captive portal access controller |
| LuCI GUI | Yes — Network → Captive Portals |
| Setup wizard | No — manual configuration required |
| Local users | No built-in — requires external auth or RADIUS |
| RADIUS | Yes — built-in RADIUS client |
| Walled garden | Yes |
| Bandwidth | Yes |
| Maintenance status | Maintenance mode (barely active) |

**Verdict:** Technical but NOT easy. No wizard, no local user management without RADIUS server. Not suitable for non-technical users.

---

### 3. openNDS

**Source:** [opennds.readthedocs.io](https://opennds.readthedocs.io/en/stable/)

| Property | Detail |
|----------|--------|
| Type | Open source captive portal engine |
| LuCI GUI | No — config file only |
| Setup wizard | No |
| Local users | No — click-through or FAS (external) only |
| RADIUS | Only via FAS (custom external auth service) |
| Walled garden | Yes |
| Bandwidth | Yes (iptables) |
| Maintenance status | Actively maintained |

**Verdict:** Actively maintained but requires command-line configuration. Not suitable for non-technical users. No wizard, no local user management.

---

### 4. OpenWISP

**Source:** [openwisp.org](https://openwisp.org)

| Property | Detail |
|----------|--------|
| Type | Enterprise open-source Wi-Fi management platform |
| Runs on router | No — requires a separate server |
| LuCI GUI | No — separate server-side web UI |
| Local users | Yes |
| RADIUS | Yes — full FreeRADIUS integration |
| Walled garden | Via CoovaChilli on router |
| Bandwidth | Yes |
| Easy install | No — requires server + OpenWrt package + manual config |

**Verdict:** Enterprise solution, requires dedicated server infrastructure. Completely wrong fit for "install package on router and go."

---

### 5. HotspotSystem

**Source:** [hotspotsystem.com](https://www.hotspotsystem.com)

| Property | Detail |
|----------|--------|
| Type | Commercial cloud-based hotspot service |
| Runs on router | No — cloud-dependent |
| OpenWrt support | Yes (pre-built firmware for some devices) |
| Local users | Via their cloud dashboard |
| RADIUS | Yes — cloud RADIUS |
| Pricing | Subscription (cloud service) |
| Self-hosted | No |

**Verdict:** Cloud-dependent commercial service. Users depend on HotspotSystem's servers forever. Not self-contained.

---

### 6. RADIUSdesk

**Source:** [radiusdesk.com](https://radiusdesk.com)

| Property | Detail |
|----------|--------|
| Type | Open source RADIUS management platform |
| Runs on router | No — requires separate server (Linux + FreeRADIUS) |
| OpenWrt routers | Connect as clients to the server |
| Local users | Yes — via web dashboard on server |
| Walled garden | Via CoovaChilli on router |
| Easy install | No — complex server setup required |

**Verdict:** Server-side management tool. Routers are just clients. Not an on-router solution.

---

### 7. openwrt-hotspot (zol/openwrt-hotspot)

**Source:** [github.com/zol/openwrt-hotspot](https://github.com/zol/openwrt-hotspot)

| Property | Detail |
|----------|--------|
| Type | Commercial wifi hotspot (payment) app |
| Written in | Ruby |
| Last update | ~2006 (1 commit) |
| Status | Abandoned |
| Hardware | ASUS WL-500G Deluxe (ancient) |

**Verdict:** Dead project from 2006. Irrelevant.

---

## Competitive Gap Analysis

| Capability | wrt-hotspot | CoovaChilli | openNDS | Our Product |
|-----------|-------------|-------------|---------|-------------|
| Easy wizard install | Partial | No | No | **Yes** |
| Local user management via GUI | Yes | No | No | **Yes** |
| RADIUS via GUI | Yes (module) | Complex | No | **Yes** |
| Walled garden via GUI | Yes | Yes | Config file | **Yes** |
| Bandwidth management | Yes (module) | Yes | Yes | **Yes** |
| All MikroTik auth methods | Yes | Partial | No | **Yes** |
| Commercial/paid tier | No | No | No | **Yes** |
| Paid licensing model | No | No | No | **Yes** |
| Active community + support | No | Minimal | Yes | **Yes** |
| Production-tested | No | Partial | Yes | **Target** |
| All OpenWrt architectures | Yes | Yes | Yes | **Yes** |

---

## Conclusion

**#1** — There is NO polished, production-ready, easy-to-install MikroTik Hotspot equivalent for OpenWrt today.

**#2** — `wrt-hotspot` is the only project that comes close, but it has 0 stars, is barely public, untested on physical routers, and has no business model.

**#3** — Every other existing solution requires either: a separate server, complex manual configuration, or is cloud-dependent.

**#4** — The market gap is real and unoccupied. A well-packaged, wizard-driven, commercially supported product would have no direct competition today.

**#5** — `wrt-hotspot` is worth watching as open-source competition, but its GPL-2.0 license, zero community, and lack of commercial model means it poses no near-term business threat.
