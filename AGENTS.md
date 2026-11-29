# Agent Instructions

## Project Overview

This is a Windows-oriented Robot Framework test project for:

- Browser UI tests using the Browser library
- REST API tests using RequestsLibrary
- JSON Schema validation using the custom `Json Schema` library

Run commands from the repository root.

## Repository Layout

- `tests/api/` - API and authentication suites
- `tests/ui/` - Browser UI suites
- `resources/common/` - shared browser setup and teardown
- `resources/pages/` - page locators and page-level keywords
- `resources/keywords/` - reusable application and API keywords
- `resources/libraries/` - custom Python libraries
- `resources/schemas/` - JSON Schema files
- `variables/` - environment-backed Python variables
- `results/` - generated Robot Framework reports

## Environment

Use the project virtual environment:

```powershell
.\.venv\Scripts\python.exe
```

The dependencies are listed in `requirements.txt`. Do not switch to a global or isolated Python environment for project commands.

Browser binaries may need initialization:

```powershell
.\.venv\Scripts\python.exe -m Browser.entry.init
```

## Robot Framework Conventions

- Reuse keywords and resources instead of duplicating steps.
- Keep page locators in `resources/pages/`.
- Keep browser lifecycle behavior in `resources/common/`.
- Keep API request helpers in `resources/keywords/api_keywords.resource`.
- Keep test data in `variables/test_data.py` or relevant suite variables.
- Use environment variables for endpoints, credentials, browser, and headless settings.
- Do not commit live credentials or secrets. The bearer token in `variables/api_config.py` is test data.
- Use clear Robot Framework tags such as `api`, `authentication`, `crud`, `smoke`, `regression`, `negative`, and `schema`.
- Preserve Robot Framework 2-space or 4-space table alignment used by neighboring files.

When working with Robot Framework suites or keyword documentation, prefer RobotCode in the project environment. Do not reconstruct or grep suites when RobotCode discovery or documentation commands are available.

Repository-local skills in `.agents/skills/` provide focused workflows:

- `robot-framework-workflow`: discovery, linting, execution, and result handling
- `robot-ui-testing`: Browser library architecture and UI test authoring
- `robot-api-testing`: RequestsLibrary architecture and API test authoring
- `playwright-cli`: interactive Browser exploration, tracing, snapshots, and artifact capture
- `python-validation`: project virtual-environment and Pylance-grounded Python validation
- `github-pr-workflow`: branch, pull-request, required-check, merge, and sync workflows

## Validation

After changing `.robot`, `.resource`, or Python support files, run the narrowest relevant validation.

Validate that all suites resolve without executing keywords:

```powershell
.\.venv\Scripts\python.exe -m robot --dryrun --output NONE --report NONE --log NONE tests
```

Run API suites:

```powershell
.\.venv\Scripts\python.exe -m robot --outputdir results/api tests/api
```

Run UI suites:

```powershell
.\.venv\Scripts\python.exe -m robot --outputdir results/browser tests/ui
```

Run the complete suite:

```powershell
.\.venv\Scripts\python.exe -m robot --outputdir results tests
```

UI tests require `HEADLESS=true` for unattended runs. Set it only for the command process:

```powershell
$env:HEADLESS = "true"
```

## Test Outputs

Robot Framework outputs are generated under `results/` and may include:

- `report.html`
- `log.html`
- `output.xml`
- `playwright-log.txt`

Do not treat generated result files as source. Avoid editing or replacing them unless the task explicitly asks for result updates.

## Change Safety

- Make the smallest change that satisfies the request.
- Keep existing public keywords and test names stable unless the task requires renaming.
- Preserve suite setup and teardown behavior.
- Update `README.md` when setup, commands, environment variables, or project structure change.
- For UI changes, verify locators against the target page and prefer stable locators such as IDs or roles.
- For API changes, validate status codes, payload fields, and JSON Schema behavior.
