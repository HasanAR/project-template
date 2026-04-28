# /wrap - End Session

Run this BEFORE ending any session.

## Step 1: Git State

If uncommitted changes:
- Ready? Commit them.
- WIP? Create branch and push:
  ```bash
  git checkout -b wip/$(date +%Y-%m-%d)
  git add . && git commit -m "WIP"
  git push origin wip/$(date +%Y-%m-%d)
  git checkout main
  ```

## Step 2: Update PROJECT_STATUS.md

- Open decisions
- Blockers
- Resume hint

## Step 3: Print Summary

Show what was done, what's next, resume command.
