---
name: robot-ui-testing
description: Develop and maintain Browser library UI tests in this Robot Framework demo. Use for login flows, page resources, locators, browser setup, visual state assertions, and headless UI runs.
---

# Robot UI Testing

## Architecture

Keep responsibilities separated:

- `resources/pages/`: locators and direct page interactions
- `resources/keywords/`: workflow and assertion keywords
- `resources/common/browser.resource`: browser lifecycle
- `tests/ui/`: test cases and data
- `variables/config.py`: UI endpoints and browser options

Do not put stable locators in test suites. Do not place low-level Browser actions in workflow-level keywords unless the keyword is page-specific.

## Locator Policy

Prefer stable locators:

1. role locators
2. semantic attributes and IDs
3. CSS locators
4. XPath only when no stable alternative exists

Keep locators in the page resource and use variables for reusable values.

## Browser Setup

Use shared setup and teardown for browser isolation:

```robot
Test Setup       Start Browser
Test Teardown    Stop Browser
```

Set headless mode for unattended execution:

```powershell
$env:HEADLESS = "true"
.\.venv\Scripts\python.exe -m robot --outputdir results/browser tests/ui
```

The CI profile can select the same behavior when RobotCode is available.

## Assertions

Assert visible behavior and page state rather than implementation details:

- successful login message or authenticated page state
- logout URL or logged-out state
- invalid credentials and expected error text
- browser URL and element visibility

When a test needs timing-sensitive assertions, use Browser library assertions or retrying keywords instead of fixed sleeps.

## Authoring Steps

1. Inspect existing login-page locators and reusable workflow keywords.
2. Add or reuse page-level actions.
3. Add workflow keywords for the user behavior.
4. Add tests with meaningful names and tags.
5. Dry-run the UI suite.
6. Run it headlessly.
7. Add a screenshot or trace only through repository-standard configuration.

## Change Safety

- Verify the target demo site is reachable.
- Keep credentials test-only.
- Preserve test isolation and teardown.
- Do not couple tests through shared browser state or execution order.
