# Time-Based Greeting

## Purpose

Presents a single-page app where the user types their name into an input box. Once a name is entered, the page displays a greeting personalised with that name and appropriate for the current time of day (morning, afternoon, or evening).

## Requirements

1. The page contains a visible text input where the user can type their name.
2. The page displays a greeting message that includes the user's name once a name has been entered.
3. The greeting changes based on the time of day at the moment the name is submitted/entered:
   - 05:00–11:59 → "Good morning, {name}!"
   - 12:00–17:59 → "Good afternoon, {name}!"
   - 18:00–04:59 → "Good evening, {name}!"
4. The greeting is not shown when the input is empty.
5. The greeting updates immediately as the user types (live update) or on form submission — live update is preferred.

## UI / Markup

- A `<main>` landmark containing:
  - An `<h1>` page title (e.g. "Greeting").
  - A `<form id="greeting-form">` containing:
    - `<label for="name-input">Your name</label>`
    - `<input id="name-input" type="text" autocomplete="given-name" placeholder="Enter your name" aria-label="Your name">`
  - A `<p id="greeting-output" role="status" aria-live="polite">` that displays the greeting or is empty/hidden when no name is entered.

**States:**
- **Empty**: `#greeting-output` is empty (or has `hidden` attribute); input is focused by default.
- **Greeting shown**: `#greeting-output` contains the time-appropriate greeting string, e.g. "Good morning, Alice!".

## Behavior

- **`input` event on `#name-input`**: on each keystroke, read the current value; if non-empty (after trimming), compute the time-of-day greeting and set `#greeting-output` text; if empty, clear `#greeting-output`.
- **`submit` event on `#greeting-form`**: call `preventDefault()`, then apply the same greeting logic as the `input` handler.
- **Time-of-day logic** (pure function, no DOM access):
  - Reads `new Date().getHours()` at the moment of the event.
  - Returns the appropriate salutation prefix per Requirement 3.
- **No persistence** — state is in-memory only; page refresh resets to empty.

## Files

- `index.html` — add `<main>` with form and `#greeting-output`; load `src/main.js` as `<script type="module">`.
- `src/main.js` — entry point; imports modules, wires event listeners to DOM.
- `src/greeting.js` — exports `getGreeting(name, hours)` pure function; no DOM access.
- `styles/greeting.css` — layout and typography for the form and greeting output.
- Note: stay within the layout described in `AGENTS.md`. No bundler, no framework.

## Constraints

- Browser targets: current Chrome, Firefox, Safari.
- Pure ES modules — no `require`, no transpiler.
- Must pass `make check`.
- No external libraries or CDN scripts needed.

## Dependencies

- None — standalone feature.

## Acceptance Criteria

- [ ] Visiting `index.html` in a browser shows a text input and no greeting message initially.
- [ ] Typing "Alice" into `#name-input` causes `#greeting-output` to display a non-empty string containing "Alice".
- [ ] The greeting shown between 05:00 and 11:59 starts with "Good morning".
- [ ] The greeting shown between 12:00 and 17:59 starts with "Good afternoon".
- [ ] The greeting shown between 18:00 and 04:59 starts with "Good evening".
- [ ] Clearing the input (backspacing to empty) causes `#greeting-output` to become empty.
- [ ] `getGreeting("Alice", 9)` returns `"Good morning, Alice!"` when called in the browser console (or a test runner).
- [ ] `getGreeting("Bob", 14)` returns `"Good afternoon, Bob!"`.
- [ ] `getGreeting("Carol", 20)` returns `"Good evening, Carol!"`.
- [ ] `make check` exits with status 0 after the feature is implemented.
