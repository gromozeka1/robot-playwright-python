import os
import sys
import xml.etree.ElementTree as ET
from pathlib import Path


def read_robot_counts(path):
    output_path = Path(path)
    if not output_path.exists():
        return {"pass": "-", "fail": "-", "skip": "-"}

    root = ET.parse(output_path).getroot()
    total = root.find("./statistics/total/stat")
    if total is None:
        total = root.find("./statistics/total")
    if total is not None:
        return {
            "pass": total.get("pass", "-"),
            "fail": total.get("fail", "-"),
            "skip": total.get("skip", "0"),
        }

    return {"pass": "-", "fail": "-", "skip": "-"}


def outcome(label, value):
    if value in ("success", "passed"):
        return "Passed"
    if value in ("failure", "failed"):
        return "Failed"
    if value in ("cancelled", "skipped"):
        return "Skipped"
    return value or "Unknown"


api = read_robot_counts("results/api/output.xml")
ui = read_robot_counts("results/browser/output.xml")

checks = [
    ("Robocop", outcome("Robocop", os.getenv("ROBOCOP_OUTCOME"))),
    ("Dry-run", outcome("Dry-run", os.getenv("DRYRUN_OUTCOME"))),
    (
        "API tests",
        f"{api['pass']} passed, {api['fail']} failed, {api['skip']} skipped",
    ),
    (
        "UI tests",
        f"{ui['pass']} passed, {ui['fail']} failed, {ui['skip']} skipped",
    ),
]

summary_path = os.getenv("GITHUB_STEP_SUMMARY")
if not summary_path:
    print("Pull request validation summary")
    for name, result in checks:
        print(f"{name}: {result}")
    sys.exit(0)

with open(summary_path, "a", encoding="utf-8") as summary:
    summary.write("## Robot Framework pull-request summary\n\n")
    summary.write("| Check | Result |\n")
    summary.write("| --- | --- |\n")
    for name, result in checks:
        summary.write(f"| {name} | {result} |\n")
