#!/bin/bash
# Publish Blackspire to https://blackspirecastle.com
# Usage (in Terminal, inside this folder):  ./publish.sh
#
# Claude uploads new versions to the "updates" branch. The live site is
# built from "main", so nothing goes live until you run this script.
set -e
cd "$(dirname "$0")"

git checkout -q main
echo "Getting the latest changes from GitHub..."
git pull -q --rebase --autostash origin main

if git ls-remote --exit-code --heads origin updates >/dev/null 2>&1; then
  git fetch -q origin updates
  if [ -n "$(git log main..origin/updates --oneline)" ]; then
    echo "New changes from Claude:"
    git log main..origin/updates --pretty='  - %s'
    git merge -q --no-edit origin/updates
  fi
fi

if [ -n "$(git status --porcelain)" ]; then
  echo "Saving your own local edits..."
  git add -A
  git commit -qm "Update game ($(date '+%Y-%m-%d %H:%M'))"
fi

if [ -z "$(git log origin/main..main --oneline)" ]; then
  echo "Nothing new to publish. The site is up to date."
  exit 0
fi

echo "Publishing..."
git push -q origin main

echo ""
echo "Done! The site updates in about a minute:"
echo "  https://blackspirecastle.com"
