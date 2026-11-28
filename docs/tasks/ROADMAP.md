# Development Roadmap

**Date:** 2026-11-27  
**Status:** Ready for development — pending one decision (see below)

---

## Phases

| Phase | Deliverable | Key Tasks | Status |
|-------|------------|-----------|--------|
| Phase 1 | Core Hotspot Engine | openNDS integration, local user DB, basic splash page, session management, iptables rate limiting | Not started |
| Phase 2 | LuCI Web UI | Setup wizard, Users tab, Profiles tab, Dashboard | Not started |
| Phase 3 | RADIUS Module | CoovaChilli integration, RADIUS auth + accounting, interim updates | Not started |
| Phase 4 | Advanced Features | Walled garden UI, IP bindings, on-login/logout scripts, advertisement module | Not started |
| Phase 5 | Licensing System | License daemon, your API endpoint, free/paid tier enforcement | Not started |
| Phase 6 | Multi-arch Builds | OpenWrt SDK build pipeline for all architectures, .ipk + .apk output | Not started |
| Phase 7 | QA & Launch | Test on 5+ device models, install docs, publish | Not started |

---

## Confirmed Decisions ✅

- [x] **Product name:** HotLight
- [x] **Domain:** hotlight.io — register immediately
- [x] **OpenWrt minimum version:** v24.10 first → v25 → v23 backport
- [x] **Package format:** .ipk for v24.10, .apk for v25
- [x] **Business model:** Freemium — 5 clients free, license key for paid
- [x] **All 36 MikroTik features:** confirmed feasible on all architectures
- [x] **Tech stack:** openNDS + hs-daemon + LuCI + iptables/tc + dnsmasq

## Open Decisions (PM input needed)

- [ ] **Who codes it?** — only remaining hard blocker
- [ ] Pricing tiers confirmed? (suggested: Free / €19 Personal / €49 Business)
- [ ] License API hosted where? (needed for Phase 5 only)

## Critical Risk — Flagged

- ⚠️ **Install script is the highest-risk UX moment** — `wget ... | sh` must be tested on every target architecture before any public video. A failed install on 5% of devices = bad reviews that live forever on YouTube comments.
