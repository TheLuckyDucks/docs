---
description: "A session never commits and never pushes: pushing publishes the site. It leaves the working tree and the owner runs git. Read before any git command."
---

# Git

**A session never commits and never pushes**, nor runs anything else that
writes history or sends it (an amend, a tag, a rebase, a merge, a pull
request), even when a request sounds like wrapping up. It leaves the working
tree, runs the check and says what it changed; the owner reviews and runs
git. Why: a push cannot be reviewed afterwards. It puts every page in the
tree in front of players at once, a page for behaviour mainnet lacks yet
included.

- **Reading git is fine**: `git status`, `git diff`, `git log`, `git show`.
- **How a push publishes**: `CLAUDE.md`, "Publishing, and what a session
  never does".
