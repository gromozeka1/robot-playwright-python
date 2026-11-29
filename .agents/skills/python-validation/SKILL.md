---
name: python-validation
description: Validate Python changes in this project using the configured virtual environment, Pylance facts, syntax checks, imports, and focused snippets.
---

# Python Validation

Use this skill for changes to Python variables, custom libraries, or test support code.

## Environment

Always use the project virtual environment:

```powershell
.\.venv\Scripts\python.exe
```

Do not use isolated runners or the global interpreter for project-specific imports.

## Validation Sequence

1. Verify syntax:

```powershell
.\.venv\Scripts\python.exe -m compileall -q variables resources/libraries
```

2. Check the project linter and Robot suite resolver:

```powershell
.\.venv\Scripts\python.exe -m robocop check tests resources
.\.venv\Scripts\python.exe -m robot --dryrun --output NONE --report NONE --log NONE tests
```

3. For a narrow value or import check, use Pylance or a small snippet in the selected workspace interpreter.

## Change Safety

- Prefer existing project conventions and environment variables.
- Do not guess types or runtime values; inspect diagnostics and actual imports.
- Keep test credentials as demo data, never real secrets.
- Keep custom library functions small and unit behavior explicit.
- Add focused Robot tests for behavior exposed through keywords or libraries.
