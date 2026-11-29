---
name: robot-framework-workflow
description: Operate this Robot Framework repository safely. Use for discovering suites and tags, linting, dry-running, executing tests, and interpreting Robot Framework results.
---

# Robot Framework Workflow

## Environment

- Run commands from the repository root.
- Use `.\.venv\Scripts\python.exe` for Robot Framework and Robocop.
- Use `robot.toml` and the selected RobotCode profile instead of inventing configuration.
- Prefer RobotCode discovery and RobotCode results for Robot Framework metadata and finished runs.

## Discovery

Use RobotCode rather than reading or grepping `.robot` files to determine effective suites, tests, tasks, and tags:

```powershell
robotcode discover all
robotcode discover tests
robotcode discover tags --tests
robotcode --profile ci discover tests
```

When the project environment does not have RobotCode installed, use Robot Framework directly through the project virtual environment.

## Validation

After changing `.robot`, `.resource`, Python variables, or custom libraries:

```powershell
.\.venv\Scripts\python.exe -m robocop check tests resources
.\.venv\Scripts\python.exe -m robot --dryrun --output NONE --report NONE --log NONE tests
```

Fix import, undefined keyword, wrong argument, and variable-resolution errors before executing the suite.

## Execution

Run a suite directory or profile:

```powershell
.\.venv\Scripts\python.exe -m robot --outputdir results tests
.\.venv\Scripts\python.exe -m robot --outputdir results/api tests/api
.\.venv\Scripts\python.exe -m robot --outputdir results/browser tests/ui
```

Filter with Robot Framework tag semantics:

```powershell
.\.venv\Scripts\python.exe -m robot --include smoke --outputdir results/smoke tests
.\.venv\Scripts\python.exe -m robot --include api --outputdir results/api tests
.\.venv\Scripts\python.exe -m robot --include negative --outputdir results/negative tests
```

To run one test in its real suite context, first obtain its longname with discovery and run it using `-bl`. Do not run a single `.robot` file when suite setup or suite variables may matter.

## Results

For a finished run, report headline counts first and use RobotCode result commands or the generated HTML reports:

- `report.html` for the summary
- `log.html` for keyword and failure details
- `output.xml` for machine-readable results

Do not read raw `output.xml` into chat for normal result triage.

## Change Safety

- Preserve suite setup and teardown behavior.
- Add or update documentation with suite, test, resource, and keyword changes.
- Keep test data and configuration environment-backed.
- Remove only generated artifacts; never delete virtual environments or source directories.
