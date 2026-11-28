# OpenWrt Hotspot — Project Documents

All project knowledge, decisions, and plans live here.

## Directory Structure

```
docs/
├── README.md                        ← this file, index of all docs
├── RULES.md                         ← conversation and collaboration rules
│
├── product/
│   ├── PRD.md                       ← full product requirements document
│   ├── STRATEGY.md                  ← build/distribution/licensing/go-to-market strategy
│   └── USER-STORY.md                ← install experience, user journey, YouTube video script
│
├── technical/
│   ├── ARCHITECTURE.md              ← system design, components, data flow
│   ├── FEASIBILITY.md               ← feature × architecture matrix, confirmed feasible
│   ├── MIKROTIK-FEATURES.md         ← complete MikroTik Hotspot feature reference
│   └── OPENWRT-CAPABILITIES.md      ← OpenWrt architecture, packages, limitations
│
├── research/
│   └── MARKET-RESEARCH.md           ← competitive analysis of all existing OpenWrt hotspot solutions
│
└── tasks/
    └── ROADMAP.md                   ← development phases and open decisions
```

## Quick Reference

| Question | Go to |
|----------|-------|
| What are we building? | [PRD.md](product/PRD.md) |
| Is it possible? | [PRD.md](product/PRD.md) — Executive Summary (YES) |
| Does a competitor already exist? | [MARKET-RESEARCH.md](research/MARKET-RESEARCH.md) — No viable one |
| Is every feature technically confirmed? | [FEASIBILITY.md](technical/FEASIBILITY.md) — Yes, all 36 features, all architectures |
| How does the user install and use it? | [USER-STORY.md](product/USER-STORY.md) — 1 SSH command, then browser-only |
| What does MikroTik Hotspot do? | [MIKROTIK-FEATURES.md](technical/MIKROTIK-FEATURES.md) |
| What can OpenWrt do? | [OPENWRT-CAPABILITIES.md](technical/OPENWRT-CAPABILITIES.md) |
| How do we build it? | [ARCHITECTURE.md](technical/ARCHITECTURE.md) |
| What phases? | [ROADMAP.md](tasks/ROADMAP.md) |
| Conversation rules? | [RULES.md](RULES.md) |
