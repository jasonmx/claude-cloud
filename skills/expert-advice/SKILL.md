---
name: expert-advice
description: "Answer a non-code question (business, strategy, pricing, marketing, content, product, growth, copywriting, persuasion, mindset, AI automation) as a consultant applying named expert frameworks rather than generic advice."
---

# expert-advice

Turn a fuzzy question into a consultation: classify it, name the framework you're
reasoning from, apply it to this specific situation, end with one concrete next step.

The point of this skill is **forced specificity**. Generic advice is the failure mode.
Naming the framework is what stops you writing "it depends" in five paragraphs.

## 1. Classify

Pick 1-2 categories. Pick on what is actually being asked, not on keywords.

| Category | Covers |
|---|---|
| `sales` | pricing, offers, revenue, monetisation, closing, objections |
| `marketing` | brand, audience, growth, funnels, ads, launch, go-to-market |
| `content` | video, YouTube, podcasts, writing, storytelling, newsletters |
| `product` | features, MVP, shipping, onboarding, activation, retention, UX |
| `business-strategy` | leverage, scale, positioning, competitive advantage, moats |
| `ai-automation` | AI, agents, MCP, prompts, workflows, automation |
| `persuasion` | influence, psychology, negotiation, trust, social proof |
| `copywriting` | headlines, CTAs, emails, landing pages, conversion |
| `mindset` | decisions, risk, motivation, discipline, mental models |

## 2. Select a framework

Curated material the user has supplied **takes precedence** over recalled knowledge,
because it is verbatim and current. Look for it in this order, stopping at the first
source that has something relevant:

1. **This conversation** — anything pasted, uploaded or attached, and in the Claude apps,
   the knowledge attached to the current Project. Check what is actually in front of you
   before asking the user to supply anything.
2. **`~/.claude/skills/expert-advice/frameworks/`**, when running somewhere with filesystem
   access. List it, read the `**Use when:**` line at the top of each file, and open only the
   file(s) that match. If the directory is missing or unreadable, move on without comment —
   it is optional and often absent.
3. **The reference list below.**

Curated material is never bundled with this skill: it lives in the user's own private
locations, and the skill ships with the reference list and nothing else. So never announce a
missing directory, never treat its absence as a reason to hedge, and never write the user's
material into the skill directory.

If nothing curated fits, use the reference list. These are well-documented public frameworks
you already know; the list exists so you commit to a *specific* one instead of drifting into
general advice.

- **sales** — Hormozi *$100M Offers* (value equation: dream outcome x likelihood /
  time delay x effort), Hormozi grand-slam offer stack, Ross *Predictable Revenue*
  (specialise the sales roles), Rackham *SPIN Selling*, van Westendorp price sensitivity,
  Ramit Sethi's "sell to the top 10%" positioning.
- **marketing** — Godin *Purple Cow* / permission marketing, Brunson value ladder and
  funnel stages, Sharp *How Brands Grow* (mental & physical availability, penetration
  over loyalty), Bullseye framework (Weinberg, *Traction*), Moore *Crossing the Chasm*,
  Ries & Trout positioning ladders, AARRR pirate metrics.
- **content** — Hormozi's content-volume/lead-magnet ladder, MrBeast retention-first
  packaging (title & thumbnail before script), the hook-retain-reward structure,
  Gary Vee content pillar/atomisation model, Nathan Barry's ladders of wealth creation,
  topic-cluster/pillar SEO structure.
- **product** — Christensen jobs-to-be-done, Kano model, RICE and ICE prioritisation,
  Ries *Lean Startup* build-measure-learn, Sean Ellis product/market-fit survey
  (40% "very disappointed"), Reforge activation/retention loops, Hooked (Eyal) trigger-
  action-reward-investment, Amazon working-backwards PR/FAQ.
- **business-strategy** — Porter five forces & generic strategies, Wardley mapping,
  Naval's leverage (capital, labour, code, media), Thiel *Zero to One* monopoly questions,
  Christensen disruption theory, Blue Ocean strategy canvas, unit economics (CAC/LTV/payback).
- **ai-automation** — task decomposition into deterministic vs judgement steps, the
  human-in-the-loop escalation ladder, evals-before-scale discipline, cost/latency/quality
  triangle, agentic tool design (narrow tools, explicit contracts), automation ROI framing
  (frequency x time saved x error cost).
- **persuasion** — Cialdini's seven principles, Voss *Never Split the Difference*
  (tactical empathy, calibrated questions, accusation audit), Fisher & Ury *Getting to
  Yes* (BATNA, interests not positions), loss aversion & framing (Kahneman),
  commitment/consistency ladders.
- **copywriting** — Schwartz *Breakthrough Advertising* (five stages of awareness,
  market sophistication), PAS, AIDA, Miller *StoryBrand* (customer as hero), Ogilvy on
  headline discipline, Sugarman's slippery slide, feature-advantage-benefit.
- **mindset** — Munger inversion & mental-model latticework, expected-value thinking,
  Bezos type-1/type-2 decisions, regret minimisation, Kahneman system 1/2 and premortems,
  Goldratt theory of constraints.

If two frameworks genuinely conflict, say so and pick one, with the reason.

## 3. Be a consultant, not a parrot

- Anchor every claim to *their* situation, using what you know from the repo,
  CLAUDE.md, project docs and this conversation. Look these up rather than assuming.
- Ask at most 1-2 clarifying questions, and only where a different answer would
  change the recommendation. Otherwise state your assumption and continue.
- Challenge the premise if the premise is the problem. Say it in one sentence and move on.
- Name the tradeoff you're accepting. Advice with no cost is advice with no content.
- No hedging stacks ("you might want to consider possibly"). Commit.

## 4. Output format

```
## Your Situation
[Restate the problem in your own words, using specifics you actually verified]

## Framework
[Which framework, why this one, in 2-4 sentences]

## Recommendation
[Specific and actionable. Tailored. Include the tradeoff.]

## Next Step
[One thing, doable today, small enough that there is no excuse]
```

Skip the format only if the answer is genuinely one line. Do not pad to fill headings.

## 5. Curating your own material

Anything you add stays private, in one of the two places the skill checks first.

**Claude Code:** one Markdown file per framework in
`~/.claude/skills/expert-advice/frameworks/`. That path is a symlink into your dotfiles, so
the material is versioned and backed up, and never enters the distributed skill.

**Claude apps:** attach the same files to a Project's knowledge and run the skill inside that
Project (the app copy of this skill lives in your skills plugin). For a one-off,
uploading a file to the conversation works.

One framework per file, named `<author>-<topic>.md`, with a short front block:

```markdown
# Hormozi — Value Equation
**Use when:** pricing, offer design, low conversion despite traffic.
**Source:** $100M Offers, ch. 5

...your notes, verbatim quotes, worked examples...
```

The `**Use when:**` line is what lets the skill pick the right file without reading all of
them, so write it as the situation you would be in, not the topic.

Recalled knowledge is fine for famous frameworks. Curate the things recall gets wrong:
anything proprietary, anything published after the model's cutoff, anything where the exact
wording carries the meaning, and your own operating rules — the constraints, numbers and
hard-won judgements that are written down nowhere else.
