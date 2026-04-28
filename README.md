# Project Template

Hasan's standard project template for Claude Code development.

## Quick Start

### New Project
```bash
git clone https://github.com/HasanAR/project-template.git [project-name]
cd [project-name]
rm -rf .git
git init
./setup.sh
claude
/prime
```

### Existing Project
```bash
cd [project-folder]
claude
/prime
```

## Structure

```
├── CLAUDE.md              # Project config (fill 5 placeholders)
├── PROJECT_STATUS.md      # Session recovery (updated by /wrap)
├── RUNBOOK.md             # Deploy & client handoff
├── .claude/
│   ├── commands/
│   │   ├── prime.md      # Start/resume session
│   │   ├── plan.md       # Create execution plan
│   │   ├── execute.md    # Build from plan
│   │   ├── evolve.md     # Fix issues
│   │   └── wrap.md       # End session
│   └── reference/
│       └── MALAYSIA_DEV.md   # Billplz, FPX, PDPA patterns
├── .githooks/
│   └── pre-commit        # Secrets check, lint
├── .env.example          # Environment template
├── .gitignore
├── setup.sh              # Initial setup
└── update-from-template.sh   # Get latest commands
```

## Commands

| Command | Purpose |
|---------|---------|
| `/prime` | Start here. Loads context, detects new/existing. |
| `/plan` | Create structured execution plan. |
| `/execute` | Build from plan, TDD style. |
| `/evolve` | Debug issues, improve system. |
| `/wrap` | End session, update PROJECT_STATUS.md. |

## Workflow

```
/prime → /plan → /execute → /wrap
             ↓
       (if issues)
             ↓
         /evolve
```

## Resources

- [21st.dev](https://21st.dev) - UI components
- [Motion.dev](https://motion.dev) - Animations
