---
name: github-pr-workflow
description: Use GitHub CLI to publish agent-neutral repository changes through branches, pull requests, required checks, auto-merge, and a clean main branch.
---

# GitHub PR Workflow

## Branch and Commit

Use a feature branch; never publish source edits directly to `main`.

```powershell
git switch -c <area>/<short-name>
git add <specific-files>
git diff --cached --stat
git diff --cached --name-status
git -c user.name="gromozeka1" -c user.email="gromozeka1@users.noreply.github.com" commit -m "<clear title>" -m "Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>"
git push -u origin <branch>
```

## Pull Request

```powershell
gh pr create --base main --head <branch> --title "<title>" --body "<summary and validation>"
gh pr checks <number> --watch --interval 30
gh pr merge <number> --squash --auto --delete-branch
```

## Completion

After checks pass and the PR is merged:

```powershell
git switch main
git pull --ff-only
git branch -D <branch> 2>$null
git --no-pager status --short --branch
```

Before publication, check `.gitignore`, staged names, and secret-like patterns.
