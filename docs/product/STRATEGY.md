# Product & Go-to-Market Strategy

**Date:** 2026-11-26  
**Author:** PM Analysis  
**Status:** Recommendation — awaiting PM approval

---

## #1 Build New vs Use wrt-hotspot

**Decision: Build new. Do NOT fork wrt-hotspot.**

**Why:**
- wrt-hotspot is licensed under **GPL-2.0** — if you fork it, your entire codebase must also be GPL-2.0
- GPL-2.0 means anyone can remove your 5-client limit and redistribute it freely — your business model is dead on arrival
- wrt-hotspot is untested on physical routers, 0 stars, no community — building on an unstable foundation
- Building new gives you full license control, clean architecture, and no technical debt

**What to do with wrt-hotspot:**
- Use it as research and inspiration only
- Do NOT copy any code from it
- It proves the concept is feasible — that's its value to you

---

## #2 Licensing — This Is Critical

**The core problem:** If you open-source the full package under GPL/MIT, anyone can fork it, remove the 5-client check, and redistribute for free. Your freemium model collapses.

**The solution: Proprietary license with source-available option**

| Approach | How it works | Recommendation |
|----------|-------------|----------------|
| **Fully proprietary** | Closed source, binary only | Simple but no community trust, harder distribution |
| **Source-available (BSL)** | Code is readable/forkable but commercial use restricted | Best balance — users trust you, competitors can't steal |
| **Dual license** | Core GPL open source, paid features in closed binary module | Complex, hard to maintain cleanly |
| **Proprietary + server validation** | License key checked against YOUR API server | **Recommended — this is what you want** |

**Recommended licensing model:**
- Core package: **proprietary license** (closed source or source-available)
- Free version: distributed freely, 5-client limit enforced by calling your license API
- Paid version: license key from your website, validated by your API, unlocks full features
- Even if users see the code — they cannot bypass the limit without a valid key from YOUR server
- Key tied to router MAC address — can't be shared between routers

---

## #3 OpenWrt Official Repository — Can You Get In?

**Short answer: Yes for the free tier. With conditions.**

**How OpenWrt package distribution works:**

| Channel | What it is | Requirements | Paid tier possible? |
|---------|-----------|--------------|-------------------|
| **Official OpenWrt repo** | Packages shipped with every OpenWrt build | Must be open source, no external deps | No |
| **Your own package feed** | Your own hosted opkg/apk repository | None — you control it | Yes |
| **Community announcement** | Post on OpenWrt forum | None | Yes |
| **GitHub releases** | Direct download from GitHub | None | Yes |

**Strategy:**
- Publish the **free tier** package to your own hosted feed (not the official repo — your license won't qualify)
- Users add your feed URL to their router with one command: `opkg feeds add https://packages.yoursite.com`
- Post the project on **OpenWrt Forum → Community Builds, Projects & Packages** — this is where the community discovers new tools
- Do NOT submit to the official repo (it requires open source)

---

## #4 Business Model

**Model: Freemium + License Key**

```
Free Tier (no key required)
  └── Up to 5 concurrent clients
  └── Basic splash page
  └── Local users + basic bandwidth limits
  └── Downloadable from your site for free

Paid Tier (license key from your website)
  └── Unlimited clients
  └── RADIUS integration
  └── Full HTML/CSS splash page editor
  └── Advertisement module
  └── on-login/logout scripts
  └── Session export
  └── Email support
```

**How the limit is enforced (technically, so it can't be bypassed):**
- License daemon on the router calls your API on first boot
- API validates key + router MAC address pair
- Response is cryptographically signed — cannot be faked locally
- Without a valid response: hard cap at 5 clients, features locked
- Offline grace: 30 days (router operators in remote areas)
- Even if someone reads your code: they can't forge the signed API response

**Pricing (suggested, PM to confirm):**
- Free: €0 forever, 5 clients
- Personal: €19–29 one-time, up to 50 clients (café, small office)
- Business: €49–79/year, unlimited + all features (ISP, hotel, campus)

**Revenue accelerators:**
- One license = one router (buy more routers, buy more licenses)
- Reseller program: ISPs buying in bulk (10+ licenses at discount)
- White-label option: brand the UI with their logo for a premium

---

## #5 Go-to-Market — How Users Find You

**Phase 1: Seed the community (before launch)**
1. Post on OpenWrt Forum → Community Builds, Projects & Packages with a detailed write-up
2. Post on Reddit: r/openwrt, r/homelab, r/selfhosted, r/networking
3. GitHub repo with clean README, screenshots, install instructions
4. Create a simple landing page: yourproduct.com with download + buy link

**Phase 2: Content marketing (ongoing)**
1. YouTube videos — highest ROI channel for this audience:
   - "MikroTik Hotspot on OpenWrt — Full Setup in 10 Minutes"
   - "Replace Your MikroTik with a €20 Router Running OpenWrt Hotspot"
   - "How to Set Up a Paid WiFi Hotspot for Your Café / Hotel"
   - "OpenWrt Hotspot vs MikroTik Hotspot — Full Comparison"
2. Write guides on your website targeting search terms:
   - "OpenWrt captive portal easy install"
   - "MikroTik hotspot alternative"
   - "OpenWrt hotspot for hotel / café / ISP"

**Phase 3: Community trust**
1. Answer questions in OpenWrt forum threads about captive portals — link your project where relevant (don't spam)
2. Respond to every GitHub issue within 24h — builds reputation
3. Document every device you test it on — people search for their specific router

**Who will buy it:**
- Small ISPs providing public WiFi (highest volume)
- Hotel / hostel owners setting up guest WiFi
- Café / restaurant owners
- Event organizers (temporary hotspots)
- IT freelancers deploying hotspots for clients

---

## #6 Can GitHub Make You Money Directly?

**No.** GitHub itself does not pay you. It is a distribution and visibility channel only.

**What GitHub does for you:**
- Credibility and trust (users can inspect the code)
- Discovery (GitHub search, trending)
- Issue tracking and community engagement
- Free hosting for your package releases

**Where the money actually comes from:**
- Your website selling license keys (Stripe, Paddle, or Gumroad — all handle digital license key sales)
- Use Gumroad or Lemon Squeezy for zero-setup license key sales with automatic delivery
- No need for a custom payment backend at launch

---

## #8 YouTube Channel Strategy (Added)

The user already has an English YouTube channel about OpenWrt with growing audience. This is a major asset.

**The content funnel:**

```
Phase A — Build audience NOW (while developing)
  ├── OpenWrt general videos → grow subscriber base
  ├── MikroTik Hotspot deep-dive videos → educate + build demand
  │     "MikroTik Hotspot — Every Feature Explained"
  │     "How MikroTik Hotspot Works (and why it costs so much)"
  └── This creates an audience that already WANTS the OpenWrt alternative

Phase B — Tease the product (3–4 weeks before launch)
  ├── "I'm building MikroTik Hotspot for OpenWrt" — behind the scenes video
  └── This generates pre-launch interest + email list signups

Phase C — Launch (product is ready)
  ├── Full installation guide video
  ├── Feature walkthrough video
  ├── Setup for specific use cases (café, hotel, ISP)
  └── Comparison: "OpenWrt Hotspot vs MikroTik Hotspot"
```

**Why this strategy is excellent:**
- You are building an audience that already has the pain point your product solves
- MikroTik users watching your videos are exactly your target customers
- YouTube drives organic SEO traffic forever — a video from 2 years ago still sends buyers
- This is a "warm audience" launch — far more effective than launching to cold traffic

**One key action:** Add an email list (Beehiiv or ConvertKit, free tier) to your YouTube channel description now. Collect subscribers before launch. This is your most valuable asset at launch.

---

## #7 Summary — What to Do in Order

| Priority | Action |
|----------|--------|
| 1 | Decide on product name |
| 2 | Register domain + set up landing page + email list (Beehiiv free) |
| 3 | Start YouTube content: OpenWrt general + MikroTik Hotspot education videos NOW |
| 4 | Build Phase 1 (core engine) under proprietary license |
| 5 | Set up license key API |
| 6 | Set up Gumroad/Lemon Squeezy for license key sales |
| 7 | Tease product on YouTube ("I'm building this") |
| 8 | Post on OpenWrt Forum + Reddit when v1.0 is ready |
| 9 | Full launch: YouTube installation + feature videos |
| 10 | Add your opkg/apk feed to OpenWrt community feeds list |
