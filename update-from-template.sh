#!/bin/bash
TEMPLATE_REPO="https://raw.githubusercontent.com/HasanAR/project-template/main"

echo "Updating commands from template..."
mkdir -p .claude/commands

curl -sL "$TEMPLATE_REPO/.claude/commands/prime.md" -o .claude/commands/prime.md
curl -sL "$TEMPLATE_REPO/.claude/commands/plan.md" -o .claude/commands/plan.md
curl -sL "$TEMPLATE_REPO/.claude/commands/execute.md" -o .claude/commands/execute.md
curl -sL "$TEMPLATE_REPO/.claude/commands/evolve.md" -o .claude/commands/evolve.md
curl -sL "$TEMPLATE_REPO/.claude/commands/wrap.md" -o .claude/commands/wrap.md

echo "✅ Updated commands"
