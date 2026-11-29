# Improvement Plan

## Status

All planned improvement phases are complete. The implementation is covered by live API/UI validation,
Robot Framework dry-run, Robocop, suite-specific reporting, and pull-request CI.

## Goal

Turn this repository into a polished, reproducible demonstration of Robot Framework capabilities across browser automation, REST APIs, data-driven testing, reusable resources, custom Python libraries, and CI-friendly reporting.

## Current Assessment

The project has a useful foundation:

- 17 test cases resolve in a Robot Framework dry run: 12 API tests and 5 UI tests.
- Browser UI, REST API, authentication, JSON Schema, and data-driven patterns are all demonstrated.
- Variables are environment-backed.
- Keywords and page locators are separated into resources.
- The README now documents setup and common commands.

Confirmed improvement areas:

- Robocop reports 65 issues across suites and resources, primarily missing documentation.
- Several deprecated Robot Framework constructs remain, including `Set Variable` and `Create Dictionary`.
- The API suite contains an unused `${BASE_URL}` variable.
- The API suite creates `&{params}` and `&{headers}` variables that are not used.
- Empty `*** Comments ***` sections appear in some suites and resources.
- The suite tag structure is inconsistent and can be demonstrated more clearly.
- There is no `robot.toml`, CI workflow, or repository lint configuration.
- Generated `results/` directories and local environment data are not protected by a meaningful `.gitignore`.
- Browser setup is minimal and does not demonstrate tracing, network controls, retries, or screenshot-on-failure coverage.
- API setup does not demonstrate reusable assertions, response models, timeout/retry configuration, or negative/error contract coverage.
- Custom-library and resource documentation is currently missing.
- No automated baseline proves that all suites pass end-to-end in CI.

## Priority 1: Reproducible Demo and Quality Gate

### 1. Add project configuration — completed

- Add `robot.toml` or `pyproject.toml` with:
  - default suite paths
  - common output directory
  - environment variables
  - Browser and API variables
  - a CI profile
- Add a dedicated dry-run profile and an execution profile.
- Document the effective configuration in the README.

Acceptance:

- One command runs the complete demo using project configuration.
- CI profile uses headless Browser mode.
- Output paths are deterministic and isolated.

### 2. Complete `.gitignore` — completed

Ignore:

- `.venv/`
- Python cache and coverage output
- Browser and Node cache folders
- generated `results/`
- Playwright traces and temporary screenshots
- local environment and secret files

Acceptance:

- `git status --short` does not show virtual environments, caches, or generated reports.
- Documentation examples do not require committing generated output.

### 3. Establish lint and dry-run commands — completed

- Add a Robocop configuration that enables documentation checks for public demo resources.
- Add baseline suppression only for intentionally excluded third-party-style rules.
- Use Robot Framework dry-run as a fast syntax/import/keyword-resolution check.
- Add commands to VS Code tasks or package scripts if task configuration is introduced.

Acceptance:

- `robocop check` passes or has an explicit, documented baseline.
- Dry-run passes for `tests/`.
- CI fails on new lint or Robot Framework resolution errors.

## Priority 2: Demonstrate Modern Robot Framework Practices

### 4. Add suite and resource documentation — completed

Add `[Documentation]` to:

- every suite
- every test case
- every reusable resource
- every public keyword

Document purpose, arguments, preconditions, and important return values.

Acceptance:

- Documentation checks no longer report missing suite, test, resource, or keyword documentation.
- `robot --dryrun` and documentation output remain valid.

### 5. Modernize variables and syntax — completed

- Replace `Set Variable` with `${variable} =    VAR    value`.
- Replace `Create Dictionary` with `&{dict} =    VAR    key=value` where appropriate.
- Remove unused variables.
- Remove empty `*** Comments ***` sections.
- Use suite-level tags for common tags and test-level tags for unique tags.

Acceptance:

- Deprecated-syntax findings are resolved or intentionally documented.
- The API suite contains no unused variables.
- Suite output is consistently tagged.

### 6. Improve data-driven demonstrations — completed

- Introduce one clear template-based suite for UI data.
- Add API cases for successful and negative CRUD responses.
- Add generated test names for parameterized cases where useful.
- Keep test data in dedicated variable modules or external JSON/YAML files.

Acceptance:

- Examples cover template, loop, scalar data, dictionary data, and list data.
- Test names are readable and identify inputs or scenarios.

## Priority 3: Improve Browser Demonstration

### 7. Expand browser lifecycle handling — completed

- Initialize browser and page settings consistently.
- Configure viewport and locale in shared setup.
- Add explicit screenshot and trace capture for failures.
- Provide separate smoke and full UI tags.
- Add headless and headed examples.

Acceptance:

- Browser suites pass in headless CI mode.
- Failed tests produce screenshots/traces in the run output.
- Browser setup and teardown remain independent of test implementation.

### 8. Add robust UI assertions and test isolation — completed

- Replace text-only success checks with locators and state-based assertions.
- Test logout and session invalidation.
- Add accessible negative-login cases.
- Ensure each test creates a clean browser state.

Acceptance:

- UI failures report the failing state and expected result clearly.
- Tests do not depend on order or state left by earlier cases.

## Priority 4: Improve API Demonstration

### 9. Create reusable API assertions — completed

Add keywords for:

- status-code checks
- JSON field checks
- response time checks
- JSON Schema validation
- common error responses

Acceptance:

- Tests describe behavior rather than repeating low-level assertions.
- API suite reuses the same response validation conventions.

### 10. Make API setup realistic and resilient — completed

- Add configurable timeouts and retry behavior.
- Validate required headers and content types.
- Separate smoke contracts from stateful CRUD tests.
- Clean up created posts or use explicit test IDs where supported.
- Demonstrate API variables using dictionaries and lists.

Acceptance:

- External endpoint changes produce bounded failures rather than hanging runs.
- CRUD suites do not rely on server state created outside the suite.

## Priority 5: CI and Reporting

### 11. Add CI workflows — completed

Create a workflow that:

1. installs Python dependencies
2. initializes Playwright browsers
3. runs Robocop
4. runs Robot Framework dry-run
5. runs API tests
6. runs UI tests headlessly
7. publishes HTML/XML reports and traces

Acceptance:

- Pull requests receive lint and test status.
- Public demo runs do not rely on developer-local environment state.
- Results and screenshots are retained on failure.

### 12. Improve reporting — completed

- Use suite-specific output directories.
- Add tags and metadata to suites and test cases.
- Add execution metadata for browser and endpoint configuration.
- Include environment details in report documentation.
- Ensure HTML reports are easy to find and open.

Acceptance:

- Reports clearly identify API versus UI runs.
- CI artifacts are self-contained enough for failure triage.

## Suggested Execution Sequence

1. Add `.gitignore`, project configuration, and baseline lint commands.
2. Remove unused variables and deprecated syntax.
3. Add suite, test, resource, and keyword documentation.
4. Improve Browser lifecycle and screenshots.
5. Consolidate API assertions and error coverage.
6. Add CI and artifact publication.
7. Run full dry-run and API/UI suites, then refresh the README.

## Verification Checklist

- [x] All suites pass Robot Framework dry-run.
- [x] Robocop passes with no issues.
- [x] API suites pass with their public demo endpoint.
- [x] UI suites pass in headless Chromium mode.
- [x] No virtual environment or generated report is tracked.
- [x] README setup commands match the working project configuration.
- [x] CI publishes reports and failure artifacts.
