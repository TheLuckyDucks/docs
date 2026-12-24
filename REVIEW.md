# Review

How a change to the player docs is reviewed. The pages are the product and
their reader is a player, so a wrong sentence a player acts on outweighs any
tooling defect. The rules a finding cites are in `.claude/rules/`.

## What counts as a failure

Each of these is Important, whatever its size:

- A figure, limit, fee, percentage or timeout that does not match the product
  repository's live config, or a constant quoted where the config holds
  another value (`.claude/rules/accuracy.md`).
- A claim about who may send a transaction, or what the program refuses, that
  the program's accounts or validators contradict.
- A tunable stated as a flat fact outside a worked example, or outside its
  home page.
- A fact copied onto a second page instead of linked to its home
  (`.claude/rules/site-structure.md`).
- A page describing behaviour mainnet does not have yet, devnet, beta or test
  builds, or "coming soon" (`CLAUDE.md`, "Publishing").
- A page moved, merged or renamed without a redirect in `.gitbook.yaml`, or a
  heading other pages deep-link into reworded or moved into a tab, a step or
  an expandable.
- A change to `root` or `structure` in `.gitbook.yaml`, which re-points the
  whole site.
- A file written for a session inside `docs/`, which GitBook can publish.
- A front matter value holding `: ` or ` #`, or a GitBook block whose syntax
  was altered: either renders broken on the live site with no build to catch
  it.
- Another player's handle, avatar or wallet in a screenshot.
- In the tooling: a gate in `scripts/check.sh` or `scripts/check-pages.mjs`
  that no longer fails on the input it exists for, or CI or a hook that needs
  a secret or could publish.

## How a finding is written

- A claim about behaviour names the file and line it rests on: the page's
  line, and the product file and line that contradicts it.
- Say when a bug is part of a pattern: a wrong figure usually sits on several
  pages, and a constant read in place of the config usually repeats for the
  other tunables.

## What broke before

- A wrong sentence about who a limit applies to, on four pages at once.
- Four config values diverging from the constants the pages quoted at the same
  time: the race duration ceiling, the lobby window, the team cap and the
  per-action delegate charge.
- A grace window and a participants-only fallback promised on an instruction
  that takes no signer.
- The rematch page documenting the flow and none of the refusals a player can
  hit.
- Royalties described as absent when they are present at a rate of zero.
- The Telegram card and command list moving on without the page.
- A Runner requirement missed because a frontend comment, not the program, was
  read.

## What to skip

- `package-lock.json`, and the placeholders `npm run assets` generates.
- A formatting-only diff from a `GITBOOK-<n>` commit: GitBook normalizes
  markdown when it writes back, and that is not damage.
- What `scripts/check.sh` already fails on: front matter parsing, balanced
  blocks, links and anchors, images and pairs, `SUMMARY.md`, the shot list, a
  dash in a page, CRLF, "Twitter" or "tweet" in a page.

## Style

Wording and style are Nits, five at most per review, and never block a page
that is correct.
