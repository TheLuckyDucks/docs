---
name: verify
description: "Proves a change to the pages or the tooling works, headless, from a fresh clone or this tree: the install, scripts/check.sh, the changed part exercised, one input that has to fail, and the output shown. Use before saying a change works, in a remote session or locally, and when asked to prove a fix."
---

# Verifying a change

There is no build, no server and no test data here. What can be proved
mechanically is the structure `npm run check` reads, the other gates of
`scripts/check.sh`, and a script's own output. A figure is never proved this
way: that is the `check-claim` skill. Every command below is light, so none
waits for the owner's word, except where it says so.

## From a fresh clone (CI, a remote session)

```bash
git clone <this repository's origin> docs && cd docs
bash scripts/check.sh
```

It needs only node and npm on the path: it runs `npm ci` when `node_modules`
is absent, prints `PASS` or `FAIL` per gate with a failing gate's output, and
exits non-zero when any gate failed. The Stop hook runs the same script in a
remote session.

## On this host

Through WSL (`CLAUDE.md`, "This host"):

```bash
wsl -d Ubuntu -- bash -lc 'bash /mnt/WORK/DeFi/TheLuckyDucksDocs/scripts/check.sh'
```

The script sources nvm itself when node is not on the path.

## Exercise the changed part

- A page: `npm run check` covers its front matter, blocks, links, anchors and
  images. Then read the changed span as the page renders it, and for a
  reworded heading grep its old anchor across `docs/`: no hit may remain.
- A moved page: its redirect in `.gitbook.yaml`, and a grep for the old
  filename across `docs/` and `.claude/` with no hit.
- `scripts/check-pages.mjs` or `scripts/check.sh`: the failing input below,
  then a clean run on the tree.
- `scripts/sync-assets.mjs`: `npm run assets` without `--prune`, which only
  builds missing placeholders and lists orphans.
- `scripts/capture-shots.mjs`: `npm run capture -- --list`. A real capture
  drives the owner's Chrome on the live site, and `npm run badges` overwrites
  assets from the product repository: ask before either.

## One input that has to fail

On a copy, never on the tree, since an unpushed edit to a page races the web
editor. The lines have variables, so they go in a script file run as
`wsl -d Ubuntu -- bash -lc 'bash /mnt/WORK/<path>/<script>.sh'`:

```bash
. "$HOME/.nvm/nvm.sh" >/dev/null 2>&1
command -v node >/dev/null || nvm use --silent node >/dev/null
repo=/mnt/WORK/DeFi/TheLuckyDucksDocs
copy=$(mktemp -d)
cp -r "$repo/docs" "$repo/.gitbook" "$repo/.gitbook.yaml" "$copy/"
mkdir -p "$copy/.claude/docs" && cp "$repo/.claude/docs/screenshots.md" "$copy/.claude/docs/"
printf '\n[A broken link](no-such-page.md)\n' >> "$copy/docs/help/faq.md"
(cd "$copy" && node "$repo/scripts/check-pages.mjs"; echo "exit=$?")
rm -rf "$copy"
```

It has to print a finding under `docs/help/faq.md`, a last line of
`<n> problem(s) across <m> pages` and `exit=1`. Swap the appended line for the
case the change is about (a front matter value with `: `, a figure with no
`alt`, an unbalanced block). A checker that passes it has lost the check.

## Show it

Paste the verdict lines: `scripts/check.sh`'s summary, or `npm run check`'s
last line, and the failing run's finding and exit code. A gate not seen to
pass is reported as not run.
