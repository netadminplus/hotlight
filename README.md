# HotLight

**MikroTik Hotspot features for any OpenWrt router.**

One package. Browser-based setup. All architectures.

---

## Install

```sh
wget -O - https://packages.hotlight.io/setup.sh | sh
```

Or manually:

```sh
opkg update
opkg install hotlight-core luci-app-hotlight
```

Then open: **LuCI → Services → HotLight**

---

## Features

- Captive portal with custom splash page
- Local user management (username + password)
- Per-user bandwidth limits (upload + download)
- Session, idle, and keepalive timeouts
- Walled garden (bypass login for specific domains/IPs)
- IP bindings (bypass, block, static NAT by MAC)
- RADIUS integration (Pro tier)
- Advertisement module (Pro tier)
- All MikroTik Hotspot authentication methods

## Pricing

| Tier | Price | Clients |
|------|-------|---------|
| Free | $0 | 5 max |
| Standard | $39 one-time | Unlimited |
| Professional | $89 one-time | Unlimited + RADIUS |

Purchase at [hotlight.io](https://hotlight.io)

## Supported Architectures

| Architecture | Example devices |
|-------------|----------------|
| x86_64 | PC-based routers, VMs |
| mips_24kc | TP-Link Archer C7, WR1043ND (Atheros) |
| mipsel_24kc | Xiaomi routers, MT7621/MT7628 devices |
| aarch64 | Raspberry Pi 4, MediaTek Filogic |
| arm_cortex-a7 | GL.iNet, Linksys EA series |

## Supported OpenWrt Versions

- OpenWrt 24.10 (.ipk packages)
- OpenWrt 25.x (.apk packages — coming soon)

## Development Status

| Chunk | Status |
|-------|--------|
| C1 — Foundation + Captive Portal | 🟡 In Progress |
| C2 — Full Auth + User Management | ⚪ Planned |
| C3 — Network Control | ⚪ Planned |
| C4 — LuCI Core Interface | ⚪ Planned |
| C5 — LuCI Complete | ⚪ Planned |
| C6 — RADIUS Module | ⚪ Planned |
| C7 — Licensing System | ⚪ Planned |
| C8 — Advertisements | ⚪ Planned |
| C9 — Multi-arch Builds | ⚪ Planned |
| C10 — QA + Launch | ⚪ Planned |

---

© HotLight — hotlight.io
