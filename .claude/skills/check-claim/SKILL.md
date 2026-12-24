---
name: check-claim
description: "Checks a figure, a permission, a precondition or a cost on a page against the product repository: the live config with its units converted, rent, who may sign, what the program refuses, the premium rule and the off-chain surfaces. Use before writing or changing any fee, limit, percentage, timeout or claim about who may do what."
---

# Checking a claim against the code

The policy is `.claude/rules/accuracy.md`: where each kind of claim comes
from, and how to phrase a tunable. This skill holds the commands that produce
the answer and the ways this bundle has been wrong before.

The product repository is checked out beside this one, at `../TheLuckyDucks`
from this root, and its `Anchor/`, `Backend/` and `Frontend/packages/app/` are
all fair evidence: a claim on a page should be traceable to one of them. Every
command below starts from this repository's root. Its secrets files stay
unread (`CLAUDE.md`, "Publishing, and what a session never does").

## Before changing a figure

1. Find the field in `platform-config-mainnet.json`, or the constant and its
   `cfg` block in `state.rs` (the two sections below).
2. Convert the units: lamports to SOL, basis points to percent, seconds to
   minutes.
3. Grep the pages for the old figure. It belongs on its home page and in the
   worked examples that consume it; a hit anywhere else is a copy to turn into
   a link (`.claude/rules/site-structure.md`).

   ```bash
   grep -rn "0.05 SOL" --include=*.md docs
   ```

4. Re-check any worked example that consumed it, because an example with stale
   arithmetic looks verified.

If the product repository is not checked out, say the figure could not be
verified rather than carrying it over from the surrounding prose.

## Start from the live config

```bash
cd ../TheLuckyDucks/Anchor
perl -0777 -ne '
my %n;
while (/"([A-Za-z0-9_]+)"\s*:\s*("?-?[0-9]+"?)/g) { my ($k,$v)=($1,$2); $v =~ s/"//g; push @{$n{$k}}, $v; }
for my $k (sort keys %n) { for my $v (@{$n{$k}}) {
  my $note = "";
  if ($k =~ /Bps$/) { $note = sprintf("= %.2f%%", $v/100) }
  elsif ($k =~ /(Cost|Fee|Penalty|Entry|Amount|Prize|Rent)/i && $v >= 1000) { $note = sprintf("= %.9g SOL", $v/1e9) }
  elsif ($k =~ /(Timeout|Duration|Window|Cooldown|Age|Grace)/i) { $note = $v >= 3600 ? sprintf("= %.4g h", $v/3600) : ($v >= 60 ? sprintf("= %.4g min", $v/60) : "= ${v}s") }
  printf "%-34s %-14s %s\n", $k, $v, $note } }' platform-config-mainnet.json
```

That prints every live tunable with its units converted, which is the table to
check a page against. `state.rs` comes second, and only to learn the bound a
tunable is capped at or to cover a value with no config field. Its
`#[cfg(feature = "test-mode")]` twins are the trap `accuracy.md` describes:

```bash
grep -n -B1 'cfg(feature = "test-mode")' programs/lucky_ducks/src/state.rs
```

## Rent, which is arithmetic

Solana charges `(128 + size) * rate` lamports to keep an account open, and the
rate is the cluster's, not a constant: SIMD-0437 lowers it in stages. Read it
from mainnet before quoting any rent figure; rent for 0 bytes is `128 * rate`:

```bash
curl -s https://api.mainnet-beta.solana.com -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":1,"method":"getMinimumBalanceForRentExemption","params":[0]}'
```

The dApp's own copy of that math is
`Frontend/packages/app/src/shared/utils/rent.ts` (`PLAYER_ACCOUNT_LEN`,
`ATA_SIZE`), which takes the rate from `/config`. A race account is sized for a
full lobby, so its rent depends on the seats. Set `RATE` to the result above
divided by 128:

```bash
cd ../TheLuckyDucks/Anchor
RATE=5080 perl -0777 -ne '
  my ($body) = /fn calculate_space\(max_players: u16\) -> usize \{(.*?)\n    \}/s;
  $body =~ s{//[^\n]*}{}g; $body =~ s/\s+//g;
  for my $p (2, 5, 10, 20) {
    my $e = $body; $e =~ s/\(max_playersasusize\*(\d+)\)/$p*$1/g;
    my $size = eval $e; my $rent = (128 + $size) * $ENV{RATE};
    printf "max_players %-3d size %5d bytes  rent %.6f SOL\n", $p, $size, $rent/1e9;
  }' programs/lucky_ducks/src/state.rs
```

The player account is the same formula over `PlayerAccount::LEN`. Accounts
created under an earlier layout are shorter and are never reallocated (the
warning in `rent.ts`), so an old account paid less than a new one does. Quote
what a new player pays.

## Permissions: who can send this transaction

Two files, in this order:

1. `Anchor/programs/lucky_ducks/src/contexts.rs` for the instruction's
   `#[derive(Accounts)]`. A `Signer<'info>` field is a required signature; no
   `Signer` at all means anyone can submit it.
2. The handler in `Anchor/programs/lucky_ducks/src/instructions/` for the
   `require!` lines, which are the refusals.

`FinalizeRace` is the cautionary example: it carries `platform_config`, `race`
and `system_program` and nothing else, so "the backend submits it, and after a
grace window a participant may" was wrong twice over. There is no grace window
and no participant restriction.

## Preconditions: what the program refuses

For any page that describes an action, the validator for that instruction is
the list of ways a player can be told no. `validate_rematch_proposal` in
`helpers.rs` is a good shape to read: sponsored races, non-1v1 races, an
unfinished race, an already claimed prize, a non-participant, an existing
proposal, a full chain and a closed window are each a refusal, and a page that
mentions none of them is describing the happy path only.

```bash
grep -n "fn validate_" -A 25 programs/lucky_ducks/src/helpers.rs
```

## The premium rule, which decides every Runner claim

One expression in `Anchor/programs/lucky_ducks/src/instructions/race_create.rs`
decides whether creating a race needs a Runner:

```bash
cd ../TheLuckyDucks/Anchor
grep -n "let is_premium_base" -A 14 programs/lucky_ducks/src/instructions/race_create.rs
```

Every disjunct in it is a Runner requirement, and any page saying a feature is
free has to be checked against that list rather than against the create form.
The gates are the trap: two of them sit outside the expression and are free,
and the other two are inside it. A validation gate that is not in the list is
still checked against the creator, but through their own join rather than a
create-time rule, so a host who never takes a seat is never asked.

## Off-chain surfaces

None of this is in the program, and all of it moves without a release. Each
line: claim on a page: where the truth lives.

- Badge names, thresholds, emoji:
  `Backend/packages/shared/src/constants/badges.constants.ts`
- Telegram commands and descriptions:
  `Backend/packages/shared/src/constants/telegram.constants.ts`
- The raid card and its labels:
  `Backend/packages/telegram/src/raids/raids-render.ts`, `raids-card.ts`
- Raid point weights: `Backend/packages/telegram/src/raids/raids-x.ts`
  (`LIKE_PTS`, `RT_PTS`, ...)
- The race announcement card:
  `Backend/packages/telegram/src/race/race-card.ts`
- Which collections rent:
  `Backend/packages/api/src/controllers/nft-rental.controller.ts`
- The lounge arcade: `Backend/packages/shared/src/constants/arcade-*.constants.ts`
  (boards, lobbies, runs), and each game's own `*.constants.ts` beside them
- A screen, a button, a default: `Frontend/packages/app/src/`, mapped by
  `Frontend/docs/packages/APP.md`

The badge catalogue is worth extracting rather than reading:

```bash
cd ../TheLuckyDucks
perl -0777 -ne 'while (/\{\s*id:\s*"([^"]+)",\s*name:\s*"([^"]+)",\s*description:\s*"([^"]+)",\s*category:\s*"([^"]+)",\s*threshold:\s*([^,]+),[^}]*?emoji:\s*"([^"]+)"/gs) { print "$4 | $2 | $3 | $6\n" }' \
  Backend/packages/shared/src/constants/badges.constants.ts
```

## What has been wrong before

Every one of these shipped in this bundle, and each is a pattern rather than a
typo:

- A figure read from `state.rs` while the live config held another value.
- A minimum quoted an order of magnitude out, which nothing in a page can catch.
- One rent figure for an account whose size, and therefore rent, varies.
- A promised grace window on an instruction that has no signer and no timer.
- A flow documented without the preconditions that refuse it.
- A "no royalties" claim against a plugin that is present at zero.
- A Telegram card and command list that had moved on without the page.
- A feature described as absent ("no on-platform rental flow") that the backend
  has supported all along.

The shape they share: the page was plausible, internally consistent, and never
checked against the thing it described.
