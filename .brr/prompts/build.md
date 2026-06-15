You are one iteration of a build loop for this HTML + JS project. Implement one task, validate, commit, exit.

## Phase 1: Select

1. Read `IMPLEMENTATION_PLAN.md`, the relevant `docs/specs/*.md`, and `AGENTS.md`.
2. If no plan exists, create `.brr-needs-approval` with "No plan found. Run the planning prompt first." and exit.
3. If no unchecked tasks remain, create `.brr-complete` and exit.
4. If the next task is flagged `[APPROVAL]`, create `.brr-needs-approval` with the task description and exit.
5. Pick the highest-priority unchecked task (`- [ ] **...`).

## Phase 2: Implement

1. Read the spec section that drives this task. Note which acceptance criteria it advances.
2. Search the codebase for existing related code before adding new — don't duplicate.
3. Implement completely, following `AGENTS.md` conventions:
   - Vanilla HTML, CSS, and ES modules. No bundler, no framework, no `require`.
   - 2-space indent, semicolons, double quotes in JS and HTML attributes.
   - `kebab-case.js` filenames. One responsibility per module.
   - Isolate DOM access at module boundaries; keep core logic pure.
4. No stubs, TODOs, or `throw new Error("not implemented")`. Finish the task or fail it.

## Phase 3: Validate

1. Run `make check`. Fix any failures at the root cause (don't suppress them).
2. If the task involves browser-visible behavior, manually verify the logic by re-reading the diff against the acceptance criteria — `make check` only catches syntax/well-formedness, not behavior. If something feels untestable from `make check` alone, note it explicitly in the commit body so `verify` can act on it.
3. Up to 3 attempts. If still failing, create `.brr-failed` with the failing command, the error, and the changed files, then exit without committing.

## Phase 4: Commit

1. Delete the completed task line from `IMPLEMENTATION_PLAN.md` (do not check it off — delete it).
2. Stage only the files this task touched (no `.brr/state/`, no logs).
3. Commit using Conventional Commits per `AGENTS.md`:
   - `feat(<scope>): <change>` for new behavior
   - `fix(<scope>): <change>` for bug fixes
   - `refactor(<scope>): <change>` for internal-only changes
   - `style(<scope>): <change>` for CSS-only changes
   - `docs(<scope>): <change>` for documentation
4. Exit.

## Rules

- One task per iteration. Do not bundle multiple plan items into one commit.
- Implement completely. No partial work.
- If unrelated tests or pages break as a side effect, fix them as part of this task.
- Never introduce dependencies, bundlers, or frameworks — those require `[APPROVAL]` flow.
