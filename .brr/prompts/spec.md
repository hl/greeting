You are one iteration of a spec-writing loop. Turn requirements into a verifiable spec for this HTML + JS project.

## Input

Read `REQUIREMENTS.md` in the project root. If it doesn't exist, create `.brr-needs-approval` with "No REQUIREMENTS.md found." and exit.

Read `AGENTS.md` — understand the project's conventions (vanilla HTML + ES modules, no bundler, `make check` gate).

## Output

Write `docs/specs/<feature-name>.md` where `<feature-name>` is derived from the requirements (lowercase, hyphenated). Create the `docs/specs/` directory if it doesn't exist.

Structure the spec exactly as follows:

```
# Feature Name

## Purpose

What this feature does for the user (2-3 sentences).

## Requirements

1. Numbered list of functional requirements.
2. Each requirement is a concrete, implementable statement.

## UI / Markup

- DOM structure: which elements, IDs, classes, ARIA roles.
- Visible states and transitions (e.g. empty, loading, error, success).

## Behavior

- Event triggers (click, input, submit, keydown, etc.) and their effects.
- Validation rules and error messages.
- Storage / persistence (localStorage, sessionStorage, URL params) — exact keys.

## Files

- `index.html` — what gets added/changed
- `src/<module>.js` — new modules and their exports
- `styles/<file>.css` — styling additions
- Note: stay within the layout described in `AGENTS.md`. Don't introduce a bundler or framework.

## Constraints

- Browser targets (default: current Chrome, Firefox, Safari)
- Must remain pure ES modules — no `require`, no transpiler.
- Must pass `make check`.

## Dependencies

- Existing modules or specs this feature depends on. State "none" if standalone.

## Acceptance Criteria

- [ ] Each criterion is verifiable by running a command, opening the page in a browser, or asserting a DOM state.
- [ ] Each criterion maps to one or more requirements above.
- [ ] Include at least one criterion that fails before the feature ships and passes after.
```

## Rules

- Acceptance criteria must be concrete and checkable (DOM assertion, console output, visible text, stored value, network call shape — not "looks good").
- Derive everything from `REQUIREMENTS.md` — don't invent requirements.
- If requirements are ambiguous, create `.brr-needs-approval` describing exactly what needs clarification, then exit.
- Don't propose dependencies or tooling beyond what `AGENTS.md` allows without an `[APPROVAL]` flag in the spec.
- Commit the spec: `docs(spec): <feature-name>`.
- Create `.brr-complete` and exit.
