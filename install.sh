#!/bin/bash
# Install git-sensitive-guard into the current git repository.
# Run from your project root: bash install.sh

set -e

REPO_ROOT=$(git rev-parse --show-toplevel 2>/dev/null)
if [ -z "$REPO_ROOT" ]; then
    echo "ERROR: Not inside a git repository."
    exit 1
fi

# Copy pre-commit hook
cp "$(dirname "$0")/pre-commit" "$REPO_ROOT/.git/hooks/pre-commit"
chmod +x "$REPO_ROOT/.git/hooks/pre-commit"
echo "Installed pre-commit hook to .git/hooks/pre-commit"

# Create patterns file from example if it doesn't exist
if [ ! -f "$REPO_ROOT/.sensitive-patterns" ]; then
    cp "$(dirname "$0")/sensitive-patterns.example" "$REPO_ROOT/.sensitive-patterns"
    echo "Created .sensitive-patterns from example — edit it with your patterns"
else
    echo ".sensitive-patterns already exists — skipping"
fi

# Add to .gitignore if not already there
if ! grep -qF ".sensitive-patterns" "$REPO_ROOT/.gitignore" 2>/dev/null; then
    echo ".sensitive-patterns" >> "$REPO_ROOT/.gitignore"
    echo "Added .sensitive-patterns to .gitignore"
else
    echo ".sensitive-patterns already in .gitignore"
fi

echo ""
echo "Done. Edit .sensitive-patterns with your patterns, then try a commit."
