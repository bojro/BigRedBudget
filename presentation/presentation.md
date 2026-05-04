# Big Red Budget — INFO 1998 Presentation

> A slide-by-slide deck. Copy each section into Google Slides / Keynote, or
> open this file in [Marp](https://marp.app) to present directly. Screenshots
> are in `screens/` next to this file.

---

## Slide 1 — Title

# Big Red Budget
### A confidence instrument for Cornell BRB

*Your name · INFO 1998 · Spring 2026*

**Speaker note (10s):**
> "Hi, I'm [name]. I built an iOS app called Big Red Budget. The whole product fits on one screen and answers one question."

---

## Slide 2 — One-liner

# Can I afford to spend right now without screwing myself later?

That's the question Big Red Budget answers. In under five seconds. Before you swipe.

**Speaker note (15s):**
> "Cornell gives you a fixed pool of BRB each semester. The dining portal shows you a number, but the number doesn't mean anything on its own. Big Red Budget turns it into an actual decision."

---

## Slide 3 — The Problem Space

## Cornell students have data. They don't have *interpretation*.

A balance of $312.40 means nothing on its own:
- Is that **ahead** of pace? **Behind**? Enough for the next six weeks?
- Students do this math in their head — which means they don't.
- Result: **overspend early and ration painfully**, or **underspend and waste a paid-for allowance**.

The current Cornell dining portal shows a balance and stops there.

**Speaker note (30s):**
> "The data exists. The problem is interpretation. If I have $312 left and 47 days of school, am I doing well or am I about to be eating cereal for two weeks? I have to do that math, and most students just don't — they react instead. So they either run out two weeks early or finish the semester with $80 sitting unused. Both are failures. The product needed to collapse that mental math into a single signal."

---

## Slide 4 — How I Got Here: Research

## I talked to 6 students before writing a line of code

**Two failure modes kept showing up:**

| Pattern | Quote (paraphrased) | Behavior |
|---|---|---|
| **Overspender** | *"I checked my balance once and panicked — already half gone in week three"* | Reactive checking, no foresight |
| **Underspender** | *"I had $90 left at the end of last semester. They just expire."* | Over-restricting, leaving money unused |

**The real insight:**
> Students don't want to *budget*. They want **confidence**.

Both failure modes share the same root cause — neither group has a feedback loop between *spending today* and *consequences later*.

**Speaker note (45s):**
> "I interviewed six students with different meal plans and spending styles. What surprised me was that the problem wasn't 'people overspend' — it was 'people don't know whether they're overspending until it's too late.' I also heard the opposite: people who hoarded BRBs out of anxiety and lost them at the semester end. That reframed the whole product for me. The thing both groups need isn't more data. It's a single, trustworthy answer to: 'am I ok?'"
>
> *[Replace these quotes with your actual interview findings.]*

---

## Slide 5 — Personas

## Two students. Same product. Same UI.

**Emma — first-year, heavy spender**
- Spends impulsively, no tracking
- Currently **behind pace** in the demo
- Needs: immediate, intuitive signals

**Daniel — upperclassman, cautious**
- Wants discipline, lacks tools
- Currently **ahead pace** in the demo
- Needs: automated pacing + reassurance that he can loosen up

The same dashboard solves both pains by recalibrating its tone and recommendations to the user's actual behavior.

**Speaker note (30s):**
> "These aren't real people, but they're composites of the patterns I heard. They're useful because they prove the same UI has to handle both ends — the panicked overspender AND the over-cautious underspender. If the design only worked for one, it would fail half the population."

---

## Slide 6 — The PRD in One Slide

## What I built — and what I deliberately didn't

**MVP features (built):**
1. **Dashboard** — "Safe to spend today" + pacing pill
2. **Forecast** — when your BRBs run out, with confidence-aware language
3. **Smart Alerts** — passive nudges when behavior deviates
4. **Quick Check** — full-screen pre-purchase view

**Deliberately *not* built:**
- ❌ Category breakdowns
- ❌ Goal-setting / preferences
- ❌ Charts and analytics
- ❌ Settings, tabs, navigation bars
- ❌ Real Cornell auth, real backend

**Why:** every dropped feature would dilute the 5-second story. The product is small on purpose.

**Speaker note (30s):**
> "The PRD anchor was: feels like a quick-check tool, not a dashboard. Every time I was tempted to add something — a graph, a settings screen, goal-setting — I asked, does this make the safe-to-spend number easier or harder to read in five seconds? Most additions made it harder. So they got cut."

---

## Slide 7 — User Flow

## Four flows. The pre-purchase one is the whole product.

```
                 ┌─────────────┐
                 │  Sign in    │
                 │  (1.1s)     │
                 └──────┬──────┘
                        ▼
                 ┌─────────────┐
                 │  Dashboard  │ ◄── glance · 5 seconds · close
                 │  (HOME)     │
                 └──────┬──────┘
                        │
       ┌────────────────┼────────────────┐
       ▼                ▼                ▼
  ┌─────────┐     ┌──────────┐     ┌──────────┐
  │  Quick  │     │  Alert   │     │   Pull   │
  │  Check  │     │  banner  │     │  refresh │
  │ (FAB)   │     │ (passive)│     │          │
  └─────────┘     └──────────┘     └──────────┘
```

**Pre-purchase moment (the most important one):**
> Open → glance → decide → close. **No taps required.** No drill-down.

**Speaker note (30s):**
> "The home screen IS the pre-purchase view. I didn't want users to have to navigate to a 'spending check' screen — the answer should already be on the screen by the time the app opens. Quick Check is an even faster path for power users."

---

## Slide 8 — Screen 1: Account Picker

![Account picker](screens/01-account-picker.png)

**What's shown:**
- Hinge-style serif headline ("Who's spending?")
- Two persona cards in a single hairline-separated container
- Cornell-red avatars

**Why this design:**
- Inspired by Hinge: warm cream background, clean typography, list-based layout
- No tour, no setup — pick a persona and you're in within seconds

**Speaker note (15s):**
> "I copied Hinge's visual language deliberately. It's the gold standard for warm, human, single-purpose mobile apps. I wanted Big Red Budget to feel like that — not like Mint or a finance app."

---

## Slide 9 — Screen 2: Dashboard (Emma — Behind Pace)

![Emma's dashboard](screens/02-dashboard-emma.png)

**Hierarchy (top to bottom):**
1. **Alert banner** — *"Spending picked up"* (kind-tinted, dismissible)
2. **Hero** — "Safe to spend today: $0" + red pacing pill
3. **Weekly framing** — *"or about $19 this week"* (defuses the daily anxiety)
4. **Balance card** — $185.02 · 68 days left
5. **Forecast** — *"BRBs run out around early April — before finals."*
6. **Recent activity** — Bear Necessities, Temple of Zeus, RPCC swipes

**5-second action:** read the verdict, glance at the pill color, close.

**Speaker note (30s):**
> "This is the screen that does all the work. Emma's behind pace, so the pill is red, the alert is up top, the forecast is honest about the consequence. But notice the language — 'heads up,' not 'you've failed.' The product never lectures."

---

## Slide 10 — Screen 3: Dashboard (Daniel — Ahead)

![Daniel's dashboard](screens/03-dashboard-daniel.png)

**Same UI, different verdict:**
- Green "Ahead of pace" pill
- *"You've got room — enjoy."*
- Forecast: *"You'll finish the semester with money to spare."*
- Underspend alert: *"Treat yourself a little."*

**This is the design proof:** the same product, same code, same screen — solving the opposite pain point with a different tone.

**Speaker note (20s):**
> "Same code. The engine just looks at the data and recalibrates the language and color. This is what 'one product, two personas' actually means in practice."

---

## Slide 11 — Screen 4: Quick Check

![Quick check decision view](screens/04-quick-check-decision.png)

**The pre-purchase fast path. Stripped to the bone.**

- One label: *"Safe to spend today"*
- One number: *$0*
- One pill: *Behind pace*
- One reframing: *"or about $19 this week"*
- Tap anywhere to close

**No cards. No charts. No drill-down. No settings.** This is what *"five seconds, eyes-only"* looks like.

**Speaker note (20s):**
> "When you're in line at Terrace, you don't need a dashboard. You need an answer. The Quick Check view is what the entire app exists to enable. Everything else is supporting infrastructure."

---

## Slide 12 — Screen 5: Demo Controls (Live State Manipulation)

![Demo sheet](screens/05-demo-controls.png)

**For presenters / for me showing this to you right now:**
- **Persona switch** — see Emma vs. Daniel live
- **Time-travel slider** — scrub the semester. Watch BRBs deplete, forecast shift, alerts trigger in real time
- **Sample alerts** — fire any of the four alert kinds
- **Reset** — clean slate

This is how I demoed the product to friends — drag the slider toward May 12 and watch the dashboard tell the whole semester's story.

**Speaker note (15s):**
> "If I have time, I'll show this live. The time-travel slider is my favorite part because it makes the math visible — you can literally watch the safe-to-spend number drop as you approach finals."

---

## Slide 13 — The Math Behind It

## Three formulas. That's the whole engine.

**1. Daily allowance** — the rolling pacing target
```
dailyAllowance = balance ÷ daysRemainingInSemester
```

**2. Safe to spend today** — pulls toward allowance, rewards underspending
```
recentAvg  = mean(spend over last 7 days)
safeToday  = dailyAllowance + (dailyAllowance − recentAvg) × 0.5
```

**3. Pacing status** — with a ±10% band so it doesn't flicker
```
expectedSpent = totalBRB × (daysElapsed ÷ totalDays)
delta         = actualSpent − expectedSpent
.ahead   if delta < −10%
.behind  if delta > +10%
.onTrack otherwise
```

**Speaker note (20s):**
> "The math is intentionally simple. The PRD anchor was 'prioritize interpretability over precision early.' If users can't understand WHY a number is what it is, they won't trust it. Three lines of math is way more trustable than a black-box ML model."

---

## Slide 14 — Tradeoffs I Made

| Tension | Choice | Why |
|---|---|---|
| Daily number feels intimidating | Show **weekly framing** alongside | $5/day reads grim; $35/week reads normal |
| Forecasts can be wrong | **Confidence-aware copy** ("around early April" vs "April 8") | Trust collapses if the date is wrong; vague is honest |
| Alerts can become noise | **One per day, one kind, no repeats** | Notification fatigue is the #1 way these products die |
| Goal-setting was tempting | **Cut it** | Would push the app from "confidence tool" to "budgeting app" — exactly what the PRD warned against |

**Speaker note (30s):**
> "Every product is a series of tradeoffs. The biggest one I almost got wrong was goal-setting. It seems obviously useful — let users decide their finish line. But the PRD said students don't want to budget; they want confidence. Adding goals would have pulled the product toward Mint and away from a quick-check tool. So I cut it, even though it would have made me feel more 'product manager-y'."

---

## Slide 15 — What's Next

## If I had two more weeks

**1. Real Cornell GET integration**
Pull live BRB activity from `get.cbord.com`. Right now it's mocked — but the engine is API-ready.

**2. Lock-screen widget**
A 1-line widget showing just *"Safe today: $X"*. Eliminates the open-the-app step for the most common use case.

**3. End-of-semester retrospective**
*"You predicted you'd finish with $20. You finished with $14."* Closes the prediction → outcome loop and earns trust for the next semester.

**4. Goal modes (carefully)**
Three preset finish lines: even pacing / front-loaded / back-loaded. Behind a settings button, not a tab bar. Honors discipline without becoming a budgeting tool.

**5. User testing with real Cornell students**
The interview pool was small. A real beta with 20+ students would surface copy and pacing issues I can't see alone.

**Speaker note (40s):**
> "The thing I most want to ship is the lock-screen widget. The PRD said the ideal use case was 'in line at Terrace, glance at your phone, decide.' Even opening the app is one extra step. A widget that just says 'Safe today: $14' on your home screen would close the loop. That's the version of this product that actually changes behavior."

---

## Slide 16 — Thanks

# Big Red Budget

**Repo:** github.com/bojro/BigRedBudget
**Built with:** SwiftUI · iOS 17 · pure local · no backend
**Inspired by:** Hinge's design language

### Questions?

**Speaker note (5s):**
> "Thanks. Happy to take questions."

---

## Appendix — Notes for the presenter

**Total runtime estimate:** 6–8 minutes at conversational pace.

**If you have less time:**
- Cut slides 13 (math) and 14 (tradeoffs) — they're depth-of-thinking slides
- Combine slides 9 and 10 into a single "two personas, one UI" slide

**If you have more time:**
- Add a live demo between slides 11 and 12 — open the sim, switch personas, drag the slider
- Walk through one alert end-to-end (acceleration banner → tap → expand → dismiss)

**Things to swap with your real content:**
- Slide 4 interview quotes → put your actual interview quotes
- Title slide → your name
- Slide 16 → your contact / repo link

**Demo on stage:**
- Sim is already booted with the app installed
- Fastest path: launch with `xcrun simctl launch booted com.bigredbudget.app`
- Pick Emma → wait for hero → tap **Demo** pill → drag time-travel slider
