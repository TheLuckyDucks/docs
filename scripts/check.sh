#!/usr/bin/env bash
# The fast gates of the player docs, for CI, the remote Stop hook and a
# session closing a tooling change. Runs from a fresh clone on Ubuntu with
# only node and npm assumed: it runs `npm ci` when node_modules is absent.
#
# Gates, each line: name: what it fails on.
#   pages: `npm run check` (front matter, blocks, links, anchors, images and
#          their pairs, SUMMARY.md, .gitbook.yaml, the shot list, a dash in a
#          page)
#   lf:    a text file holding a carriage return
#   words: "Twitter" or "tweet" in a page, where the site says X and post
#   nvm:   a pinned Node version directory in the tooling
#
# Left out, and why:
#   npm run format:check  GitBook writes pages back in its own markdown, and a
#                         formatting-only diff from it is not damage
#   npm run assets        needs ffmpeg and writes placeholders
#   npm run capture       drives the owner's Chrome on the live site
#   npm run badges        reads the product repository and writes assets
#
# Usage: bash scripts/check.sh   (from anywhere; on a Windows host, in WSL)
# Prints PASS or FAIL per gate, a failing gate's output, and exits 1 when any
# gate failed.

set -u
cd "$(dirname "$0")/.." || exit 1

# nvm does not initialise under `bash -lc`; when its default names a version
# that is gone, `nvm use node` takes the newest installed one instead.
if ! command -v node >/dev/null 2>&1 && [ -s "$HOME/.nvm/nvm.sh" ]; then
  . "$HOME/.nvm/nvm.sh" >/dev/null 2>&1
  command -v node >/dev/null 2>&1 || nvm use --silent node >/dev/null 2>&1
fi
command -v node >/dev/null 2>&1 || { echo "FAIL setup: node is not on the path"; exit 1; }

if [ ! -d node_modules ]; then
  npm ci --no-audit --no-fund >/dev/null 2>&1 || { echo "FAIL setup: npm ci"; exit 1; }
fi

failed=""
gate() {
  local name=$1
  shift
  local out
  if out=$("$@" 2>&1); then
    echo "PASS $name"
  else
    echo "FAIL $name"
    printf '%s\n' "$out" | sed 's/^/    /'
    failed="$failed $name"
  fi
}

lf() {
  local hits
  hits=$(grep -rlI $'\r' --exclude-dir=.git --exclude-dir=node_modules . || true)
  [ -z "$hits" ] || { printf 'CRLF, convert \\r\\n to \\n only:\n%s\n' "$hits"; return 1; }
}

words() {
  local hits
  hits=$(grep -rniwE 'twitter|tweets?|tweeted|tweeting' --include='*.md' docs || true)
  [ -z "$hits" ] || { printf 'the network is X and its posts are posts:\n%s\n' "$hits"; return 1; }
}

nvm_pin() {
  # The bracket keeps this line from matching itself.
  local hits
  hits=$(grep -rn '\.nvm/version[s]/' scripts package.json .github 2>/dev/null || true)
  [ -z "$hits" ] || { printf 'source nvm instead of naming a version directory:\n%s\n' "$hits"; return 1; }
}

gate pages npm run --silent check
gate lf lf
gate words words
gate nvm nvm_pin

if [ -n "$failed" ]; then
  echo "failed:$failed"
  exit 1
fi
echo "all gates passed"
