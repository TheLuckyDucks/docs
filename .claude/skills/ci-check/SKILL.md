---
name: ci-check
description: "Reads the GitHub check of a pushed commit with gh, finds the gate of scripts/check.sh that failed, reproduces it on this host and fixes it, and says how to install gh where it is missing. Use when the owner reports a red check, pastes a CI log, asks whether the last push or a GitBook edit passed, or before saying a fix reached CI."
---

# The CI check

**One workflow, `.github/workflows/check.yml`, runs `bash scripts/check.sh`
on every push to `main` and every pull request**, GitBook's own
`GITBOOK-<n>: No subject` commits included, on a fresh Ubuntu runner with
Node `lts/*`. On a fresh clone the script runs `npm ci` first. It prints
`PASS <gate>` or `FAIL <gate>` per gate, a failing gate's output indented
under it, and a last line of `failed: <gates>` or `all gates passed`.

Each line: gate: what it fails on.

- `setup`: node missing, or `npm ci` failing, which on CI means
  `package-lock.json` disagrees with `package.json`
- `pages`: `npm run check`, whose findings name their page
- `lf`: a text file holding a carriage return
- `words`: "Twitter" or "tweet" in a page
- `nvm`: a pinned Node version directory in the tooling

Every gate is light (`.claude/rules/closing-a-batch.md`), so reading a run
and reproducing it here waits for no one's word, except the install below.

## Reading a run with gh

`gh` is installed in WSL and signed in to one account. The remote is an SSH
alias (`git@github-<alias>:<owner>/<repo>.git`), a host gh does not know as
GitHub, so gh cannot work the repository out from the working copy: every
call runs from `/tmp` with the repository named by `-R`, read from the
remote in Git Bash first. From the repository root in Git Bash:

```bash
repo=$(git remote get-url origin | sed -E 's#\.git$##; s#^.*[:/]([^/:]+/[^/:]+)$#\1#')
wsl -d Ubuntu -- bash -lc "cd /tmp && gh run list -R $repo --limit 5"
```

`$repo` is expanded by Git Bash before WSL sees the string, so it arrives as
a literal (`CLAUDE.md`, "This host").

- **The last runs**: the line above. Each line gives the status, the
  conclusion, the commit's title, the workflow, the branch, the event and the
  run's id. A title of `GITBOOK-<n>` is an edit made in the web editor.
- **No access**: an error naming the repository, or `HTTP 404`, means the
  signed-in account cannot see it. The owner signs in to an account that
  can, or adds one with `gh auth login`; until then the owner pastes the log
  and it is read with the same grep.
- **Why one failed**, the lines that decide it and never the whole log:

  ```bash
  wsl -d Ubuntu -- bash -lc "cd /tmp && gh run view <id> -R $repo --log-failed" | grep -E 'FAIL|problem|failed:|Error|ERR!' | cut -c1-240 | tail -30
  ```

- **Which commit a run checked**:
  `gh run view <id> -R $repo --json headSha,displayTitle`, run the same way.

## Reproduce the gate that failed

On the current tree, every gate at once, since together they take seconds:

```bash
wsl -d Ubuntu -- bash -lc 'bash /mnt/WORK/DeFi/TheLuckyDucksDocs/scripts/check.sh'
```

**Check first whether the working copy already fixes it.** The run checked
the commit it names, and the tree here may be ahead, or behind a GitBook
edit the owner has not pulled. To run the gates on that commit, extract it
into the shared scratch folder in Git Bash, lend it this tree's
`node_modules` through a link so `check.sh` skips `npm ci`, run it, then
delete the folder. Nothing touches the index, and deleting the link leaves
`node_modules` in place. With the commit's short sha written in each line:

```bash
mkdir -p /d/WORK/.claude-tmp/ci-<sha> && git archive <sha> | tar -x -C /d/WORK/.claude-tmp/ci-<sha>
wsl -d Ubuntu -- bash -lc 'ln -s /mnt/WORK/DeFi/TheLuckyDucksDocs/node_modules /mnt/WORK/.claude-tmp/ci-<sha>/node_modules && bash /mnt/WORK/.claude-tmp/ci-<sha>/scripts/check.sh'
rm -rf /d/WORK/.claude-tmp/ci-<sha>
```

Expected differences from CI, each line: what differs: why it is harmless.

- The Node version: CI takes `lts/*`, this host whatever nvm's default
  names. The checker uses no version-specific API, so a gate that differs
  only here is a lead to report, not a fix.
- `lf` on the tree: `.gitattributes` pins LF over `core.autocrlf=true`, so
  the tree and the commit agree. A CR the archive shows and the tree does not
  is already fixed here and waits for the owner's commit.

A `setup` failure on `npm ci` is reproduced only by an install, which
downloads the dependencies: ask before running `npm ci` in the extracted
copy, without the link.

## Fix it, and stop at the push

A red check is the session's to fix, whoever made it red. Fix it by the
smallest span (`CLAUDE.md`, "Publishing, and what a session never does"):
a red run on a `GITBOOK-<n>` commit is a page someone edited in the web
editor, so the owner pulls before the fix and the fix is that line, not the
page. Then run `scripts/check.sh` again here and hand over. The owner commits
and pushes (`.claude/rules/git.md`), and pushing publishes the site. Once
they have pushed, `gh run list` says whether the new run is green.

**A session never reruns, cancels or approves a run, and never merges or
pushes**: `gh run rerun`, `gh run cancel` and `gh pr merge` write to GitHub,
and they are the owner's to type.

## Where gh is missing

On Ubuntu in WSL, from GitHub's own apt repository:

```bash
(type -p wget >/dev/null || (sudo apt update && sudo apt install wget -y)) \
&& sudo mkdir -p -m 755 /etc/apt/keyrings \
&& out=$(mktemp) && wget -nv -O"$out" https://cli.github.com/packages/githubcli-archive-keyring.gpg \
&& cat "$out" | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg > /dev/null \
&& sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg \
&& echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null \
&& sudo apt update && sudo apt install gh -y
```

It holds variables and asks for a password, so the owner types it in a WSL
terminal. Then the owner signs in, once, in WSL: `gh auth login`. It asks for
a browser, so a session never runs it. `gh auth status` says whether it is
signed in, and to which account. A session without `gh` reads a log the
owner pastes, with the same grep.
