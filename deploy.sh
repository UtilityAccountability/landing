#!/usr/bin/env bash
#
# Deploy the static site to GitHub Pages by force-pushing the site files
# to the `gh-pages` branch of the `origin` remote.
#
# Requirements:
#   - This directory is inside a git repo with an `origin` remote on GitHub.
#   - GitHub Pages is configured (Settings → Pages → Source: gh-pages / root).
#
# Usage: ./deploy.sh

set -euo pipefail

BRANCH="gh-pages"
CUSTOM_DOMAIN="utilityaccountability.org"

SITE_FILES=(
    index.html
    styles.css
    script.js
    robots.txt
    sitemap.xml
    llms.txt
)

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
cd "$SCRIPT_DIR"

if ! git rev-parse --git-dir > /dev/null 2>&1; then
    echo "Error: not in a git repository. Run 'git init' and configure 'origin' first." >&2
    exit 1
fi

REMOTE_URL=$(git config --get remote.origin.url || true)
if [ -z "$REMOTE_URL" ]; then
    echo "Error: no 'origin' remote configured. Add one with: git remote add origin <url>" >&2
    exit 1
fi

for f in "${SITE_FILES[@]}"; do
    if [ ! -f "$f" ]; then
        echo "Error: missing required file '$f'" >&2
        exit 1
    fi
done

echo "Deploying to $REMOTE_URL ($BRANCH)..."

TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

for f in "${SITE_FILES[@]}"; do
    cp "$f" "$TMP_DIR/"
done

# Disable Jekyll processing so files starting with _ are served as-is.
touch "$TMP_DIR/.nojekyll"

# Add CNAME file for custom domain.
if [ -n "$CUSTOM_DOMAIN" ]; then
    echo "$CUSTOM_DOMAIN" > "$TMP_DIR/CNAME"
fi

cd "$TMP_DIR"
git init -q -b "$BRANCH"
git add .
git -c user.email="deploy@utilityaccountability.org" \
    -c user.name="Deploy Bot" \
    commit -q -m "Deploy $(date -u +'%Y-%m-%dT%H:%M:%SZ')"
git remote add origin "$REMOTE_URL"
git push -q --force origin "$BRANCH"

echo "Deployed."
echo
echo "First-time setup: in your GitHub repo, go to Settings → Pages and set:"
echo "  Source: Deploy from a branch"
echo "  Branch: $BRANCH / (root)"
if [ -n "$CUSTOM_DOMAIN" ]; then
    echo "  Custom domain: $CUSTOM_DOMAIN"
fi
