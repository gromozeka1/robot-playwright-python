---
name: robot-api-testing
description: Develop and maintain RequestsLibrary API tests in this Robot Framework demo. Use for REST sessions, CRUD workflows, authentication, JSON assertions, and JSON Schema validation.
---

# Robot API Testing

## Architecture

Keep responsibilities separated:

- `resources/keywords/api_keywords.resource`: generic HTTP session and request helpers
- `resources/keywords/posts_keywords.resource`: post-specific workflows
- `resources/keywords/authentication_keywords.resource`: authentication workflows
- `resources/libraries/json_schema.py`: JSON Schema validation
- `resources/schemas/`: JSON Schema files
- `variables/api_config.py`: endpoints and test credentials
- `variables/test_data.py`: API payloads
- `tests/api/`: API behavior assertions

Do not place raw URL construction and low-level response handling throughout suites.

## Sessions

Create and delete sessions in suite setup and teardown:

```robot
Suite Setup       Create API Session    jsonplaceholder    ${API_BASE_URL}
Suite Teardown    Delete API Session
```

Use aliases consistently so suites cannot accidentally share or overwrite sessions.

## Assertions

Keep status-code, JSON field, header, response-time, and schema assertions explicit and reusable:

- validate status codes before accessing response fields
- compare JSON values with appropriate Robot Framework keywords
- validate complete schemas for stable response contracts
- assert negative status codes and error behavior, not only success
- use test data variables for expected payload values

## Request Data

Prefer native Robot Framework dictionary and list syntax for request data:

```robot
&{headers} =    VAR    Accept=application/json
&{params} =     VAR    userId=${user_id}
${payload} =    VAR    ${{ {"title": "Demo", "userId": 1} }}
```

Use `variables/test_data.py` for larger or reused payload sets.

## Data-Driven API Tests

The project demonstrates list-index data-driven cases. When expanding this pattern:

- keep payload records consistent
- make test names indicate the scenario
- compare response fields against the selected payload
- add negative and boundary cases separately when behavior differs

## Validation

```powershell
.\.venv\Scripts\python.exe -m robot --dryrun --output NONE --report NONE --log NONE tests/api
.\.venv\Scripts\python.exe -m robot --outputdir results/api tests/api
```

## Change Safety

- Use bounded status codes and expected response types.
- Do not commit real credentials or bearer tokens.
- Preserve public demo endpoint defaults unless the task changes configuration.
- Clean up stateful resources when the external service supports it.
- Avoid timing or order dependencies between test cases.
