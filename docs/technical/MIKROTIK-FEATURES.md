# MikroTik Hotspot — Full Feature Reference

**Date:** 2026-11-26  
**Sources:** [MikroTik official docs](https://help.mikrotik.com/docs/spaces/ROS/pages/56459266/HotSpot+-+Captive+portal) | [MikroTik manual](https://manual.mikrotik.com/docs/authentication-authorization-accounting/hotspot-captive-portal/)

---

## Authentication Methods (`login-by` property)

| Method | Description |
|--------|-------------|
| HTTP-CHAP | Username/password with MD5 hashing via JavaScript on login page |
| HTTP-PAP | Plain-text username/password over HTTP |
| HTTPS | Same as HTTP-PAP but login page served over HTTPS with SSL |
| Cookie | Auto re-login from browser cookie of previous session |
| MAC-Cookie | Device auto-auth by MAC address + separate cookie management |
| MAC | Direct auth when username matches device MAC address |
| Trial | Temporary access via login page link, no account needed (prefix T-) |

---

## User Management (`/ip/hotspot/user`)

- Username and password credentials
- Session counters (resettable)
- Per-user uptime and data traffic limits
- Profile assignment for shared settings
- MAC address lock (optional)

---

## User Profiles (`/ip/hotspot/user/profile`)

| Property | Description |
|----------|-------------|
| rate-limit | Upload/download caps: `rx-rate/tx-rate` with burst |
| session-timeout | Maximum session duration |
| idle-timeout | Logout after inactivity |
| keepalive-timeout | Detect dead sessions |
| shared-users | Max concurrent sessions per account |
| mac-cookie-timeout | Cookie validity period |
| address-list | Add authed user IPs to firewall address list |
| on-login | Script executed on authentication |
| on-logout | Script executed on disconnect |

---

## Session Management

| Timeout | Description |
|---------|-------------|
| idle-timeout | Inactivity period before disconnection |
| keepalive-timeout | Host reachability detection |
| session-timeout | Maximum allowed connection duration |
| login-timeout | Authorization window before removal |

---

## Walled Garden

- `/ip/hotspot/walled-garden` — HTTP/HTTPS bypass by domain (wildcard + regex)
- `/ip/hotspot/walled-garden/ip` — IP/protocol/port bypass for non-HTTP services
- Hit counter per rule for validation

---

## IP Bindings (`/ip/hotspot/ip-binding`)

| Type | Behavior |
|------|---------|
| Bypassed | Network access without login |
| Blocked | Complete access denial |
| Regular | Standard auth with optional static NAT |

---

## RADIUS Integration

- Server config: `service=hotspot`
- Enable: `use-radius=yes` in profile
- Local users take precedence over RADIUS
- Server reply attributes set session limits
- Accounting: `radius-accounting=yes`
- Interim updates supported
- Location ID and domain-based multi-server routing
- Sessions flagged with `R` marker in active list

---

## Accounting & Reporting

- Session uptime tracking
- Bytes in/out measurement
- Packet counting
- Per-user traffic totals with reset capability
- Dynamic firewall address list creation for user IPs

---

## Network Architecture

- IPv4-only (no IPv6 support)
- One server per interface (bridge for multi-port)
- Dynamic firewall chains: `hotspot`, `hs-unauth`, `hs-auth`, `hs-smtp`, `pre-hotspot`, `hs-input`, `pre-hs-input`
- DNS interception and HTTP redirect to captive portal
- Address pool translation for mixed network configurations
- Ports used: 64872–64875

---

## Advertisement & Trial Features

- Forced advertisement popups at configurable intervals
- Trial: auto-creates dynamic users (prefix T-)
- `trial-uptime-limit` — max trial session duration
- `trial-uptime-reset` — reset period for reuse
- `trial-user-profile` — profile assigned to trial users

---

## Login Page

- Custom HTML directory path
- Custom CSS/branding
- Status page at `https://hotspot.lan/status` for self-logout
- HTTPS with valid certificate
- DHCP-based captive portal advertisement per RFC 7710
