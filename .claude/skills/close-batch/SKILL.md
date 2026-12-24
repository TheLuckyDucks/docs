---
name: close-batch
description: "Closes a batch of page or tooling edits once the requests have stopped: the convention scan, the format pass over the touched files, npm run check until it reads no problems, then the hand-over report. Use when the edits of a batch are done, before handing the tree to the owner."
---

# Closing a batch

When and why, and the order, are `.claude/rules/closing-a-batch.md`. Every
command runs from the repository root; the npm ones through WSL, in the form
`CLAUDE.md`, "This host", gives.

## 1. The convention scan

It looks for what neither prettier nor the checker decides. Perl runs on the
Windows host, so this needs no WSL:

```bash
perl -ne 'print "$ARGV:$.: $_" if /\xE2\x80\x94|\xE2\x80\x93|\S - \S|[Tt]witter|[Tt]weet|\r/; close ARGV if eof' <the files the batch touched>
```

Each line: a hit on: what it means.

- An em dash or an en dash: repunctuate (`CLAUDE.md`). The checker fails on
  either in a page as well.
- A hyphen with a space each side: a dash in disguise, unless it is a minus
  sign in arithmetic.
- The words Twitter or tweet: "X" and "post", unless the line is the rule that
  forbids them. `scripts/check.sh` fails on either in a page.
- A carriage return: a CRLF file. Convert it to LF, nothing else.

A hit is read and fixed by hand, and only that file is scanned again.

## 2. The format pass

Name the files the batch touched, as literal words:

```bash
wsl -d Ubuntu -- bash -lc '. "$HOME/.nvm/nvm.sh"; cd /mnt/WORK/DeFi/TheLuckyDucksDocs && npx prettier --write docs/races/race-modes.md docs/help/faq.md'
```

`--check` is for asking, `--write` is for fixing. A `--check` that names files
outside the batch reports state that was already there, and is not the
batch's to clean up.

## 3. The check

```bash
wsl -d Ubuntu -- bash -lc '. "$HOME/.nvm/nvm.sh"; cd /mnt/WORK/DeFi/TheLuckyDucksDocs && npm run check'
```

Its last line is the verdict, and each finding above it names its file. Fix
what it names and run it again until the last line reads `no problems`. After
a change to the tooling or to `.claude/`, run `bash scripts/check.sh` the same
way instead: it holds `npm run check` and the gates CI runs beside it.

## 4. The hand-over

The tree, uncommitted, and a report the owner can review before running git:

- what changed, page by page, and why;
- which pages describe behaviour mainnet does not have yet, so that they are
  held rather than pushed (`CLAUDE.md`, "Publishing");
- every page that moved or was renamed, with its redirect;
- any figure that could not be verified, said as such;
- the check's verdict line.
