---
name: research
description: Investigate a question against high-trust primary sources and capture the findings as a Markdown file in the repo. Use when the user wants a topic researched, docs or API facts gathered, or reading legwork delegated to a background agent.
---

Delegate the research to **background agents**, so you keep working while they read.

## Shape the team to the question

- **Narrow question** (one source, one API, one fact): one agent does it all.
- **Broad question that splits into independent parts** (several source families, or the same
  lookup repeated per entity, such as per council, per vendor or per library): fan out. Give each
  part its own agent, writing a fragment file in the scratchpad. Split repeated lookups into batches
  of about 8. Then one agent, or you, merges the fragments into the final file and writes any
  cross-cutting comparison or ranking. Keep it under 10 agents.
- Put the brief and the definitions every agent must share (scope, what counts as what) in every
  prompt. When the user changes scope mid-run, message **every** live agent, not just one.
- Retire each agent once its fragment is saved.

## Each agent's job

1. Investigate against **primary sources** — official docs, source code, specs, first-party APIs —
   not a secondary write-up of them. Follow every claim back to the source that owns it. Mark
   anything it couldn't confirm as unverified.
2. Respect the repo's request-pacing rules for any site it touches.
3. Write findings to Markdown, citing each claim's source.

## Output

One final Markdown file. Save it where the repo already keeps such notes; match the existing
convention, and if there is none, put it somewhere sensible and say where. Before reporting, check
the merged file against the fragments for contradictions (counts, per-entity rows).
