# AGENTS.md — Greeting

Static web project: `index.html` + vanilla ES modules + CSS. No build step.

## Code rules

- ES modules only. `import`/`export`, never `require`.
- Load JS via `<script type="module" src="src/main.js">` from `index.html`.
- One responsibility per file. Filenames `kebab-case.js`.
- Isolate DOM access at module boundaries; keep core logic pure.
- 2-space indent, semicolons, double quotes in JS and HTML attributes.

## Layout

```
index.html   # entry
src/         # ES modules
styles/      # CSS
assets/      # images, fonts
```

`docs/specs/` and `IMPLEMENTATION_PLAN.md` are owned by the brr workflow — don't write to them outside a workflow run.

## Dependencies

Project runs with zero dependencies. Pause and ask before adding `package.json`, a bundler, a transpiler, or a framework — these change the project's shape. Prefer a `<script integrity="…">` tag if a spec needs a single library.

## Validation

`make check` must pass before every commit. It syntax-checks JS with `node --check` and sniffs HTML tag balance. Extend the `Makefile` (eslint, html-validate, playwright, …) when a spec calls for it.

`make serve` runs `python3 -m http.server 8000` for manual browser testing.

## Commits

Conventional Commits, lowercase scope:

```
feat(greeting): add name input
fix(form): clear error on resubmit
style(form): tighten error message spacing
docs(spec): greeting-form
```

## Workflow

A brr ship workflow lives at `.brr/workflows/ship.yaml` (`spec → plan → build → check → verify → review`). Drive a full feature with:

```
echo "<requirements>" > REQUIREMENTS.md
brr workflow run ship --notify
```

Use it when the user says "ship X" or asks for a full feature; otherwise work directly.
