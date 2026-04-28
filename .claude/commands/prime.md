# /prime - Start or Resume Session

Detect project state and guide accordingly.

## If CLAUDE.md does NOT exist → NEW PROJECT

Say: "New project detected. Let's set it up."

Ask:
1. What are you building?
2. Who is it for?
3. Project type: Beautiful Website / System / Both?
4. Security level: Standard or High (payments, auth)?
5. Any deadline?

Then fill CLAUDE.md and initialize git.

## If CLAUDE.md EXISTS → EXISTING PROJECT

Read:
1. CLAUDE.md
2. PROJECT_STATUS.md
3. git log --oneline -5

Summarize:
- Recent commits
- Open decisions
- Blockers
- Resume hint

Ask: Continue / New direction / Fix something?
