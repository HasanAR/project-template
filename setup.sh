#!/bin/bash
echo "Setting up project..."

git config core.hooksPath .githooks
chmod +x .githooks/* 2>/dev/null
echo "✅ Git hooks enabled"

if [ -f ".env.example" ] && [ ! -f ".env" ]; then
    cp .env.example .env
    echo "✅ Created .env from .env.example"
fi

echo ""
echo "Setup complete! Next: claude → /prime"
