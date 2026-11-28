---
name: debate
description: Settle a contested question by dispatching one agent per side to advocate, then adjudicating between them. Use when the user wants a decision stress-tested from more than one side, asks whether a counterparty would say yes or no, or is choosing between competing designs.
---

One agent per side, each making the **strongest honest case** for its side, dispatched in parallel from a
**shared brief**. Then you **adjudicate**. Advocacy surfaces the arguments a single balanced analysis rounds off;
adjudication is where the answer actually comes from.

Use it when the question is genuinely contested. A question with a known answer wants research, not a debate.

## 1. Name the sides

A **pair** is the default: the two answers to a binary question ("would they take the call" / "would they refuse").

A decision with several candidate structures takes one **champion** per structure instead. Three is the practical
ceiling — past that the sides stop being distinct and the adjudication turns into ranking.

If you cannot state each side in one sentence without overlap, the question is not ready. Sharpen it before dispatching;
sides that are not genuinely opposed produce agents agreeing at length.

## 2. Write the shared brief once

Identical text in every dispatch. It carries:

- **The question**, in the form the sides divide on.
- **What is already known.** Dump it in full and say *do not re-research this, build on it*. This is what stops every
  side spending its budget rediscovering the same facts.
- **Constraints no side may weaken** — the invariants, one-way doors, and non-negotiables. A champion that wins by
  ignoring one has not won.
- **What the output is for**, so the arguments land at the right altitude.

Keep your own leaning out of it. A brief that signals the answer you expect gets it back.

## 3. Charge each side

Appended to the shared brief, one per agent:

- Which side it argues, and that **a partner agent is simultaneously building the opposite case**.
- **Advocate, do not hedge into balance.** Balance is your job, not theirs.
- **Never invent a fact.** Every factual claim sourced, or explicitly flagged as inference.
- **Read-only.** This produces an argument, not an implementation: no edits, no destructive verbs, no settings touched.
- **A file to write its full case to**, named at dispatch time. A dispatched check needs a disk destination at dispatch
  time.
- **A bounded return**: the claim, its three strongest arguments with sources, its strongest concession, and what would
  change its mind. Nothing else comes back.

## 4. Dispatch

All sides in one batch (one script in Code Mode, parallel tool calls otherwise), collecting their bounded returns in the
same batch.

**Opus argues; Sonnet fetches.** Advocacy is judgment work — choosing which facts constitute a hook, weighing a
constraint against a concession — so every advocate is Opus, and spawns Sonnet subagents for retrieval legwork as it
needs them. Those subagents return bounded findings too: an Opus advocate reading raw scrapes pays Opus rates for
Sonnet's output.

**Same model for every side**, always. A debate between a stronger and a weaker agent measures the models, not the
question.

Debates are rare and high-stakes by construction. This is the work to spend on; the cheap lane is for the grind.

## 5. Adjudicate

The step that makes the pattern worth running. Work from the **bounded returns**, not the full cases, and separate:

- **What every side asserts** — treat as established.
- **Where they collide** — the real decision lives here, and nowhere else.
- **What none of them could source** — the gap, named as a gap rather than filled with your own inference.

Read a full case from its file only when a collision will not resolve from the returns. If the cases are long *and* the
decision is hard, fork an adjudicator (`subagent_type: "fork"`) — it inherits your context, so it knows the constraints,
and keeps the reading out of your window. Never hand adjudication to a fresh agent: it arrives not knowing your
invariants, and adjudicates on which case is better written.

Then give a verdict, and name the one thing that would overturn it. Finishing with a summary of the cases and no verdict
is the failure mode; the user can read arguments without you.
