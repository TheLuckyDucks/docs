---
description: "Code names and mappers in the tooling are English: a variable, a parameter, a constant, a function, a mapper function, its file and the keys of a mapping table a script reads. The text a person reads keeps its own language. Read before naming anything in scripts/."
paths:
  - "scripts/**/*"
---

# Code names are English

A variable, a parameter, a constant, a function and a mapper in `scripts/`
are named in English: a mapper function, its file or module, and the keys of
a mapping table a script reads. The text a person reads (a page, a message a
script prints, a caption it draws) stays in its own language.

- **Why**: a reader greps in one language, and a name that mixes two is a
  guess about which one its writer picked.
- **A name that is part of a contract** (a field `npm run check` reads in
  `.claude/docs/screenshots.md`, a file name a script opens, a field of a
  product repository's response) is renamed with every reader in one change,
  or kept; it is never copied under an English name beside it.
