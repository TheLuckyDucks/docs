# Shot list

> Every image the published pages reference, what each one has to show, and how
> to tell which ones are still placeholders. A `<figure>` whose file is absent
> renders as a broken image on a live public page, so this list is the gate
> between a page edit and a push.

`.claude/rules/images.md` carries the three classes of image, the figure markup,
the naming prefixes and the rule that a page must read correctly with every
image stripped out. This file is the inventory and the capture procedure, and
repeats none of them.

**Page paths here are relative to `docs/`**, the published tree, while the asset
folder sits at the repository root because GitBook requires it there. That is
why a page climbs two levels to reach an image.

## Reading the lists

Each line in the folder sections below: shot, or file for artwork: the page or
pages using it; what it shows.

A line marked (banner) is one file, `<name>-banner.png`: a single wide image
of one control, at roughly 600x250. Every other screenshot line is two files,
`<name>-desktop.png` and `<name>-mobile.png`. Artwork lines name their file in
full.

## Folders

Assets live under `.gitbook/assets/<section>/`, where the section is the page
folder that uses them. It keeps a pair adjacent, keeps a section's shots
together, and makes an orphan obvious.

Each line: folder: what it holds.

- `.gitbook/assets/brand/`: Artwork for the root `README.md`: cover, hero, and 9 card covers
- `introduction/`: Getting Started
- `races/`: Races, and the cost breakdown `economy/` borrows
- `nfts/`: Collections, boxes, renting, and the six card covers
- `competition/`: Tournaments, teams, rematches, badges, lottery
- `arcade/`: The Arcade games
- `economy/`: Vault, payouts, creator share, refunds, tokens
- `trust/`: Verification, and the four block explorer shots
- `help/`: Telegram, and the four social card covers

An asset used by two pages lives in the folder of the page that owns the
subject, and the other page reaches it by relative path. The cost breakdown
and several control banners do, since one banner per control means a control
documented on two pages is referenced twice rather than captured twice. Their
lines below name both pages.

## What the checker already covers

`npm run check` is the gate, and it owns every mechanical question about images:

- a figure whose file is missing,
- an asset on disk that no page references any more,
- half a pair, either direction, both on disk and on the page,
- a pair split across two columns blocks, or a screenshot outside one,
- an `img` with no `alt`,
- an asset with no row in this file.

So there is nothing to grep by hand. `CLAUDE.md` has the command.

What it cannot tell you is whether a file is a real capture or a placeholder,
which is the next section.

## Telling a placeholder from a capture

`npm run assets` generates a placeholder for any image a page references and
the repository lacks. Each one is a flat dark card carrying `BANNER PLACEHOLDER`, `DESKTOP PLACEHOLDER`, `PHONE
PLACEHOLDER` or `ARTWORK PLACEHOLDER` in gold, the shot it stands in for, and
its own path in mono. They exist so that no page renders a broken image before the
real capture lands, which is also why the checker has nothing to report: every
figure resolves. A placeholder announces itself on the page, so one that is
still in the tree at a push is published as it is.

Placeholders are the only assets at exactly the generated sizes, so this lists
the ones nobody has replaced yet:

```bash
find .gitbook/assets -name '*.png' | while read -r f; do
  d=$(perl -e 'open my $h, "<", $ARGV[0] or die; binmode $h; read $h, my $b, 33;
               my ($w, $y) = unpack("x16NN", $b); print "${w}x$y"' "$f")
  case "$d" in 600x250|1440x810|390x640|640x360|1990x480) echo "placeholder $f $d" ;; esac
done
```

A real capture at 2x will not match those numbers. If one happens to, the page
is the tiebreak: look at it.

To build the placeholders, run `npm run assets`. It reads the pages, generates a
card for every referenced file that does not exist, labels it with that
figure's own alt text, and picks the size from the filename: 600x250 for `-banner`, 1440x810 for
`-desktop`, 390x640 for `-mobile`, 640x360 for a card cover, 1990x480 for the
space cover. It needs ffmpeg, so run it through WSL like the other commands.

The same command reports any asset no page references any more, and
`npm run assets -- --prune` deletes those. Never add or remove these files by
hand: `npm run check` fails on a missing file and on an orphan, so the two
commands are the whole procedure.

## How to capture

`npm run capture` takes some of these off the live site for you, driving a
Chrome you started with `--remote-debugging-port=9222`. `npm run capture --
--list` says which. It only ever overwrites a file `npm run assets` has
already made, so the two commands keep owning which files exist. On this host
it needs `networkingMode=mirrored` in `.wslconfig`, because Chrome binds its
debug port to loopback and WSL is otherwise a separate network.

**It reaches far less than half of this list, and the reason is the product,
not the script.** Create Race is disabled for a guest and the player page
redirects one away, so every control banner on the create form and every
panel on the player page needs a signed-in tab: `--session` drives one you
have connected by hand. The tournament page renders nothing at all while no
tournament is running.

**A live capture carries other players.** The activity ticker names whoever
last created or won, and a lobby shows the avatars of whoever is in it, so
the identity rule below is the one an automated shot breaks first. Crop them
out, or capture from a quiet moment, before a shot goes on a page.

- **One component, not a browser.** Crop to the panel, modal, card or row the
  caption is about. No window chrome, no address bar, no operating system dock.
- **Desktop at a desktop width, phone in a fixed 390x640 frame.** Capture at 2x
  pixel ratio and let GitBook scale down, so every phone file is 780x1280. The
  phone shot is the whole frame, never a crop to its component: a crop gives
  every phone half a different shape, and they sit side by side down a page.
- **The app's own dark theme, both times.** The published site renders in the
  reader's theme, but these are pictures of a dark product, and mixing light and
  dark captures across a pair looks like a bug.
- **The same state in both halves of a pair.** Same race, same balance, same
  selection. A pair that disagrees reads as two different features.
- **Nobody else's identity.** A lobby or a leaderboard shows real players. Use
  the team's own wallets, or a devnet lobby, or crop the other rows out. Never
  publish another player's handle, avatar or wallet without asking.
- **Plausible, non-record amounts.** A screenshot of a 40 SOL pot reads as a
  promise. Prefer the small figures a new player will actually see.
- **PNG, and the exact path below.** Drop it in and the page picks it up with no
  edit. That is the point of fixing the names here.

Two sizes are special: `brand/docs-cover-welcome.png` is the space cover and
wants roughly 1990x480, and the `nfts/nft-card-*.png` are card covers, so a
16:9 crop each, as are the `brand/docs-card-*.png` on the welcome page and the
`help/social-card-*.png`. A cover is linked from a hidden
`data-card-cover` column rather than shown in a figure, so it carries no alt
text of its own and `scripts/sync-assets.mjs` labels it from a table in the
script.

## brand/ (artwork, single files)

- `docs-cover-welcome.png`: `README.md`; The space cover: the landing page hero strip, captured at 1990x480
- `docs-hero-race-canvas.png`: `README.md`; A five duck race mid-run with position markers, wide crop of the canvas
- `docs-card-getting-started.png`: `README.md`; Card cover, 16:9, one race card close up
- `docs-card-races.png`: `README.md`; Card cover, 16:9, the create form: mode, fee, currency, seats, validation
- `docs-card-nfts.png`: `README.md`; Card cover, 16:9, three Boost tiers with their prices
- `docs-card-competition.png`: `README.md`; Card cover, 16:9, the badge wall on a player page
- `docs-card-arcade.png`: `README.md`; Card cover, 16:9, the four game cards in a grid
- `docs-card-economy.png`: `README.md`; Card cover, 16:9, a race podium with each place's payout
- `docs-card-trust.png`: `README.md`; Card cover, 16:9, the winners recorded on chain, with the speed chart
- `docs-card-help.png`: `README.md`; Card cover, 16:9, the FAQ on the landing page

## introduction/

- `app-connect-wallet` (banner): `introduction/getting-started.md`; The connect dialog with the wallet list
- `app-lobby-list`: `introduction/getting-started.md`; Three or four open race cards: entry fee, pool, slots, duration
- `app-race-finish-claim`: `introduction/getting-started.md`; The post race screen: finishing order, claim button with amount
- `app-lobby-filling`: `introduction/how-it-works.md`; A joined lobby filling: 9 of 20 seats, avatars under the count
- `app-race-canvas-midrace`: `introduction/what-is-lucky-ducks.md`; Ducks part way down the lane with the standings overlay
- `app-player-account-modal` (banner): `introduction/getting-started.md`; The first-race modal: rent quoted, refundable, no own tx

## races/

- `app-jackpot-create-option` (banner): `races/creating-a-race.md`; The feeds the jackpot option, first on the form, ticked
- `app-create-race-form`: `races/creating-a-race.md`; Top of the create form: entry fee, max players, duration, mode
- `app-create-race-cost-breakdown` (banner): `races/creating-a-race.md`, `economy/fees-and-prizes.md`; The itemised cost box, rent line visible
- `app-race-detail-modal`: `races/joining-and-playing.md`; A joined race's modal: pool, seats, fee, duration
- `app-claim-prize` (banner): `races/joining-and-playing.md`; The claim button with the payout on it, finishing order beside it
- `app-login-linked-account`: `races/without-the-wallet-app.md`; The login screen offering a linked account next to connect wallet
- `app-delegated-signing-panel` (banner): `races/delegated-play.md`; The delegated signing panel: duration, expiry, revoke
- `app-race-features-sheet` (banner): `races/joining-and-playing.md`; The sheet a card's chip row opens, each feature in a sentence
- `app-race-cards-modes` (banner): `races/race-modes.md`; Two cards side by side, one WTA badge, one Podium Split badge
- `app-join-setting-picker` (banner): `races/access-and-gating.md`, `races/advanced-options.md`; The join setting selector open, all five options visible
- `app-link-external-wallet` (banner): `races/access-and-gating.md`; The link an external wallet panel with the supported chains
- `app-gated-race-join-disabled` (banner): `races/access-and-gating.md`, `races/joining-and-playing.md`; A gated race with Join disabled and the requirement stated
- `app-underfilled-slider` (banner): `races/advanced-options.md`; The underfilled card on a 10 player race, slider at 5
- `app-cancel-race-confirm` (banner): `races/hosting-and-cancelling.md`; The cancel confirmation: refund to players, flat SOL penalty
- `app-entry-fee-field` (banner): `races/creating-a-race.md`; The entry fee field with the currency picker beside it
- `app-max-players-field` (banner): `races/creating-a-race.md`; The seats control, values past the default marked as gated
- `app-race-duration-field` (banner): `races/creating-a-race.md`, `races/advanced-options.md`; The duration field with the platform ceiling stated
- `app-race-mode-picker` (banner): `races/creating-a-race.md`; The mode picker: Winner Takes All beside Podium Split
- `app-create-race-opt-ins`: `races/creating-a-race.md`; The opt in cards stacked, all off, gated ones show a Runner chip
- `app-ai-commentary-toggle` (banner): `races/advanced-options.md`; The AI commentary toggle with its per second cost
- `app-x-announcement-toggle` (banner): `races/advanced-options.md`; The X announcement toggle with its flat cost
- `app-custom-name-field` (banner): `races/advanced-options.md`; The custom name field with a race title typed in
- `app-join-timeout-field` (banner): `races/advanced-options.md`; The join timeout field set to a short window
- `app-custom-track-picker` (banner): `races/advanced-options.md`, `nfts/tracks.md`; The track picker: the four built in tracks and one Track NFT
- `app-sponsored-race-toggle` (banner): `races/advanced-options.md`; The sponsored toggle with the prize amount field open
- `app-minimum-account-age-toggle` (banner): `races/advanced-options.md`; The account age slider, set between 5 minutes and 6 months
- `app-nft-gate-fields` (banner): `races/access-and-gating.md`; The NFT Holders gate: collection field and minimum count
- `app-token-gate-fields` (banner): `races/access-and-gating.md`; The Token Holders gate: mint field and minimum amount
- `app-allowed-players-list` (banner): `races/access-and-gating.md`; The invite list with several wallets in it and the counter
- `app-host-mode-toggle` (banner): `races/hosting-and-cancelling.md`; The host without playing toggle, unavailable on a 1v1
- `app-withdraw-button` (banner): `races/joining-and-playing.md`, `economy/refunds-and-rent.md`; A race card's red Withdraw button beside Lobby, with the entry coming back and the penalty going out
- `app-daily-allowance` (banner): `races/daily-races.md`; The player page's allowance line: races left of the day's limit, and when it resets
- `app-lobby-participants`: `races/joining-and-playing.md`; The race modal part filled: avatars, nicknames, NFT badges
- `app-delegation-duration-selector` (banner): `races/delegated-play.md`; The duration list open: 1, 7 and 30 days
- `app-delegation-revoke` (banner): `races/delegated-play.md`, `races/without-the-wallet-app.md`; The Revoke button, shown while a grant is live

## nfts/

- `app-marketplace-collections`: `nfts/README.md`; The marketplace filtered by collection
- `app-surprise-item` (banner): `nfts/README.md`; A tier sold as a surprise: the shadow, the placeholder name, the real price and supply
- `app-create-race-runner-locked` (banner): `nfts/runners.md`; The Runner tab: no Runner found, and what one unlocks
- `nft-runner-example` (banner): `nfts/runners.md`; The Runner tier: price, minted count, Mint and Rent
- `app-boost-picker` (banner): `nfts/boosts.md`, `races/joining-and-playing.md`; The boost picker in the join modal, each with its percentage
- `app-boost-badges-lobby` (banner): `nfts/boosts.md`; A participant list where two players carry boost badges
- `app-no-boost-race-card` (banner): `nfts/boosts.md`; A sponsored race card: 🚫 where the bolt goes
- `app-cosmetic-picker` (banner): `nfts/cosmetics.md`, `races/joining-and-playing.md`; The cosmetics tab with one skin selected and the duck preview
- `app-mystery-box-types`: `nfts/mystery-boxes.md`; A box leading its section, price and remaining supply
- `app-mystery-box-reveal` (banner): `nfts/mystery-boxes.md`; The reveal progress part way through, one step active
- `app-marketplace-rent-button` (banner): `nfts/renting.md`; A tier with Rent beside Mint
- `app-duck-create-steps` (banner): `nfts/creating-a-duck.md`; The step bar on the Create tab, the step under way marked
- `app-duck-create-prompt` (banner): `nfts/creating-a-duck.md`; Title and description over the four reference slots, the first required
- `app-duck-create-payment` (banner): `nfts/creating-a-duck.md`; The price, the voucher field and Apply, and the pay button
- `app-duck-create-concepts`: `nfts/creating-a-duck.md`; The numbered concepts, front and back, each with its check mark
- `app-duck-create-stages` (banner): `nfts/creating-a-duck.md`; Concept, Animation and Finishing under a creation title
- `app-duck-turntable` (banner): `nfts/creating-a-duck.md`; The turntable offer on a minted duck, with its price
- `app-duck-create-discard` (banner): `nfts/creating-a-duck.md`; The discard dialog: the voucher coming back, and confirm
- `app-duck-creations-list` (banner): `nfts/creating-a-duck.md`; A wallet's creations, newest first, one of them minted
- `app-rental-duration-slider` (banner): `nfts/renting.md`; The day slider, its shortcut marks and the total above Rent
- `app-rented-ribbon` (banner): `nfts/renting.md`; The create form Runner tab: a tile under the RENTED band

Single files in the same folder, all artwork:

- `nft-card-runners.png`: `nfts/README.md`; Card cover, 16:9, a band cut from the Runner art
- `nft-card-boosts.png`: `nfts/README.md`; Card cover, 16:9, a band cut from a Boost's art
- `nft-card-tracks.png`: `nfts/README.md`; Card cover, 16:9, a track background
- `nft-card-cosmetics.png`: `nfts/README.md`; Card cover, 16:9, three duck skins side by side
- `nft-card-mystery-boxes.png`: `nfts/README.md`; Card cover, 16:9, a sealed box
- `nft-card-renting.png`: `nfts/README.md`; Card cover, 16:9, a rented Runner: RENTED band and countdown
- `nft-cosmetics-grid.png`: `nfts/cosmetics.md`; Two rows of four skins, each with name, rarity and price
- `nft-track-examples.png`: `nfts/tracks.md`; Four Track NFTs' art side by side, off the marketplace's Tracks tab, with no sale ribbon or slide dots

## competition/

- `app-jackpot-tab`: `competition/jackpot.md`; The Jackpot tab: pot, countdown, rules and current standings
- `app-jackpot-standings` (banner): `competition/jackpot.md`; Current standings: the finalists as they stand, own row highlighted
- `app-jackpot-race-chip` (banner): `competition/jackpot.md`; A race card header carrying the jackpot mark
- `app-jackpot-claim` (banner): `competition/jackpot.md`; A past draw under Past winners, with its claim button
- `app-jackpot-verify` (banner): `competition/jackpot.md`; A past draw's Verify fairness section, opened: the VRF transactions, the seed, the randomness account, the formula. No winner or finalist in the crop
- `app-tournament-page`: `competition/tournaments.md`; The tournament page: window, rule, pot, standings
- `app-tournament-claim` (banner): `competition/tournaments.md`; The claim button with one member's share and its dollar figure
- `app-team-roster`: `competition/teams.md`; A team page with roster, member cap and seats left
- `app-join-requests-inbox` (banner): `competition/teams.md`; Pending requests under the roster, ticked, with accept and reject
- `app-rematch-offer` (banner): `competition/rematches.md`; The claim screen with Offer Rematch beside the claim button
- `app-rematch-accept` (banner): `competition/rematches.md`; The offer as the other player sees it: the stake to match, the time left, Accept and Decline
- `app-rematch-chain-indicator` (banner): `competition/rematches.md`; A card with its Rematch #N badge
- `app-badges-profile`: `competition/badges.md`; A profile badge grid, unlocked lit and locked dimmed
- `app-badge-tooltip` (banner): `competition/badges.md`; A badge's tooltip on the wallet page: the medal at 64x64, then the name, what it asks for and the group
- `tg-achievement-unlocked` (banner): `competition/badges.md`; An achievement post for a player with no avatar, drawn by the product repository's `tg-posts.sh` (`achievement-unlocked`): the medal alone, who earned which badge, what it asks for
- `app-lottery-box` (banner): `competition/community-lottery.md`; The empty EuroMillions box: a blank line and 1 to 50 (supplied)
- `app-lottery-pick` (banner): `competition/community-lottery.md`; The box after a pick: 2 in the first slot, and its reply (supplied)
- `app-team-invite` (banner): `competition/teams.md`; The INVITE LINK box: link, copy button, invite message
- `app-rematch-proposer-options` (banner): `competition/rematches.md`; The propose dialog: commentary, announcement, track, runner
- `tg-lottery-post` (banner): `competition/community-lottery.md`; A lottery pick post, drawn by the product repository's `tg-posts.sh` (`lottery-post`): the ball taken and by whom, the line so far, Pick on Telegram and Pick on dApp
- `tg-lottery-picker`: `competition/community-lottery.md`; The Mini App's picker off `/tg/?lottery`, its launch data in the address and its round answered by the capture script (a Lotto line three numbers in): the line, the taken numbers marked below
  Single files in the same folder, all artwork: each `docs-badges-*` puts one
  ladder's medals side by side (an Arcade game's three, the losing streaks, the last places), drawn from
  `Frontend/packages/www/public/badges/<id>.png` in the product repository by
  `npm run badges`.

- `docs-badges-lucky-dodge.png`: `competition/badges.md`; Quick Feet, Untouchable and Flock Phantom, side by side
- `docs-badges-lucky-shot.png`: `competition/badges.md`; Sharp Eye, Deadeye and Marsh Legend, side by side
- `docs-badges-lucky-fight.png`: `competition/badges.md`; Lucky Fighter, Pond Champion and Flawless Legend, side by side
- `docs-badges-lucky-flaps.png`: `competition/badges.md`; Fledgling, Skyrunner and Full Flight, side by side
- `docs-badges-lucky-squad.png`: `competition/badges.md`; Squad Recruit, Reed Commando and Squad Legend, side by side
- `docs-badges-losing-streak.png`: `competition/badges.md`; Unlucky Duck, Lame Duck, Cursed Duck and Lost Cause, side by side
- `docs-badges-last-place.png`: `competition/badges.md`; Tail Feather, Back Marker, Rear Guard, Wooden Spoon and Lanterne Rouge, side by side
- `docs-badges-breadcrumbs.png`: `competition/badges.md`; Duckling, Paddler, Quacker, Drake, Mallard, Golden Duck and Legendary Duck, side by side

## arcade/

- `app-arcade-hub`: `arcade/README.md`; The team chat panel flipped to the arcade, scrolled past the activity ticker on a phone: one button per game, in the hub's order: Lucky Fight, Lucky Squad, Lucky Flaps, Lucky Shot, Lucky Dodge
- `app-arcade-share` (banner): `arcade/README.md`; A result screen with the share disc on the score plate, open on X, Telegram and Copy link
- `tg-lucky-shot-game`: `arcade/lucky-shot.md`; Lucky Shot mid-round: ducks over the reeds, the round clock, shots left, the hit tally
- `tg-lucky-shot-board` (banner): `arcade/lucky-shot.md`; The start screen, linked, cropped above the board (other players): your best, XP today against the cap, PLAY
- `tg-arcade-card` (banner): `arcade/README.md`; The bot's reply to /arcade, drawn by the product repository's `tg-posts.sh` (`arcade-card`): Lucky Fight on its own row, the other games two to a row, Visit The Lucky Ducks under them
- `app-lucky-fight-start` (banner): `arcade/lucky-fight.md`; The Lucky Fight start screen in the game window, cropped above the board (other players): wins, streak, XP today, SOLO MODE, OPEN A CHALLENGE
- `tg-lucky-fight-game`: `arcade/lucky-fight.md`; A solo fight in its first round, off the dApp's game window (the Mini App runs the same game): both ducks, health bars, rounds won, the clock; the phone half held sideways
- `tg-lucky-fight-result` (banner): `arcade/lucky-fight.md`; The bot's reply under a fight post, drawn by the product repository's `tg-posts.sh` (`lucky-fight-result`): who beat whom, rounds, damage, points, Rematch and Replay
- `tg-lucky-squad-game`: `arcade/lucky-squad.md`; A solo run walked into its first checkpoint: the duck, two rifle crows ahead, the HUD; the phone half held sideways with the touch buttons
- `app-lucky-squad-open` (banner): `arcade/lucky-squad.md`; Lucky Squad's OPEN A SQUAD screen in the game window: your own wallet first, three empty invite fields, OPEN and BACK
- `tg-lucky-flaps-start` (banner): `arcade/lucky-flaps.md`; The start screen, linked, cropped above the board (other players): best, XP today, SOLO MODE, OPEN TO THE FLOCK

Single files in the same folder, all artwork. The `docs-arcade-*` are the
games' share cards, copied from the og-metadata service's `assets/arcade/<game>.png`
in the product repository.

- `docs-arcade-lucky-shot.png`: `arcade/lucky-shot.md`; Lucky Shot's share card, 1200x630
- `docs-arcade-lucky-flaps.png`: `arcade/lucky-flaps.md`; Lucky Flaps' share card, 1200x630
- `docs-arcade-lucky-dodge.png`: `arcade/lucky-dodge.md`; Lucky Dodge's share card, 1200x630
- `docs-arcade-lucky-fight.png`: `arcade/lucky-fight.md`; Lucky Fight's share card, 1200x630
- `docs-arcade-lucky-squad.png`: `arcade/lucky-squad.md`; Lucky Squad's share card, 1200x630
- `docs-lucky-flaps-weather.png`: `arcade/lucky-flaps.md`; Five frames of one stage side by side: rain, storm bolt, storm flash, snow under the Rush, fog
- `docs-lucky-flaps-fish.png`: `arcade/lucky-flaps.md`; Five moments of one gold carp's leap between two gates, from the splash out to the splash back
- `docs-lucky-dodge-play.png`: `arcade/lucky-dodge.md`; Three moments side by side, no HUD: open water far below, clouds under and over the flock, small shadows cast off to the side

## economy/

- `app-play-balance-panel` (banner): `economy/player-vault.md`; The Play Balance panel: balances, deposit, withdraw
- `app-balance-menu` (banner): `economy/player-vault.md`; The top bar balance button open: wallet SOL, then the vault's SOL and tokens with the orange dot
- `app-payout-target-setting` (banner): `economy/player-vault.md`; The payout target control, wallet selected
- `app-creator-share-preview` (banner): `economy/creator-fee-share.md`; The create form line stating what the race will earn
- `app-unclaimed-items-banner` (banner): `economy/refunds-and-rent.md`; The top bar strip: trophy, total owed, CLAIM ALL
- `app-currency-picker` (banner): `economy/spl-tokens.md`; The currency picker listing SOL and the supported tokens
- `app-vault-deposit-dialog` (banner): `economy/player-vault.md`; The deposit dialog, currency chosen and an amount entered
- `app-vault-withdraw-dialog` (banner): `economy/player-vault.md`; The withdraw dialog with the whole balance available
- `app-pay-from-balance-checkbox` (banner): `economy/player-vault.md`, `economy/fees-and-prizes.md`; The pay race entries from your Play Balance checkbox
- `app-close-account-button` (banner): `economy/refunds-and-rent.md`; The close account button with the refundable rent stated
- `app-usd-estimate` (banner): `economy/fees-and-prizes.md`; One amount in SOL with its approximate dollar figure beside it

## trust/

The four explorer shots are captured on a real mainnet race, which means the
figures in them are public already. Use the same race for all four, so a
reader following the page sees one story. A phone capture of an explorer is
still worth having: it is where most readers will actually check a race.

- `app-verify-fairness`: `trust/verifying-a-race.md`; The verification screen: seed, formula and recomputed times
- `app-verify-timings`: `trust/verifying-a-race.md`; One racer's segment table: hash, weight, speed, distance, time
- `app-verify-entry` (banner): `trust/verifying-a-race.md`; A finished race's Verify fairness panel: the seed and the Verify link
- `app-verification-tab`: `trust/verification.md`; The verification tab with the enabled providers
- `app-verified-badge` (banner): `trust/verification.md`; A lobby row with the green verified dot on the avatar
- `app-linked-accounts` (banner): `trust/verification.md`; The Linked accounts section on the verification tab: the X and YouTube tiles, one linked in green, and the how-to line under them
- `explorer-program-account`: `trust/verifying-a-race.md`; Upgradeable, upgrade authority, last deployed slot
- `explorer-race-account-data`: `trust/verifying-a-race.md`; The decoded race account: creator, fee, status, players, winners
- `explorer-orao-randomness-account`: `trust/verifying-a-race.md`; The randomness account with the ORAO program as its owner
- `explorer-claim-prize-balances`: `trust/verifying-a-race.md`; Balance changes on the claim tx: vault out, winner in, fee in
- `app-nickname-avatar-fields` (banner): `trust/verification.md`, `nfts/cosmetics.md`; The nickname field and the avatar upload
- `app-telegram-handle-toggle` (banner): `trust/verification.md`; The Telegram handle toggle, switched off

## help/

- `app-preferences-panel` (banner): `help/preferences.md`; The preferences panel: its switches and the Save button
- `tg-raid-card` (banner): `help/telegram-bot.md`; A live raid card, drawn by the product repository's `tg-posts.sh` (`raid-card`): the quoted post, author, link, duration, the three counts with green bars, the five buttons
- `tg-link-reply` (banner): `help/telegram-bot.md`; The bot's private reply to /ytlink, drawn by the product repository's `tg-posts.sh` (`link-reply`): the one-time code, the video, the 30 minutes
- `tg-race-announcement` (banner): `help/telegram-bot.md`; A New Race post putting up prize NFTs, drawn by the product repository's `tg-posts.sh` (`race-nft-created`): the share card, the prize's rows, the SOL then each NFT by name and place, Join on dApp
- `tg-race-results` (banner): `help/telegram-bot.md`; The same race finished, drawn by the product repository's `tg-posts.sh` (`race-nft-finished`): the share card, each place's SOL and its NFTs by name, a prize a line, Replay on Telegram and View on dApp
- `tg-jackpot-draw`: `help/telegram-bot.md`; The Mini App's jackpot view off `/tg/?jackpot` while a jackpot runs: pot, countdown, rules, the pot's SOL, stopped above the standings (other players). Retake during a draw to show the wheel
- `social-card-telegram.png`: `help/social-networks.md`; Card cover, 16:9, the Telegram group
- `social-card-x.png`: `help/social-networks.md`; Card cover, 16:9, the X profile
- `social-card-youtube.png`: `help/social-networks.md`; Card cover, 16:9, the YouTube channel
- `social-card-tiktok.png`: `help/social-networks.md`; Card cover, 16:9, the TikTok profile

Every bot post (`tg-race-announcement`, `tg-race-results`, `tg-raid-card`,
`tg-achievement-unlocked`,
`tg-link-reply`, `tg-arcade-card`, `tg-lottery-post`,
`tg-lucky-fight-result`) is one banner at a phone's width (the drawing tool
takes it at 390 pixels, doubled), never a desktop and phone pair:
Telegram is read on a phone, and a post spread across a desktop column is
drawn far larger than any chat shows it.

## Pages that deliberately carry no image

`help/faq.md`, `help/glossary.md`, `help/social-networks.md` and
`trust/fairness.md`. The first three are reference text a reader scans, and
`fairness.md` carries a Mermaid sequence instead, which is text in the
repository and cannot go stale against a redesign.
