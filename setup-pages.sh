#!/bin/bash
TOKEN=$(cat ~/.git-credentials | sed 's|https://jdb-swissknife:||' | sed 's|@github.com||')
REPO="jdb-swissknife/mindvault-apply"

# Enable GitHub Pages
curl -s -X POST \
  -H "Authorization: token $TOKEN" \
  -H "Accept: application/vnd.github+json" \
  -H "Content-Type: application/json" \
  "https://api.github.com/repos/$REPO/pages" \
  -d '{"source":{"branch":"main","path":"/"}}'

echo ""
echo "---"

# Check pages status
curl -s \
  -H "Authorization: token $TOKEN" \
  -H "Accept: application/vnd.github+json" \
  "https://api.github.com/repos/$REPO/pages"
