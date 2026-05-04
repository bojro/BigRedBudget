---
marp: true
theme: default
paginate: true
size: 16:9
backgroundColor: "#F4EFE8"
color: "#141414"
style: |
  section {
    font-family: -apple-system, "SF Pro Text", "Helvetica Neue", Helvetica, Arial, sans-serif;
    padding: 60px 80px;
  }
  h1, h2 {
    color: #141414;
    font-family: "New York", "Times New Roman", Georgia, serif;
    letter-spacing: -0.5px;
  }
  h1 { font-size: 56px; line-height: 1.1; }
  h2 { font-size: 40px; line-height: 1.15; }
  h3 { color: #7A7165; font-weight: 500; }
  strong { color: #B31B1B; }
  blockquote {
    border-left: 3px solid #B31B1B;
    color: #141414;
    font-style: normal;
    padding-left: 18px;
    margin-left: 0;
  }
  code {
    background: #EDE7DC;
    color: #141414;
    padding: 2px 6px;
    border-radius: 4px;
  }
  pre {
    background: #FFFFFF;
    border: 1px solid #E3DCCF;
    border-radius: 12px;
    padding: 16px 20px;
  }
  table {
    border-collapse: collapse;
    margin-top: 16px;
  }
  th, td {
    padding: 10px 16px;
    border-bottom: 1px solid #E3DCCF;
    text-align: left;
  }
  th { color: #7A7165; font-weight: 600; font-size: 18px; text-transform: uppercase; letter-spacing: 0.5px; }
  ul, ol { line-height: 1.55; }
  img { border-radius: 12px; }
  section.title {
    text-align: left;
    justify-content: center;
  }
  section.title h1 { font-size: 88px; }
  section.title h3 { color: #7A7165; font-weight: 500; font-size: 28px; }
  section.lead {
    text-align: center;
    justify-content: center;
  }
  section.lead h1 { font-size: 60px; max-width: 90%; margin: 0 auto; }
  section.lead p { font-size: 22px; color: #7A7165; max-width: 80%; margin: 24px auto 0; }
  .row {
    display: flex;
    align-items: center;
    gap: 56px;
    height: 100%;
  }
  .row img {
    width: 280px;
    height: auto;
    flex-shrink: 0;
  }
  .row .text {
    flex: 1;
  }
  .row h3 {
    font-family: "New York", "Times New Roman", Georgia, serif;
    color: #141414;
    font-size: 36px;
    margin-bottom: 16px;
    font-weight: 600;
  }
  .row ol, .row ul, .row p {
    font-size: 20px;
  }
  section::after {
    color: #A89F92;
    font-weight: 500;
  }
---

<!-- _class: title -->

# Big Red Budget

### A confidence instrument for Cornell BRB

###### *Your name · INFO 1998 · Spring 2026*

<!--
Speaker note: "Hi, I'm [name]. I built an iOS app called Big Red Budget.
The whole product fits on one screen and answers one question."
-->

---

<!-- _class: lead -->

# Can I afford to spend right now without screwing myself later?

That's the question. Big Red Budget answers it in under five seconds.

<!--
15s. Cornell gives you a fixed pool of BRB each semester. The dining
portal shows a number, but the number doesn't mean anything on its own.
Big Red Budget turns it into an actual decision.
-->

---

## The problem isn't data. It's interpretation.

A balance of *$312.40* means nothing on its own:

- Is that **ahead** of pace? **Behind**? Enough for the next six weeks?
- Students do this math in their head — which means they don't.
- Result: **overspend early and ration painfully**, or **underspend and waste a paid-for allowance**.

The Cornell dining portal shows a number and stops there.

<!--
30s. The data exists. The problem is interpretation. If I have $312
left and 47 days of school, am I doing well or about to be eating cereal
for two weeks? Most students just don't do the math — they react. They
either run out two weeks early or finish with $80 sitting unused. Both
are failures. The product needed to collapse that math into one signal.
-->

---

## I talked to 6 students before writing a line of code.

Two failure modes kept showing up:

| Pattern | What I heard (paraphrased) | Behavior |
|---|---|---|
| **Overspender** | *"I checked once and panicked — half gone in week three."* | Reactive, no foresight |
| **Underspender** | *"I had $90 left at semester end. They just expire."* | Anxious hoarding, money wasted |

> **The real insight:** students don't want to *budget*. They want **confidence**.

Both failure modes share the same root cause: **no feedback loop** between spending today and consequences later.

<!--
45s. Six students with different meal plans. The surprise: the problem
wasn't "people overspend" — it was "people don't know they're
overspending until it's too late." I also heard the opposite: people
who hoarded BRBs out of anxiety and lost them at semester end. That
reframed the whole product. Both groups need a single trustworthy
answer to "am I ok?"

[REPLACE THESE QUOTES WITH YOUR ACTUAL INTERVIEW FINDINGS]
-->

---

## Two students. Same product. Same UI.

**Emma — first-year, heavy spender**
Spends impulsively. Currently *behind pace.*
**Need:** immediate, intuitive signals.

**Daniel — upperclassman, cautious**
Wants discipline. Currently *ahead of pace.*
**Need:** automated pacing + reassurance he can loosen up.

The same dashboard recalibrates its tone, color, and recommendations to whoever's looking at it.

<!--
30s. These are composites of the patterns I heard. They prove the same
UI has to handle both ends — panicked overspender AND over-cautious
underspender. If the design only worked for one, it would fail half
the population.
-->

---

## What I built — and what I deliberately didn't.

**MVP features (built):**
1. **Dashboard** — "Safe to spend today" + pacing pill
2. **Forecast** — when your BRBs run out, with confidence-aware language
3. **Smart Alerts** — passive nudges when behavior deviates
4. **Quick Check** — full-screen pre-purchase view

**Deliberately *not* built:** category breakdowns · charts · settings · tabs · navigation bars · goal-setting · real auth

> **Why:** every dropped feature would dilute the 5-second story. The product is small *on purpose*.

<!--
30s. The PRD anchor: feels like a quick-check tool, not a dashboard.
Every time I was tempted to add something — a graph, a settings screen,
goal-setting — I asked: does this make safe-to-spend easier or harder
to read in five seconds? Most additions made it harder. So they got cut.
-->

---

## The flow

```
                  Sign in (1.1s)
                        │
                        ▼
                  ╔═════════════╗
                  ║  DASHBOARD  ║ ◄── glance · 5s · close
                  ╚══════╤══════╝
                         │
        ┌────────────────┼────────────────┐
        ▼                ▼                ▼
   Quick Check      Alert banner      Pull refresh
     (FAB)           (passive)
```

> **Pre-purchase:** Open → glance → decide → close. **No taps required.**

The home screen *is* the pre-purchase view. No drill-down, no separate "spending check" page.

<!--
30s. The home screen IS the pre-purchase view. The answer should
already be on screen the moment the app opens. Quick Check is an
even faster path for power users.
-->

---

<div class="row">
<img src="screens/01-account-picker.png" alt="Account picker"/>
<div class="text">

### Screen 1 — Account Picker

Hinge-style serif headline. Two persona cards in a hairline-separated container.

**No tour. No setup.** Pick a persona → you're in within seconds.

</div>
</div>

<!--
15s. I copied Hinge's visual language deliberately. It's the gold
standard for warm, human, single-purpose mobile apps.
-->

---

<div class="row">
<img src="screens/02-dashboard-emma.png" alt="Emma dashboard"/>
<div class="text">

### Dashboard — Emma · Behind

- **Alert banner** *— "Spending picked up"*
- **Hero** — Safe today + red pill
- **Weekly framing** *— "or about $19 this week"*
- **Balance** — $185.02 · 68 days left
- **Forecast** — *"before finals."*
- **Recent activity**

*"Heads up,"* not *"you've failed."*

</div>
</div>

<!--
30s. This screen does all the work. Emma's behind pace, so the pill is
red, alert is up top, forecast is honest about consequences.
-->

---

<div class="row">
<img src="screens/03-dashboard-daniel.png" alt="Daniel dashboard"/>
<div class="text">

### Dashboard — Daniel · Ahead

Same UI. Different verdict:

- Green **"Ahead of pace"** pill
- *"You've got room — enjoy."*
- *"You'll finish with money to spare."*
- *"Treat yourself a little."*

**Same product. Same code.** Solving the opposite pain.

</div>
</div>

<!--
20s. The engine looks at the data and recalibrates language and color.
One product, two personas.
-->

---

<div class="row">
<img src="screens/04-quick-check-decision.png" alt="Quick check"/>
<div class="text">

### Quick Check — the fast path

**Stripped to the bone.**

- One label
- One number
- One pill
- One reframing
- Tap anywhere to close

**No drill-down. No settings.** Five seconds, eyes-only.

</div>
</div>

<!--
20s. In line at Terrace, you don't need a dashboard — you need an
answer. Quick Check is what the app exists to enable.
-->

---

<div class="row">
<img src="screens/05-demo-controls.png" alt="Demo controls"/>
<div class="text">

### Demo Controls — presenter cockpit

- **Persona switch** — Emma vs. Daniel live
- **Time-travel slider** — scrub the semester
- **Sample alerts** — fire any of four kinds
- **Reset**

Drag the slider toward May 12 — watch the safe-to-spend number drop in real time.

</div>
</div>

<!--
15s. If I have time, I'll show this live. The time-travel slider is
my favorite part — it makes the math visible.
-->

---

## The math is intentionally simple.

**1. Daily allowance** — the rolling target
```
dailyAllowance = balance ÷ daysRemaining
```

**2. Safe to spend today** — pulls toward allowance, rewards underspending
```
safeToday = dailyAllowance + (dailyAllowance − recentAvg) × 0.5
```

**3. Pacing** — with a ±10% band so it doesn't flicker
```
delta = actualSpent − expectedSpentByNow
.ahead   if delta < −10%
.behind  if delta > +10%
.onTrack otherwise
```

> If users can't understand *why* a number is what it is, they won't trust it.

<!--
20s. PRD anchor: prioritize interpretability over precision early.
Three lines of math is way more trustable than a black-box ML model.
-->

---

## The tradeoffs I made.

| Tension | Choice | Why |
|---|---|---|
| Daily number feels intimidating | **Add weekly framing** | $5/day reads grim; $35/week reads normal |
| Forecasts can be wrong | **Confidence-aware copy** | Trust collapses if the date is wrong |
| Alerts can become noise | **One/day, one kind, no repeats** | Notification fatigue kills these products |
| Goal-setting was tempting | **Cut it** | Pulls the product toward Mint, away from confidence |

<!--
30s. The biggest one I almost got wrong was goal-setting. Seems
obviously useful. But the PRD said students don't want to budget;
they want confidence. Adding goals would have pulled the product
toward Mint. So I cut it, even though it would have felt more
"product manager-y" to keep.
-->

---

## If I had two more weeks.

1. **Real Cornell GET integration** — pull live BRB activity. Engine is API-ready.
2. **Lock-screen widget** — *"Safe today: $X"*. Eliminates even opening the app.
3. **End-of-semester retrospective** — *"You predicted $20. You finished with $14."* Closes the prediction → outcome loop.
4. **Goal modes** (carefully) — three preset finish lines, behind a settings button, no tab bar.
5. **Real user testing** — 20+ Cornell students. The interview pool was small.

> The thing I most want to ship is the **widget**. It closes the loop the PRD opened with: *"glance, decide, put phone away."*

<!--
40s. The widget is the version of this product that actually changes
behavior. Even opening the app is one step too many for the use case.
-->

---

<!-- _class: lead -->

# Thanks.

**Repo:** `github.com/bojro/BigRedBudget`
**Built with:** SwiftUI · iOS 17 · pure local · no backend
**Inspired by:** Hinge

### Questions?

<!-- 5s. Thanks. Happy to take questions. -->
