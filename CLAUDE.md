# Global Claude Code Instructions

## Search tooling

**Search with `rg` (ripgrep) — never `grep`, and never the Grep tool.** Use `rg --files` over `find`
for listing files.

## Waiting on slow things

Wait with a command that **exits** when the wait is over (CI going green, a build finishing, a server coming
up) **and on the failure states**: a condition matching only success hangs on a red check, and silence looks
identical to "still running". The helpers below do both. A wait never costs turns: no polling turn, no
watcher agent.

- **Code Mode:** await the helper inside the script that needs its result. Give the command a timeout past
  the wait's bound (`$(cmd, ms)` or `.timeout(ms)`, up to 2 h): without one it moves to the background at
  10 min and the script carries on with no result. To work while it runs, don't await it; chain
  `.then(r => self.log(r.exitCode, preview(r)))` and the result arrives as late output.
- **Otherwise:** background Bash (`run_in_background: true`) running the helper.
- **`Monitor`** only for an event *per occurrence*. Never arm one for a single notification, as it stays live
  until timeout.

**Blocked on something observable? Don't end the turn.** A PR merging, CI, a lock, a branch another
agent is updating: start a background wait that also exits on the failure states, and carry on when
it fires. Stop only when the next step needs me or nothing bounds the wait.

## Delegation

I've asked for this delegation. An Opus session writes its design decisions into the plan before
delegating. Every Agent call sets `model`:

- `haiku`: read-only search.
- `sonnet`: a settled change of 4+ edits. Brief it with the files, the pattern and the check command; review its
  diff, don't redo it.
- `opus`: only when you name the judgment call it's for.
- A plan step's implementer and `plan-reviewer`: see Implementing plans.

## Code audits

Code changes (scripts and CI workflows included) get one audit, of the whole PR diff, in the turn
that marks the PR ready or merges it: `/audit-code` on that diff, in a subagent. Docs and config
changes skip it. Re-read every finding you'll fix in the code before fixing it. Fix every Critical
and High. Mediums and Lows stay in the audit report, untracked: no TODO entry, no issue, no fix
unless it's a line the change already touches. A re-audit's Mediums and Lows never start another fix round.

## Em-dashes

Applies to **all marketing collateral in every project** and **any email you draft**:

- **Single em-dashes** used as a substitute for a comma, semicolon or colon are not allowed — they read as AI-generated.
- **Paired em-dashes** (a true parenthetical, in lieu of paired commas or parentheses) are allowed where they earn their
  place.
- Default to commas, full stops, parentheses and colons.

**Exempt** (use em-dashes freely): your conversational responses to me, and unpublished/working markdown files (notes,
docs, scratch). The rule governs published/customer-facing copy and drafted emails, not your thinking or working files.

## Planning

**Use built-in plan mode (`/plan`), not a planning skill.** The superpowers plugin and its
`/writing-plans` skill are retired: never install, enable or invoke them.

For anything larger than a one-sentence diff, interview me before writing the plan —
`AskUserQuestion` for a handful of bounded choices, `/grilling` when a decision has dependent
sub-decisions or would be costly to reverse. Save the agreed plan to a dated, descriptively named file in the
repo, then implement it in a **fresh session**: the window that argued the design should not be
the one that spends its remaining context building.

Every plan carries a `## Coordination` section: `Intent:` (one to three lines), `Touches:`
(comma-separated paths or globs) and, optionally, `Depends-on:` (`#n`, `owner/repo#n`).

End the planning session by giving me the model and the prompt that start the implementing session.

**Every launch or handoff names its model**, with a one-line reason. Use `sonnet` when
the plan settles the judgment calls and tests, CI or a rig run would catch a wrong one. Use `opus` when the session
must make design calls, or a wrong call would get past those checks or be costly to undo: releases, data,
public-facing text, anything outward-facing.

## Implementing plans

The session implementing a plan orchestrates; subagents build. Skip this for a one-step plan of a
few edits.

- **One implementer per step.** Brief it with the plan path, the step, what is settled ("don't
  redesign"), the check commands, and what it must not do (mark ready, merge, start the next step).
  It reports its judgment calls and anything it wasn't sure of.
- **Then a fresh `plan-reviewer` subagent per step.** Give it the plan, the step, the diff range and
  any decision I made after the plan was written. Never the implementer's report or a Handoff's
  conclusions.
- **Models.** The implementer's follows the launch rule above, applied to its step. The reviewer is
  `opus`; `sonnet` only for a mechanical step (rename, move, config, generated files) whose plan
  names a check that would catch a miss.
- **It reports; you rule.** A miss goes back to the implementer (resume it). A second miss goes to a fresh implementer a
  model tier up, briefed with the findings; after that, tell me. You fix nothing but one-liners. A departure is fixed,
  or kept with its reason; if the plan was wrong, change the plan. What the plan doesn't settle comes to me and is
  recorded in the plan as a numbered Decision. Findings you don't take are named, with why.
- **The next step starts when every finding is fixed or answered.** The step's last commit carries a
  `Plan review:` note: what was raised, what was done, what was declined or deferred to which step.
- Plan review checks fidelity to intent; the audit checks the code. A step the plan marks risky
  also gets an `/audit-code` of its range; the PR's audit still runs.

## Agent and issue hygiene

- **Retire subagents yourself** once they have served their purpose. Don't leave them idle.
- **Every issue an agent files gets a comment** recommending the fix shape and the agent model for
  the work.

