---
name: add-or-move-page
description: "Adds a page to the site, or moves, merges or renames one, without breaking a public URL: the ownership check, SUMMARY.md, the content map, the redirect in .gitbook.yaml, every inbound link and asset reference, and the hand-over line. Use when a new page is wanted or a page's path changes."
---

# Adding, moving or renaming a page

The policy is `.claude/rules/site-structure.md`: each fact has one home, the
order of `SUMMARY.md` is the reading order, and a page's path is its public URL,
so it moves only when the table of contents is plainly wrong for a reader.
Page paths below are relative to `docs/`.

## Adding a page

1. Find the topic in the ownership list of `.claude/docs/OVERVIEW.md`. If it is
   already owned, the change is a section on that page, not a new file.
2. If it is genuinely new, create the `.md` in the folder whose section a
   reader would look in, with a filename that reads as the topic and `icon:`
   and `description:` front matter (`.claude/rules/pages.md`).
3. Add its line to `SUMMARY.md` under the right heading, where a reader would
   meet the concept rather than where the alphabet puts it.
4. Add its line to the ownership list in `OVERVIEW.md`.
5. Link to it from the page a reader is most likely to be on when the question
   occurs to them.

## Moving, merging or renaming a page

All of these land in the same batch:

1. A redirect from the old path, in `.gitbook.yaml`, so the old URL keeps
   working. The key is the old path without `.md`, the value the new file, and
   both are relative to the content root:

   ```yaml
   redirects:
     races/old-name: races/new-name.md
   ```

   `root` and `structure` stay exactly as they are (`CLAUDE.md`).

2. Its line in `SUMMARY.md`.
3. Every inbound link, every `{% content-ref %}` and every asset reference.
   Links are relative paths, so grep for the old filename and fix every hit:

   ```bash
   grep -rn "old-name.md" --include=*.md docs .claude
   ```

4. Its lines in `.claude/docs/OVERVIEW.md` and `.claude/docs/screenshots.md`.
5. A line in the hand-over naming the old path, the new one and the redirect.

## Then

The `close-batch` skill. `npm run check` fails on a page missing from
`SUMMARY.md`, a dead link or anchor, and a `.gitbook.yaml` whose readme or
summary does not resolve; it cannot see a link from outside this repository,
which only the redirect keeps alive.
