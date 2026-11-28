# User Story & Install Experience

**Date:** 2026-11-27  
**Purpose:** Define exactly how a user discovers, installs, and uses the product — the story you tell in YouTube videos

---

## The One-Sentence Pitch

"Install one package on your OpenWrt router, open your browser, follow the wizard — your MikroTik-style hotspot is live in under 5 minutes."

---

## User Personas

| Persona | Who they are | Why they buy |
|---------|-------------|-------------|
| Café / Restaurant owner | Has OpenWrt router, wants paid or login-based guest WiFi | Doesn't want to pay MikroTik hardware prices |
| Small ISP / WISP | Runs multiple access points on OpenWrt | Needs RADIUS, user management, accounting at scale |
| Hotel / Hostel IT | Managing guest WiFi, wants room-code login | Wants voucher system + splash page branding |
| IT Freelancer | Deploys hotspots for clients | Needs a reliable, easy-to-configure product |
| Home Lab / Enthusiast | Curious, wants MikroTik features on cheap hardware | Free tier is enough, may upgrade |

---

## Complete User Journey

### Step 1 — Discovery
- Watches your YouTube video: "MikroTik Hotspot on OpenWrt — Full Setup in 5 Minutes"
- Sees: familiar features, easy install, free for small use, paid for larger
- Visits your website, downloads or notes the install command

### Step 2 — Installation (the critical moment)

**Everything happens in TWO steps. That's it.**

**Step 1 — One SSH command (30 seconds):**
```bash
wget -O - https://packages.yoursite.com/setup.sh | sh
```
This script does automatically:
- Adds your package feed to the router's opkg sources
- Runs `opkg update`
- Installs `luci-app-hotspot` and all dependencies
- Prints: "Done. Open http://192.168.1.1 → Services → Hotspot"

> Alternative (manual, also acceptable):
> ```bash
> opkg update
> opkg install luci-app-hotspot
> ```

**Step 2 — Everything else is in the browser (web UI only):**
No more SSH ever. The user never touches the command line again.

### Step 3 — First-Run Wizard (in browser)

User opens LuCI → Services → Hotspot — wizard launches automatically on first access.

```
Wizard Page 1: Welcome
  "Welcome to OpenWrt Hotspot. Let's set up your hotspot in 4 steps."
  [ Enter license key ] or [ Continue with Free Tier (up to 5 clients) ]

Wizard Page 2: Network
  "Which interface should the hotspot manage?"
  [ Select: wlan0 / wlan1 / br-lan / other ]
  "IP address pool for clients:" [ 192.168.100.0/24 ]

Wizard Page 3: Login Page
  "Upload your logo:" [ Choose file ]
  "Background color:" [ Color picker ]
  "Welcome message:" [ Text field ]
  [ Preview splash page ]

Wizard Page 4: Default User Profile
  "Session timeout:" [ 8 hours ]
  "Idle timeout:" [ 30 minutes ]
  "Max download speed per user:" [ Unlimited / custom Mbps ]
  "Max upload speed per user:" [ Unlimited / custom Mbps ]

Wizard Page 5: Done
  "Your hotspot is ready."
  [ Go to Dashboard ]
```

### Step 4 — Day-to-Day Use (browser only)

| Task | Where in UI | Complexity |
|------|------------|-----------|
| Add a new user | Users tab → Add | 2 fields (username, password) |
| Check who's online | Dashboard → Active Sessions | Read-only view |
| Kick a user | Dashboard → Active Sessions → Disconnect | One click |
| Change splash page | Splash Page tab → Upload | Upload HTML/CSS zip |
| Configure RADIUS | RADIUS tab → Server address + secret | 3 fields |
| Set up walled garden | Walled Garden tab → Add domain | One field |
| Buy / enter license key | Settings tab → License | Paste key, click Save |

---

## What the YouTube Install Video Looks Like

**Video title:** "MikroTik Hotspot on OpenWrt — Install in 5 Minutes"

**Timeline:**
- 0:00 — intro: "I'm going to show you how to get MikroTik-style hotspot on any OpenWrt router"
- 0:30 — open SSH, run one install command
- 1:00 — open browser, show wizard
- 1:30 — select interface, upload logo, set limits
- 2:00 — wizard done, dashboard shown live
- 2:30 — connect a test device, show splash page on phone
- 3:00 — login on phone, show it appearing in active sessions
- 3:30 — add a user, show rate limiting working
- 4:00 — show RADIUS config tab (mention paid tier)
- 4:30 — pricing and download link
- 5:00 — end

---

## Free vs Paid — What the User Experiences

### Free tier (no key)
- Installs and works immediately
- When 5th client connects: works normally
- When 6th client tries to connect: splash page shows "Hotspot is full — contact the administrator"
- Dashboard shows: "Free tier: 5/5 clients. Upgrade to unlock unlimited →"

### Upgrading (buying a license)
1. User visits your website, buys a plan (€19 / €49 / €79)
2. Receives license key by email instantly (automated)
3. Goes to LuCI → Settings → License Key → pastes key → Save
4. Limit removed immediately — no reboot, no reinstall

---

## Notes for PM / Developer

- The install script (`setup.sh`) is the most important UX moment — it must succeed on first try on every architecture
- The wizard must have a "skip" on every step — advanced users don't want to be forced through it
- Error messages in the wizard must be in plain language, not technical codes
- The splash page preview in the wizard must work without an actual connected client
- License key activation must work offline (key is validated locally + cached, no dependency on internet for day-to-day operation)
