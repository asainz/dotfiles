#!/bin/sh

REPO_PATH="$(cd "$(dirname "$0")/.." && pwd)"
MARKETPLACE_PATH="$REPO_PATH/configs/claude-plugins"

if ! command -v claude >/dev/null 2>&1; then
  echo "⚠️ Skipping Claude plugins because the claude CLI is not installed" >&2
  exit 0
fi

echo "==> 🎨 Installing Claude plugins"

claude plugin marketplace add "$MARKETPLACE_PATH"
claude plugin install app-theme@dotfiles
