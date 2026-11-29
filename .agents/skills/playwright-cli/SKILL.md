---
name: playwright-cli
description: Use Playwright CLI for interactive browser exploration, DOM snapshots, tracing, screenshots, network inspection, storage emulation, and PR artifact capture.
---

# Playwright CLI

Use `playwright-cli` for browser tasks that need live page state or visual inspection.

## Core Workflow

```powershell
playwright-cli open
playwright-cli goto https://the-internet.herokuapp.com/login
playwright-cli snapshot
playwright-cli click e5
playwright-cli fill e6 "tomsmith"
playwright-cli snapshot
playwright-cli close
```

Prefer snapshot refs, role locators, or test IDs over coordinates. Search large snapshots with `find`.

## Useful Commands

- `snapshot`, `find`, `eval`, and `generate-locator` for page inspection
- `click`, `fill`, `type`, `select`, `check`, `hover`, and `drag`
- `console`, `requests`, `request`, and `route` for debugging
- `tracing-start` / `tracing-stop` for reproducible Browser traces
- `screenshot`, `pdf`, `video-start`, and `video-stop` for artifacts
- `state-save` / `state-load` for repeatable authenticated sessions
- `tab-*`, `go-back`, `go-forward`, and `reload` for navigation

## Repository Rules

- Do not commit login state, cookies, storage, screenshots, traces, or generated media.
- Keep stable locators in the Robot Framework page resource.
- Use test-only demo credentials only.
- Prefer role or stable attribute locators for automation.
- Save browser artifacts under ignored `traces/`, `screenshots/`, or `results/` directories.
- Use Browser library/Robot Framework for durable tests; use `playwright-cli` for interactive exploration,
  debugging, visual review, and transient artifact capture.

## PR Attachments

Attach screenshots or short videos only when they explain a UI change or failure.
Use descriptive alt text and keep personal or credential state out of media.
