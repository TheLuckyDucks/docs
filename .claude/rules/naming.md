---
description: "Names are English, in the tooling and outside it: a variable, a parameter, a constant, a function, a mapper and its file, the keys of a mapping table a script reads, and a file, a folder, an npm script, an environment key, a branch, a commit message. The text a person reads, a page's URL path included, keeps its own language. Read before naming anything outside docs/."
paths:
  - "scripts/**/*"
  - "package.json"
  - ".claude/**/*"
---

# Names are English, in the tooling and outside it

A variable, a parameter, a constant, a function and a mapper in `scripts/`
are named in English: a mapper function, its file or module, and the keys of
a mapping table a script reads. The text a person reads (a page, a message a
script prints, a caption it draws) stays in its own language.

- **Names outside the code are English too**: a file, a folder, an npm
  script, an environment key, a log file, a branch, a commit message. A page's
  path is the URL a player sees, so it is text a person reads and follows the
  page's language (`site-structure.md` owns how one is named and moved).
- **Why**: a reader greps in one language, and a name that mixes two is a
  guess about which one its writer picked.
- **A name that is a live contract** with existing data or a deployed system
  (a field `npm run check` reads in `.claude/docs/screenshots.md`, a file name
  a script opens, a field of a product repository's response, a published
  URL) is renamed with every reader in one change, or kept; it is never
  copied under a new name beside it.
