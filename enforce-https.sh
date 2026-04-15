#!/bin/bash
TOKEN=$(cat ~/.git-credentials | sed 's|https://jdb-swissknife:||' | sed 's|@github.com||')
REPO="jdb-swissknife/mindvault-apply"

# Enforce HTTPS
curl -s -X PUT \
  -H "Authorization: token $TOKEN" \
  -H "Accept: application/vnd.github+json" \
  -H "Content-Type: application/json" \
  "https://api.github.com/repos/$REPO/pages" \
  -d '{"https_enforced":true}'
