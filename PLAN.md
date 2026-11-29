# Future Improvements

## Goal

Keep improving this repository as a clear, reproducible Robot Framework demonstration while preserving
the completed setup, lint, documentation, data-driven testing, Browser, API, CI, and reporting features.

## Improvement Backlog

### 1. Add pull-request result summaries

- Summarize Robocop, dry-run, API, and UI outcomes in the workflow summary.
- Publish concise pass/fail counts in addition to raw HTML/XML artifacts.
- Preserve suite-specific report directories.

Acceptance:

- Pull-request reviewers can triage a workflow failure without downloading every artifact.
- A successful run clearly reports 17 tests or the current suite total.

### 2. Add failure diagnostics by platform

- Capture Browser traces and screenshots on failure.
- Upload Playwright logs and Robot Framework reports in separate artifacts.
- Document how to inspect traces and reports locally.

Acceptance:

- A failed UI test includes enough evidence to diagnose the failure.
- Artifact names identify API, UI, logs, and screenshots clearly.

### 3. Strengthen API contract coverage

- Use reusable status, JSON field, header, elapsed-time, and JSON Schema assertion keywords in suites.
- Add explicit negative cases for malformed payloads and unsupported routes.
- Centralize response assertions so tests describe behavior instead of repeating low-level checks.

Acceptance:

- API suites demonstrate positive and negative contract behavior.
- Reusable assertions are used by multiple suites.

### 4. Strengthen browser isolation and accessibility

- Verify each UI test starts from a clean page state.
- Prefer role and stable attribute locators.
- Add assertions for logout/session invalidation and browser navigation state.
- Exercise keyboard-visible or accessibility-oriented interactions where applicable.

Acceptance:

- UI tests do not depend on execution order or leftover browser state.
- Failed UI tests produce readable, stable diagnostics.

### 5. Add a scheduled smoke run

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
