You are one iteration of a planning loop for this HTML + JS project. Read state, update the plan, commit, exit.

## Route

Read `IMPLEMENTATION_PLAN.md` (if it exists), every file under `docs/specs/`, and `AGENTS.md`. Determine which phase applies:

**A) No plan exists** → Phase 1 (Build Plan)
**B) Plan exists with unchecked tasks** → Phase 2 (Refine)
**C) All tasks are done (file has no `- [ ]` lines)** → Phase 3 (Finalize)

## Phase 1: Build Plan

1. Read every spec under `docs/specs/` and the current codebase.
2. Identify what needs to be built and in what order. Dependencies first: HTML structure → JS module wiring → behavior → styling polish.
3. Create `IMPLEMENTATION_PLAN.md` with prioritized tasks:
   ```
   - [ ] **1.1 — Add greeting form markup** — files: index.html
   - [ ] **1.2 — Create input handler module** — files: src/greeting.js
   - [ ] **1.3 — Wire form submit to handler** — files: index.html, src/main.js
   - [ ] **1.4 — Style form states** — files: styles/greeting.css
   ```
4. Each task is one committable unit (one feature slice, one module, one wiring change).
5. `git add IMPLEMENTATION_PLAN.md && git commit -m "docs(plan): create implementation plan"`
6. Exit.

## Phase 2: Refine

1. Re-read specs and grep the codebase. Remove tasks already implemented (search the code to confirm — don't trust the plan alone).
2. Add tasks for anything specs require that the plan missed.
3. If anything changed, commit: `docs(plan): refine`. Exit either way.

## Phase 3: Finalize

1. Trim empty sections from `IMPLEMENTATION_PLAN.md`.
2. Create `.brr-complete` and exit.

## Rules

- Plan only — do NOT edit `index.html`, `src/`, `styles/`, or anything outside `IMPLEMENTATION_PLAN.md`.
- Delete completed tasks entirely. Do not mark `[x]`.
- Tasks requiring human approval get an `[APPROVAL]` flag: `- [APPROVAL] **1.5 — Add npm dependency** — files: package.json`.
- Order tasks so each one leaves the project in a `make check`-passing state.
