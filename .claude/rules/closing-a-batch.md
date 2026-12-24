# Closing a batch, and launching an agent

Everything this repository runs is light: a text scan, a prettier pass and a
structural checker, seconds each, with no compiler and no test suite behind
them. So what costs here is not a run, it is running one per edit and reading
more of it than decides anything.

A rule about how to run or check something lives in these files, never only in
one session's private notes, because another session or an agent reads the
repository and nothing else. `CLAUDE.md` has the host and the commands, and
this file has the order.

## When do I run anything?

A run of small requests is one batch. While requests are still arriving, only
edit: nothing is scanned, formatted or checked per request or per file, since
a scan over a file still changing reports lines the next edit rewrites. Write
each edit to the conventions as it is made. When the edits have stopped, the
`close-batch` skill runs once: the convention scan, the format pass, the check,
then the hand-over.

- The scan goes before the format pass because a fix it asks for can change a
  line's length, and the formatter should see the line once.
- The format pass names the files the batch touched: `npm run format` rewrites
  every file its glob matches, and a file someone else left unformatted lands
  in the diff and buries the change. The sweep is for when the sweep is the
  task.
- The check goes last because it is the gate on the tree that gets handed
  over. A remote session also runs it at Stop (`.claude/hooks/on-stop.sh`,
  through `scripts/check.sh`), and CI runs the same script on every push and
  pull request.
- Report a check as passing only after seeing it pass, and a fact as verified
  never because the check passed: the check reads structure only
  (`accuracy.md`).

## May I launch an agent?

An agent is launched only on the owner's word, because agents consume a lot of
tokens. An agent starts with none of the session's context and rebuilds it by
reading, so even a small task costs a large number of tokens, several at once
multiply that, and the owner pays for every one.

- **Ask first.** Say what the agent would do, why the session cannot
  reasonably do it itself and roughly how large it is, and wait for a yes.
  Resuming a finished agent with new work counts as launching one; a message to
  an agent that is already running does not.
- **Default to no agent.** A handful of tool calls, a lookup whose target is
  known, a small edit on a page already read or a check that can be run inline
  is the session's own work. An agent is for work that is large, independent of
  the session's thread, and worth the cost of a fresh reader.
- **When one is approved**, name the pages it owns so that no two agents edit
  one file, point its brief at these rule files instead of restating them, and
  say that it never commits or pushes.
