# HotLight — Pricing Strategy & Plan

**Date:** 2026-11-27  
**Status:** Final recommendation — awaiting PM approval

---

## Competitor Pricing Benchmark

This is what buyers are CURRENTLY paying for hotspot solutions:

| Product | Type | Cost |
|---------|------|------|
| HotspotSystem Basic+ | Cloud subscription | $9.90/location/month = **$119/year** |
| HotspotSystem Social+ | Cloud subscription | $16.90/location/month = **$203/year** |
| Tanaza Hotspot | Cloud subscription | $9.50/AP/month = **$114/year per AP** |
| Beambox | Cloud subscription | $40–$80/month = **$480–$960/year** |
| Spotipo | Cloud subscription | $49–$79/month = **$590–$948/year** |
| MikroTik CHR P1 | One-time perpetual | **$45** (200 hotspot users) |
| MikroTik CHR P-Unlimited | One-time perpetual | **$250** (unlimited users) |
| MikroTik hardware (hAP ac) | Physical router | **$55–$150** hardware cost |

**Key insight:** The cheapest cloud competitor (HotspotSystem) costs $119/year. MikroTik's perpetual license starts at $45. The market is used to paying real money for hotspot capability.

---

## Why the Previous Suggested Pricing Was Wrong

The previous suggestion of €19/€49 was too low. Reasons:

1. **€19 signals low quality.** Users associate price with perceived value. A hotspot product at €19 feels like a weekend project, not a professional tool.
2. **€19 is less than 2 months of the cheapest cloud competitor.** Users will not feel they are getting exceptional value — they will feel they are getting a cheap product.
3. **MikroTik charges $45–$250 for a perpetual RouterOS license alone.** Our product delivers equivalent value.
4. **The OpenWrt audience is technical and professional** — IT managers, ISPs, hotel operators. They respect fair pricing.

---

## Recommended Pricing

### Model: One-time purchase per router (no subscription)

**Why one-time, not subscription:**
- The OpenWrt audience specifically chose OpenWrt to escape vendor lock-in and recurring costs — a subscription product contradicts that mindset
- One-time is the strongest differentiator vs every cloud competitor
- Marketing headline writes itself: *"One payment. No monthly fees. Forever."*
- MikroTik uses perpetual licensing — our audience understands this model

---

### Tier 1 — Free

**Price: $0 forever**

| Feature | Included |
|---------|---------|
| Concurrent clients | **5 max** |
| Local user database | ✅ |
| HTTP-PAP / CHAP / HTTPS auth | ✅ |
| MAC authentication | ✅ |
| Basic splash page (logo + colors only, no custom HTML) | ✅ |
| Bandwidth limits per user | ✅ |
| Walled garden (up to 5 rules) | ✅ |
| IP bindings | ✅ |
| Session log (last 100 entries, view only) | ✅ |
| RADIUS | ❌ |
| Custom HTML/CSS splash page | ❌ |
| Advertisement module | ❌ |
| on-login / on-logout scripts | ❌ |
| Session export (CSV) | ❌ |
| Trial access feature | ❌ |

**Purpose:** Testing, home use, proof of concept. Drives installs and YouTube demo traffic. Free users become paid users when they deploy commercially.

---

### Tier 2 — Standard

**Price: $39 one-time per router**

**Who buys this:** Café owner, small restaurant, coworking space, small office — anyone running a single hotspot location with up to ~100 clients.

| Feature | Included |
|---------|---------|
| Concurrent clients | **Unlimited** |
| Everything in Free | ✅ |
| Full splash page (custom HTML/CSS upload, up to 5MB) | ✅ |
| Cookie / MAC-cookie authentication | ✅ |
| Trial access feature | ✅ |
| Unlimited walled garden rules | ✅ |
| Full session log (unlimited history) | ✅ |
| Session export (CSV) | ✅ |
| RADIUS | ❌ |
| Advertisement module | ❌ |
| on-login / on-logout scripts | ❌ |

**Value comparison:** HotspotSystem charges $119/year for fewer features, cloud-dependent, with login limits. We charge $39 once, self-hosted, no limits, forever.

---

### Tier 3 — Professional

**Price: $89 one-time per router**

**Who buys this:** Hotel, school, hospital, campus, small ISP, enterprise — anyone needing RADIUS, automation, or monetization.

| Feature | Included |
|---------|---------|
| Concurrent clients | **Unlimited** |
| Everything in Standard | ✅ |
| RADIUS authentication | ✅ |
| RADIUS accounting + interim updates | ✅ |
| RADIUS CoA (Change of Authorization) | ✅ |
| RADIUS presets (daloRADIUS, Splynx, User Manager) | ✅ |
| Domain-based RADIUS routing | ✅ |
| Advertisement module (forced popups at intervals) | ✅ |
| on-login / on-logout scripts | ✅ |
| Advanced session export (JSON + CSV) | ✅ |
| Priority email support | ✅ |

**Value comparison:** MikroTik CHR P-Unlimited = $250 (RouterOS license only, no hardware). Spotipo = $590/year. We charge $89 once.

---

### Volume Packs — Targeting ISPs and IT Resellers

**Who buys this:** WISPs, IT freelancers deploying for multiple clients, hotel chains, campus networks.

| Pack | Price | Per router | Saving |
|------|-------|-----------|--------|
| 5× Standard | $149 | $30/router | Save $46 |
| 5× Professional | $349 | $70/router | Save $96 |
| 10× Professional | $599 | $60/router | Save $291 |
| 25× Professional | $999 | $40/router | Save $1,226 |

---

## Pricing Logic Summary

| | Free | Standard | Professional |
|--|------|----------|-------------|
| **Price** | $0 | $39 one-time | $89 one-time |
| **Client limit** | 5 | Unlimited | Unlimited |
| **Target buyer** | Home / testing | Café / small biz | Hotel / ISP / enterprise |
| **Key unlock** | — | Custom branding + unlimited clients | RADIUS + automation |
| **vs cheapest cloud** | — | 3× cheaper (forever) | 7× cheaper per year |
| **vs MikroTik CHR** | — | Cheaper than P1 ($45) | Cheaper than P-Unlimited ($250) |

---

## Why This Pricing Converts

**#1 — The free tier creates the install base.** Thousands of users try it free. YouTube tutorials show it free. Forum posts reference it free. This becomes the community and word-of-mouth engine.

**#2 — $39 is a no-brainer for a café.** A café owner paying $120/year for HotspotSystem sees $39-once and calculates: pays for itself in 4 months. They buy immediately.

**#3 — $89 is below the psychological resistance point for IT professionals.** Under $100 one-time is "cheap enough to expense without approval." An IT manager buying for a hotel doesn't need to justify $89 to their boss.

**#4 — "One-time" is the entire sales pitch against cloud competitors.** Every competitor charges monthly forever. This one headline drives conversions from anyone who Googles competitor pricing.

**#5 — Volume packs turn IT resellers into your sales team.** An IT freelancer who buys a 10-pack at $599 and bills their clients $89 each makes $291 profit while selling your product.

---

## License Enforcement — Technical Approach

**The client limit must NEVER exist in any config file.**

- Limit is encoded in a cryptographically signed token (HMAC-SHA256) generated by your server
- Token contains: `{ router_mac, max_clients, features[], expiry_timestamp }`
- Private key lives only on your server — never distributed
- Token stored at `/etc/hotlight/.license` (permissions: 600, root only)
- Daemon verifies HMAC on every enforcement decision
- Editing the token = invalid signature = daemon falls back to free tier
- Killing the daemon = captive portal stops entirely ("fail closed")
- Config file `/etc/config/hotlight` has NO client limit field — there is nothing to edit

---

## What to Add at a Future Date (not now)

- **Annual update plan:** $9/year Standard, $19/year Professional — optional, keeps software updated after year 1. Software works without it, just locked to installed version.
- **White-label license:** $299 setup + $99/year — for companies wanting to rebrand and resell under their own name.

---

## Sources

- [HotspotSystem pricing](https://www.hotspotsystem.com/pricing)
- [Tanaza pricing](https://www.tanaza.com/tanaza-pricing-plans/)
- MikroTik CHR licensing: $45 (P1), $250 (P-Unlimited)
- Beambox: $40–$80/month
- Spotipo: $49–$79/month
