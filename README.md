# Robot Framework, Playwright, and API Test Framework

This repository contains a Robot Framework test framework for:

- Browser UI tests with the Robot Framework Browser library
- REST API tests with RequestsLibrary
- JSON response validation with `jsonschema`
- Data-driven test cases

The suite uses the public demo sites:

- UI: <https://the-internet.herokuapp.com>
- API: <https://jsonplaceholder.typicode.com>
- Bearer authentication: <https://httpbin.org>

The project currently resolves 18 tests: 13 API tests and 5 UI tests.

## Prerequisites

- Windows
- Python 3.14 or a compatible Python version
- Playwright browser binaries
- Network access to the public demo sites

The repository includes a local virtual environment at `.venv`.

## Setup

Create or activate the virtual environment from PowerShell:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

The project requirements include Robot Framework, Robocop, the Browser library, RequestsLibrary, JSON Schema, Docutils, and Markdown.

Initialize Playwright browser binaries after installation:

```powershell
rfbrowser init
```

If Playwright browser binaries are not available, install them with:

```powershell
python -m Browser.entry.init
```

## Running the Tests

Always run commands from the repository root.

Run the complete suite:

```powershell
.\.venv\Scripts\python.exe -m robot --outputdir results tests
```

Run only the API tests:

```powershell
.\.venv\Scripts\python.exe -m robot --outputdir results/api tests/api
```

Run only the UI tests:

```powershell
.\.venv\Scripts\python.exe -m robot --outputdir results/browser tests/ui
```

Run tests by tag:

```powershell
.\.venv\Scripts\python.exe -m robot --include smoke --outputdir results/smoke tests
.\.venv\Scripts\python.exe -m robot --include api --outputdir results/api tests
.\.venv\Scripts\python.exe -m robot --include regression --outputdir results/regression tests
.\.venv\Scripts\python.exe -m robot --include negative --outputdir results/negative tests
```

Run a single suite file:

```powershell
.\.venv\Scripts\python.exe -m robot --outputdir results/api tests/api/api_tests.robot
.\.venv\Scripts\python.exe -m robot --outputdir results/auth tests/api/authentication_tests.robot
.\.venv\Scripts\python.exe -m robot --outputdir results/browser tests/ui/login_test.robot
```

Validate suite resolution without executing keywords:

```powershell
.\.venv\Scripts\python.exe -m robot --dryrun --output NONE --report NONE --log NONE tests
```

## Configuration

The shared Robot Framework configuration is in [robot.toml](robot.toml). It defines the default suite path,
output directory, Python path, default variables, and these profiles:

- `dev`: headed Browser execution by default
- `ci`: headless Browser execution
- `smoke`: `smoke`-tagged tests using the development Browser settings

Environment variables in `variables/config.py` and `variables/api_config.py` continue to override their
documented defaults in normal Robot Framework runs.

RobotCode can apply a profile before running or discovering the project:

```powershell
robotcode --profile ci robot
robotcode --profile smoke robot
robotcode --profile ci discover tests
```

UI configuration is defined in [variables/config.py](variables/config.py):

| Variable | Environment variable | Default |
| --- | --- | --- |
| `BASE_URL` | `BASE_URL` | `https://the-internet.herokuapp.com` |
| `BROWSER` | `BROWSER` | `chromium` |
| `HEADLESS` | `HEADLESS` | `false` |

API configuration is defined in [variables/api_config.py](variables/api_config.py):

| Variable | Environment variable | Default |
| --- | --- | --- |
| `API_BASE_URL` | `API_BASE_URL` | `https://jsonplaceholder.typicode.com` |
| `AUTH_BASE_URL` | `AUTH_BASE_URL` | `https://httpbin.org` |
| `API_TOKEN` | `API_TOKEN` | `test_access_token` |
| `API_TIMEOUT` | `API_TIMEOUT` | `10` seconds |
| `API_MAX_RETRIES` | `API_MAX_RETRIES` | `2` |

PowerShell examples:

```powershell
$env:HEADLESS = "true"
$env:BROWSER = "chromium"
.\.venv\Scripts\python.exe -m robot --outputdir results/browser tests/ui
```

```powershell
$env:API_BASE_URL = "https://jsonplaceholder.typicode.com"
$env:AUTH_BASE_URL = "https://httpbin.org"
$env:API_TOKEN = "test_access_token"
.\.venv\Scripts\python.exe -m robot --outputdir results/api tests/api
```

Browser variables default to visible mode (`HEADLESS=false`). Set `HEADLESS=true` for headless execution.

## Test Coverage

### API Tests

[tests/api/api_tests.robot](tests/api/api_tests.robot) covers:

- Creating posts
- Retrieving existing and missing posts
- Updating and deleting posts
- Filtering posts by user
- Validating responses against [resources/schemas/post.schema.json](resources/schemas/post.schema.json)

[tests/api/api_data_driven_tests.robot](tests/api/api_data_driven_tests.robot) demonstrates template-based
API tests by creating posts from dictionary payloads in [variables/test_data.py](variables/test_data.py).

[tests/api/authentication_tests.robot](tests/api/authentication_tests.robot) covers bearer-token requests with and without a token.

### UI Tests

[tests/ui/login_test.robot](tests/ui/login_test.robot) covers valid login, logout, and invalid login behavior.

[tests/ui/login_data_driven_tests.robot](tests/ui/login_data_driven_tests.robot) tests invalid username and password cases through a test template.

## Project Structure

```text
tests/
  api/                 API and authentication suites
  ui/                  Browser UI suites
resources/
  common/              Shared Browser setup and teardown
  keywords/            Reusable API, authentication, login, and post keywords
  libraries/           Custom Python library for JSON Schema validation
  pages/               Login page locators and page keywords
  schemas/             JSON schemas
variables/             Environment-backed Robot variables
results/               Generated Robot Framework reports
requirements.txt       Python dependencies
```

Reusable keywords are organized by responsibility:

- [resources/common/browser.resource](resources/common/browser.resource): browser setup and teardown
- [resources/pages/login_page.resource](resources/pages/login_page.resource): login page locators and actions
- [resources/keywords/login_keywords.resource](resources/keywords/login_keywords.resource): login workflows and assertions
- [resources/keywords/api_keywords.resource](resources/keywords/api_keywords.resource): generic HTTP request helpers
- [resources/keywords/posts_keywords.resource](resources/keywords/posts_keywords.resource): post-specific API workflows
- [resources/keywords/authentication_keywords.resource](resources/keywords/authentication_keywords.resource): bearer authentication workflows
- [resources/libraries/json_schema.py](resources/libraries/json_schema.py): custom JSON Schema validator

## Reports

Robot Framework generates these files in the selected output directory:

- `report.html`: test execution summary
- `log.html`: detailed keyword and message log
- `output.xml`: machine-readable Robot Framework results

Open a report in a browser, for example:

```powershell
Start-Process .\results\report.html
```

## Failure Diagnostics

UI suites enable Playwright tracing and capture failure screenshots automatically. Failed traces and
screenshots are stored under `results/browser/browser/traces/` and
`results/browser/browser/screenshot/`. Pull-request workflows publish separate API, UI, and Browser
diagnostic artifacts.

## Scheduled Smoke Tests

GitHub Actions runs the `smoke` tag daily at 06:00 UTC and also supports manual dispatch.
Smoke coverage includes the valid UI login and stable public API contract checks.

Pull requests show a concise validation summary for Robocop, dry-run, API tests, and UI tests in the
GitHub Actions job summary. Detailed HTML/XML reports remain available as workflow artifacts.

## License and Security

- [MIT License](LICENSE)
- [Security policy](SECURITY.md)