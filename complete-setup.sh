#!/bin/bash
# Hackathon Setup Completion Script
# Run this script to complete the git setup

set -e  # Exit on any error

cd /Users/imranlatif/Sites/hackathon-jan-2026

echo "=== Step 1: Initialize workspace git repo ==="
git init

echo "=== Step 2: Add Swift submodule ==="
git submodule add https://github.com/ombori-hackathon/team-bellard-macos.git apps/macos-client

echo "=== Step 3: Push Python project and convert to submodule ==="
cd services/api

# Remove any existing .git if present
rm -rf .git

git init
git add .
git commit -m "Initial FastAPI backend setup"
git branch -M main
git remote add origin https://github.com/ombori-hackathon/team-bellard-api.git
git push -u origin main

cd ../..

# Remove folder and add as submodule
rm -rf services/api
git submodule add https://github.com/ombori-hackathon/team-bellard-api.git services/api

echo "=== Step 4: Create .gitignore for workspace ==="
cat > .gitignore << 'EOF'
.DS_Store
.env
*.log
EOF

echo "=== Step 5: Push workspace to GitHub ==="
git add .
git commit -m "Initial workspace setup with submodules"
git branch -M main
git remote add origin https://github.com/ombori-hackathon/team-bellard-ws.git
git push -u origin main

echo "=== Step 6: Verify submodules ==="
git submodule status

echo "=== Step 7: Start database ==="
docker compose up -d
sleep 5
docker compose ps

echo ""
echo "============================================"
echo "Setup complete! Your workspace is ready."
echo ""
echo "Next steps:"
echo "  1. Start API:    cd services/api && uv run fastapi dev"
echo "  2. Run Swift:    cd apps/macos-client && swift run TeamBellardClient"
echo "  3. Restart Claude Code to load the new configuration"
echo "  4. Use /feature to start building!"
echo "============================================"
