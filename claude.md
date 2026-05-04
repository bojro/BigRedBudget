# Big Red Budget — claude.md

> iOS demo app. Local-only. No backend. Built to demonstrate product thinking, UX clarity, and decision-making utility — not to ship.

## Status

**All five build phases complete.** App runs end-to-end on iPhone 17 Pro simulator (iOS 17 deployment target, Xcode 26).

Run from project root:
```
xcodegen generate
xcodebuild -project BigRedBudget.xcodeproj -scheme BigRedBudget \
  -configuration Debug -destination 'platform=iOS Simulator,name=iPhone 17 Pro' build
xcrun simctl install booted ~/Library/Developer/Xcode/DerivedData/BigRedBudget-*/Build/Products/Debug-iphonesimulator/BigRedBudget.app
xcrun simctl launch booted com.bigredbudget.app
```

---

## 1. Product Overview

**Big Red Budget** turns a Cornell student's BRB (Big Red Bucks) balance into a real-time spending decision tool.

The Cornell dining portal already shows a number. That number is useless without context. Big Red Budget answers the only question that actually matters in the moment:

> **"Can I afford to spend right now without screwing myself later?"**

This is not a budgeting tracker. It is a **confidence instrument** — opened in line at Terrace, glanced at for three seconds, closed. The user walks away knowing whether to swipe.

---

## 2. Core User Problem

Students don't lack data. They lack **interpretation**.

A balance of $312.40 means nothing on its own. Is that ahead of pace? Behind? Enough for the next six weeks? The current portal forces students to do this math in their heads, which means they don't — they either overspend early and ration painfully, or underspend and waste a paid-for allowance.

The product collapses that mental math into a single, glanceable signal.

---

## 3. Key Features (MVP)

### F1. BRB Dashboard
The home screen. Compressed state-of-budget:
- Current balance
- Today's safe-to-spend number
- Pacing indicator: **Ahead / On Track / Behind**
- Recent activity (last 3 transactions, no more)

### F2. Predictive Spending Forecast
A forward projection from past behavior:
- Expected depletion date
- Suggested daily adjustment ("spend $3 less per day to make it to finals")
- Confidence-aware language — never falsely precise

### F3. Smart Alerts
Triggered by deviation, not schedule:
- Spending acceleration vs. recent baseline
- Daily allowance breach
- Positive reinforcement when back on track
- Hard cap: max one alert per day

### F4. Quick Decision Guidance *(Post-MVP, stub for demo)*
A single answer at the top of the screen: **"Safe today: $14"**

---

## 4. UX Principles

### 4.1 The 5-Second Rule
If the user can't get the answer they came for in five seconds, the screen is wrong. Every layout decision is judged against this.

### 4.2 Decision-First, Not Data-First
The biggest thing on the screen is the **decision** ("$14 safe today"), not the raw balance. Data exists to support the verdict, not replace it.

### 4.3 Cognitive Load Minimization
- One primary number per screen
- No charts on the home view
- No filters, toggles, or settings on the main path
- Color does the work that text would otherwise do

### 4.4 Behavioral Nudging
The app speaks like a friend who happens to be good at math:
- *"You're cruising — $14 today is totally fine."*
- *"Heads up — last 3 days were heavy. Maybe ease up tomorrow."*
- Never shame, never lecture, never use the word "budget."

---

## 5. User Flows

### 5.1 Onboarding (Instant Value)
1. Open app → splash (Cornell-red wordmark, ~600ms)
2. Single screen: "Connect your Cornell account" — one tap
3. Mock auth animation (~1s, polished)
4. **Land directly on dashboard with insight already visible**

No setup wizard. No preferences. No tour. The first thing the user sees is the answer.

### 5.2 Daily Check (Habit Loop)
1. Open app
2. Glance at "Safe today: $X" + pacing pill
3. Close

Target: < 5 seconds, eyes-only, no taps required.

### 5.3 Pre-Purchase Decision *(MOST IMPORTANT)*
The moment the entire app exists for. Standing in line at a dining hall:
1. Open app → dashboard loads with cached state instantly (no spinner)
2. Single number visible above the fold: **"Safe today: $14"**
3. Color-coded pacing pill confirms the verdict at a glance
4. User decides → puts phone away

If this flow takes more than one screen or one glance, it has failed.

### 5.4 Passive Alert Flow
1. System detects deviation (acceleration, breach, recovery)
2. Local notification fires — short, friendly, specific
   - *"3 days of heavy spend — want to peek?"*
3. Tap → opens directly to dashboard with the relevant card already expanded
4. No alert center, no history, no inbox

---

## 6. UI Design System

Inspired by Hinge: clean, modern, card-based, generous whitespace, large type for key numbers.

### 6.1 Color
| Role | Value | Usage |
|---|---|---|
| Background | `#F4EFE8` | App canvas — warm Hinge cream |
| Surface | `#FFFFFF` | Elevated rows, cards |
| Surface Muted | `#EDE7DC` | Secondary chips |
| Divider | `#E3DCCF` | Hairline separators |
| Ink Primary | `#141414` | Headings, key numbers |
| Ink Secondary | `#7A7165` | Supporting copy (warm gray) |
| **Cornell Red** | `#B31B1B` | Primary accent only |
| Pacing Green | `#2E7D5B` | "Ahead" / "On Track" |
| Pacing Amber | `#C77700` | "Watch it" |
| Pacing Red | `#B31B1B` | "Behind" — reuses Cornell red intentionally |

**Cornell Red Rules:**
- Used for: primary CTAs, the wordmark, the "Behind" pacing state, the live decision number when negative
- Never used for: borders, dividers, large fills, decorative gradients
- One red element per screen, max two

### 6.2 Typography
System font (SF Pro). Hierarchy:
- **Hero number** — 64pt, bold, tight tracking (the safe-to-spend figure)
- **Section title** — 22pt, semibold
- **Body** — 17pt, regular
- **Meta / labels** — 13pt, medium, uppercase tracking +0.5

### 6.3 Spacing
8pt base grid. Cards have 20pt internal padding, 16pt between cards. Generous top padding on the dashboard (~32pt above hero) — the number should feel like it's floating.

### 6.4 Cards
- Corner radius: 20pt
- Background: Surface (`#F7F7F5`)
- No borders, no drop shadows on light mode — separation is by color and spacing only
- Tap state: subtle scale to 0.98 + haptic light

### 6.5 Motion
Subtle by default, polished at moments that matter:
- **Hero number animation** on app open: counts up from 0 to today's safe figure (~500ms, ease-out). The signature moment.
- Pacing pill fades + slides in 80ms after the hero
- Pull-to-refresh: Cornell-red bear-paw or spinner with a tactile snap
- All transitions ≤ 300ms. Nothing bounces. Nothing wiggles.

---

## 7. Screen Breakdown

### 7.1 Main Dashboard (Home)
**What's shown (top to bottom):**
1. Greeting — *"Hey Emma 👋"* (small, 13pt)
2. **Hero: "Safe today: $14"** — biggest thing on the screen
3. Pacing pill — *"On track"* with green dot
4. Balance card — *"$312.40 left · 47 days to go"*
5. Forecast card — *"At this pace, you'll hit $0 around Dec 8"*
6. Recent activity — last 3 transactions, no more

**Visual hierarchy:** Safe-today number dominates. Everything else is supporting.

**< 5 second action:** User reads the number, glances at the pill color, closes.

### 7.2 Alert State
Triggered as a local push or in-app banner. Tapped state opens dashboard with one card promoted to the top:

**Promoted card example:**
> ⚠️ Spending picked up
> Last 3 days averaged $22 — your pace is $9.
> *"Want to ease back to $11/day?"*  → [Got it]

**Hierarchy:** Title, the diagnosis number, the suggestion. One CTA. No dismiss anxiety.

**< 5 second action:** Read the diagnosis, accept the nudge, close.

### 7.3 Decision Moment View *(Post-MVP stub)*
Reachable from a persistent FAB or from 3D-touching the app icon. Stripped to the bone:

- Full-screen white
- One number, centered: **"$14"**
- One label below: *"Safe to spend today"*
- One pacing pill
- Tap anywhere to dismiss

**Hierarchy:** The number is everything. There is nothing else.

**< 5 second action:** Open, read, decide, dismiss. Often eyes-only.

---

## 8. Data Model (Local Only)

```swift
struct SemesterPlan {
    let id: UUID
    let startDate: Date          // Fixed: 2026-01-21 (Spring '26 first day of class)
    let endDate: Date            // Fixed: 2026-05-12 (last day of finals)
    let totalBRB: Decimal        // Default mock: $525.00 (typical Bear Traditional)
}

struct Transaction {
    let id: UUID
    let date: Date
    let amount: Decimal          // Positive = spend
    let venue: String            // "Terrace", "Trillium", "Okenshields", etc.
}

struct DailyState {
    let date: Date
    let balance: Decimal
    let safeToSpend: Decimal
    let pacing: Pacing           // .ahead, .onTrack, .behind
    let projectedDepletion: Date
}

enum Pacing { case ahead, onTrack, behind }

struct Alert {
    let id: UUID
    let kind: Kind               // .acceleration, .dailyBreach, .reinforcement
    let firedAt: Date
    let copy: String
    enum Kind { case acceleration, dailyBreach, reinforcement }
}
```

All persisted via `UserDefaults` or a single JSON file in the app sandbox. No Core Data, no SQLite, no networking layer.

---

## 9. Logic / Calculations

Cornell context (researched, fixed for demo):
- **BRB = Big Red Bucks**, declining-balance dollars on the student ID, accepted at Cornell Dining locations, cafés, markets, and some vending.
- **Spring 2026 semester** runs ~Jan 21 – May 12 → **~112 active days**. BRBs expire May 25, 2026.
- The **Unlimited Plan** (required for first-years) and **House Meal Plan** (required for West Campus) both include **$400 BRB/semester**. Mock default uses **$400**.
- BRB usage at full dining halls (e.g. RPCC Marketplace, Okenshields) is **$14.95 per swipe**; cafés ~$3–8; convenience stores ~$3–11.

### 9.1 Daily Allowance (rolling)
```
daysRemaining = max(1, semesterEndDate - today)
dailyAllowance = currentBalance / daysRemaining
```
Recalculated every app open. This is the foundation — never a fixed number.

### 9.2 Safe-To-Spend Today
```
recentAvg = mean(spend over last 7 days)
safeToday = dailyAllowance + (dailyAllowance - recentAvg) * 0.5
safeToday = clamp(safeToday, 0, currentBalance)
```
Pulls toward the rolling allowance but rewards underspending. Floor at 0.

### 9.3 Pacing Status
```
expectedSpentByNow = totalBRB * (daysElapsed / totalDays)
actualSpent = totalBRB - currentBalance
delta = actualSpent - expectedSpentByNow

if delta < -0.10 * expectedSpentByNow → .ahead
if delta >  0.10 * expectedSpentByNow → .behind
else                                    → .onTrack
```
±10% band prevents flicker between states.

### 9.4 Forecast
```
projectedDailyBurn = mean(spend over last 14 days)
daysUntilZero = currentBalance / projectedDailyBurn
projectedDepletion = today + daysUntilZero
```
**Interpretability rule:** Round to the nearest week if confidence is low (< 7 days of data). Never show a precise date the model can't justify. Copy: *"around early December"* > *"December 8"* when uncertain.

---

## 10. Interaction Design

### On App Open
1. Cached `DailyState` renders instantly — no spinner, ever.
2. Hero number animates up from $0 in ~500ms.
3. In the background, mock "sync" recomputes from the local transaction store; if the number changes, it animates to the new value.

### Before a Purchase
The home screen *is* the pre-purchase view. No drill-down required. The Decision Moment view exists as an even faster path for power users.

### How Alerts Interrupt
- Maximum one local notification per day.
- Never between 10pm – 9am.
- Never two of the same kind in a row.
- Reinforcement alerts ("nice job, back on track") are rate-limited harder than warnings — once per week max.
- Tapping always lands on the dashboard with context, never a separate alerts screen.

---

## 11. Demo Constraints

- **No backend.** All "sync" is simulated with a 600ms delay and a canned response.
- **Mock data seed:** ~6 weeks of plausible transactions across realistic Cornell venues (Terrace, Trillium, Okenshields, Libe Café, Mac's, Bear Necessities). Pre-loaded on first launch.
- **Demo controls** (hidden, accessible via a 5-tap on the wordmark):
  - Reset to seed data
  - Jump to "behind pace" state
  - Jump to "ahead of pace" state
  - Trigger sample alert
- **Notifications:** local only, via `UNUserNotificationCenter`. Permission requested only when the first alert is about to fire, not at launch.
- **Auth:** mocked. A **local account picker** is the first screen — choose a persona to sign in as. No password, no real auth.
- **Light mode only** for v1.
- **Notifications:** out of scope for the demo. The Smart Alerts loop is implemented as **in-app banners only** — no `UNUserNotificationCenter`, no permission prompts during demo.
- **Haptics:** required throughout. Light impact on hero appear, selection feedback on persona pick, success haptic when accepting a nudge.

### Personas in the Demo
Two pre-seeded local accounts illustrate both failure modes from the PRD:

| Persona | Year | Profile | Demo state | Story it tells |
|---|---|---|---|---|
| **Emma** | First-year | Heavy, impulsive spender | **Behind pace** | The classic problem. App diagnoses overspend, suggests easing back. |
| **Daniel** | Upperclassman | Cautious, wants discipline | **Ahead of pace** | The inverse problem — under-using a paid allowance. App reassures him he has room. |

The greeting and seed transactions vary by persona. Same product, two pains, one UI.

### Signature Animation
The hero count-up on dashboard appear is the brand moment. Built in pure SwiftUI first; if it doesn't sing, upgrade to a Lottie composition.

### Semester Scrubber *(in scope)*
A debug-only slider on the dashboard lets a presenter scrub the "current date" across the semester. Pacing, forecast, and safe-today all recompute live. High demo wow-factor; ~half-day of work.

---

## 12. Future Extensions

Aligned strictly with PRD intent:
- **Decision Assistant graduation** — promote Quick Decision Guidance from stub to first-class once forecast trust is established.
- **Confidence visualization** — a subtle uncertainty band on the depletion date, surfaced only when user taps for detail.
- **End-of-semester retrospective** — one-screen summary that closes the prediction → outcome loop and earns trust for next semester.

Explicitly out of scope: category breakdowns, social features, gamification, exports, multi-account, web dashboard, dark mode.

---

## 13. Build Plan — From Zero to Finished Demo

A six-phase plan. Each phase ends in a runnable, demo-able state, so we never have a half-broken build. Earlier phases are load-bearing; later phases are polish that can be cut without breaking the story.

### Phase 0 — Foundation *(setup, no UI yet)*
**Goal:** Empty app launches on simulator with the design system and data layer ready to plug into.
- Create Xcode project: SwiftUI, iOS 17+, iPhone-only.
- Folder structure: `App/`, `Design/`, `Models/`, `Logic/`, `Mocks/`, `Features/Dashboard`, `Features/Alerts`, `Features/Decision`, `Features/Onboarding`.
- `Design/Tokens.swift` — colors, typography, spacing, radii from §6.
- `Design/Components.swift` — `Card`, `PacingPill`, `HeroNumber`, `MetaLabel`.
- `Models/` — the structs from §8.
- `Mocks/SeedData.swift` — ~6 weeks of plausible transactions across Cornell venues, weighted by realistic patterns (heavier weekends, lighter Sundays).
- App boots to a placeholder `ContentView` showing the wordmark.

**Demo-able:** Splash screen with Cornell-red wordmark, nothing else.

### Phase 1 — The Hero Moment *(the pre-purchase view)*
**Goal:** The single most important screen exists and feels right. If the demo had to ship today, this is what would carry it.
- `Logic/BudgetEngine.swift` — implement §9.1, §9.2, §9.3.
- `Features/Dashboard/DashboardView.swift` — greeting, hero number, pacing pill.
- Hero number count-up animation on appear (~500ms ease-out).
- Pacing pill fades + slides in 80ms after hero.
- Wired to seed data — numbers are real, not hardcoded.
- Light haptic on appear (subtle, single tap).

**Demo-able:** Open app → see "Safe today: $14" animate up → pacing pill confirms. The 5-second moment works end-to-end.

### Phase 2 — Supporting Cards & Forecast
**Goal:** Dashboard is complete. Forecast logic is in.
- Balance card — *"$312.40 left · 47 days to go"*.
- Forecast card — implements §9.4 with the interpretability rule (round to week when confidence is low).
- Recent activity card — last 3 transactions.
- Pull-to-refresh with simulated 600ms sync delay; if the new safe-today differs, the hero animates to the new value.

**Demo-able:** Full dashboard, scrollable, refreshable, all numbers derived from the engine.

### Phase 3 — Onboarding *(instant value)*
**Goal:** First-launch flow exists and lands on the populated dashboard.
- Splash (~600ms Cornell-red wordmark).
- "Connect your Cornell account" screen — single CTA.
- Mock auth animation (~1.2s) with polished spinner / progress feel.
- First-launch detection via `UserDefaults` flag.
- Subsequent launches skip onboarding.

**Demo-able:** Fresh install flow → arrives at dashboard with insight already visible.

### Phase 4 — Smart Alerts
**Goal:** The passive intervention loop works.
- `Logic/AlertEngine.swift` — detects acceleration, daily breach, recovery.
- Local notification scheduling via `UNUserNotificationCenter`.
- Permission requested only at first detection event, never at launch.
- Rate limits enforced: 1/day, none 10pm–9am, no kind-repeats, reinforcement ≤1/week.
- Alert tap → dashboard with the relevant card promoted to top + visually highlighted.
- In-app banner variant for when the app is already open.

**Demo-able:** Tap a demo control to fire a sample alert → notification appears → tap → land on dashboard with the diagnosis card up top.

### Phase 5 — Decision Moment View & Polish
**Goal:** The post-MVP "second screen" stub exists, and the whole app feels finished.
- `Features/Decision/DecisionView.swift` — full-screen white, one number, one label, one pill, tap-to-dismiss.
- Reachable via a small floating button on the dashboard.
- Hidden demo controls — 5-tap on the wordmark reveals: reset, jump to behind/ahead, fire sample alert.
- Pass over every screen for spacing, kerning, motion timing against §6.
- App icon with Cornell-red bear-paw or wordmark mark.
- Final QA: every flow from §5 walked end-to-end on a real device.

**Demo-able:** Shippable demo. Every story in the PRD has a screen that tells it.

---

### Definition of Done
The demo is finished when:
1. All four user flows in §5 can be walked without a glitch.
2. A first-time viewer understands "safe today" within 5 seconds of seeing the dashboard.
3. The hidden demo controls let a presenter jump to any state in <2 taps.
4. No spinners, no empty states, no placeholder copy anywhere on the main path.
5. The app feels closer to Hinge than to Mint.

### Out of Scope for the Demo Build
Real Cornell auth · real transactions · backend sync · widgets · Apple Watch · Live Activities · App Store submission · accessibility audit beyond Dynamic Type basics · localization · analytics SDK · dark mode.
