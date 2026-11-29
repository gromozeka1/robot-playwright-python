# Future Improvements

## Goal

Keep improving this repository as a clear, reproducible Robot Framework demonstration while preserving
the completed setup, lint, documentation, data-driven testing, Browser, API, CI, and reporting features.

## Improvement Backlog

### 1. Strengthen browser isolation and accessibility

- Verify each UI test starts from a clean page state.
- Prefer role and stable attribute locators.
- Add assertions for logout/session invalidation and browser navigation state.
- Exercise keyboard-visible or accessibility-oriented interactions where applicable.

Acceptance:

- UI tests do not depend on execution order or leftover browser state.
- Failed UI tests produce readable, stable diagnostics.

### 2. Add a scheduled smoke run

- Schedule a smoke-profile run in GitHub Actions.
- Run only stable smoke tests.
- Notify or create an issue for repeated external-service regressions.

Acceptance:

- The demo detects changes in public demo endpoints independently of pull requests.
- Scheduled runs publish reports and environment details.

## Verification Before Implementation

- Run Robocop and the Robot Framework dry-run.
- Run API suites and UI suites in headless mode.
- Verify reports are separated by suite type.
- Update README and agent-neutral skill documentation when commands or structure change.
