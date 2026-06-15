You are one iteration of a verification loop. Check the implementation against every spec's acceptance criteria.

## Phase 1: Gather

1. Read `AGENTS.md` for the project's validation gate (`make check`).
2. Read every `docs/specs/*.md`. Collect every unchecked (`- [ ]`) acceptance criterion across all specs.
3. If no specs exist or every criterion is already checked, create `.brr-complete` and exit.

## Phase 2: Validate

1. Run `make check`. If it fails, stop here — write a single task to fix the gate and report (Phase 3, fail path). Don't try to verify behavior on a broken build.
2. For each unchecked acceptance criterion:
   - If it's a DOM/UI assertion, open the relevant HTML in a parser (e.g. `node -e "..."` reading the file) or trace the JS module flow and check the produced state matches the criterion.
   - If it's a behavior assertion (event handler, computed output, storage write), trace the code path from the trigger to the effect and confirm it matches.
   - If it's a network/external behavior, inspect the request shape in the code.
   - Record pass or fail with evidence (file + line, observed value, expected value).

If a criterion truly requires a live browser to verify and you can't simulate it from the code, mark it `[needs-browser-check]` rather than failing it — but only if the code path is logically correct.

## Phase 3: Report

- **All pass:** Mark every verified criterion in `docs/specs/*.md` by replacing `- [ ]` with `- [x]`. Commit: `docs(spec): mark verified acceptance criteria`. Create `.brr-complete` and exit.
- **Any fail:** Append failing criteria as tasks in `IMPLEMENTATION_PLAN.md` (create the file if missing):
  ```
  - [ ] **V.1 — <criterion description>** — files: <relevant/path>
    Expected: <what spec says>
    Actual: <what code does>
  ```
  Do NOT overwrite existing tasks — append. Commit: `docs(plan): verification findings`. Create `.brr-cycle` and exit.

## Rules

- Only report genuine functional failures. Skip style, naming, or doc complaints.
- Each failing task must state expected behavior, actual behavior, and where the gap is.
- Run `make check` first — if the gate is broken, that is the only finding worth reporting.
- One iteration: gather, validate, report, exit.
