#!/bin/bash
# Publish Blackspire to https://blackspirecastle.com
# Usage (in Terminal, inside this folder):  ./publish.sh
set -e
cd "$(dirname "$0")"

echo "Getting the latest changes from GitHub..."
git pull --rebase --autostash

if [ -n "$(git status --porcelain)" ]; then
  echo "Saving your local changes..."
  git add -A
  git commit -m "Update game ($(date '+%Y-%m-%d %H:%M'))"
fi

echo "Sending to GitHub..."
git push

echo ""
echo "Done! The site updates in about a minute:"
echo "  https://blackspirecastle.com"
