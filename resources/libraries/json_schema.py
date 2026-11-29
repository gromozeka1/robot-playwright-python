import json
from jsonschema import validate


def validate_json_schema(response_json, schema_path):
    with open(schema_path, encoding="utf-8") as schema_file:
        schema = json.load(schema_file)

    validate(
        instance=response_json,
        schema=schema
    )
