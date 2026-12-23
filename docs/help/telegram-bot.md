---
icon: robot
description: Commands, group announcements and raids. What everyone can use, and what linking your X account adds.
---

# The Lucky Ducks Telegram bot

The bot keeps a group in sync with on chain racing and rewards engagement on X and YouTube. Join the main group at [t.me/TheLuckyDucks](https://t.me/TheLuckyDucks), or ask the team to set the bot up in your own. [Social networks](social-networks.md) lists every channel.

## Everyday commands

| Command        | What it does                                                                                                                                     |
| -------------- | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| `/duck`        | Your player stats. `/player` and `/user` do the same                                                                                             |
| `/leaderboard` | Top players. Add `day`, `week`, `month` or `all` for a window                                                                                    |
| `/races`       | Open races                                                                                                                                       |
| `/race`        | One race in detail                                                                                                                               |
| `/team`        | Your team's stats                                                                                                                                |
| `/teams`       | Browse teams                                                                                                                                     |
| `/lottery`     | The [community lottery](../competition/community-lottery.md) line that is open, with buttons to pick a number in Telegram or on the site         |
| `/arcade`      | [The Arcade](../arcade/README.md): a button for each game, and one to the site. `/play`, `/game` and `/games` do the same                        |
| `/luckyfight`  | Play [Lucky Fight](../arcade/lucky-fight.md), or challenge someone with `/fight @handle`. `/duckfight` and `/fight` do the same                  |
| `/luckysquad`  | Play [Lucky Squad](../arcade/lucky-squad.md), the side-scrolling run-and-gun, or keep a squad to the players you name with `/luckysquad @handle` |
| `/luckyflaps`  | Play [Lucky Flaps](../arcade/lucky-flaps.md), the tap-to-flap flyer                                                                              |
| `/luckyshot`   | Play [Lucky Shot](../arcade/lucky-shot.md), the duck shooting game                                                                               |
| `/luckydodge`  | Play [Lucky Dodge](../arcade/lucky-dodge.md): dodge the falling flock                                                                            |
| `/jackpot`     | The jackpot: the pot, the next draw, the rules and the leaders                                                                                   |
| `/raidboard`   | The raid leaderboard. Add `week` or `month` for a shorter window                                                                                 |
| `/duckfact`    | A random duck fact                                                                                                                               |
| `/joke`        | A random duck joke                                                                                                                               |
| `/url`         | Every link and social                                                                                                                            |
| `/help`        | The command list                                                                                                                                 |

{% hint style="info" %}
The bot answers these only in groups the team has set it up in, and each group answers only the commands switched on for it, so a command you use in one group may get no answer in another. A private chat with the bot answers `/arcade`, each game's command and `/help`, which lists them, plus `/ytlink` and `/unlink` (see [YouTube raids](#youtube-raids-link-your-channel)), and none of the others. The "/" menu in a group lists what that group answers.
{% endhint %}

## Race announcements

The bot posts a card when a race opens, and again for wins and prize claims, each linking to the race on the site. A race card carries the name, the entry fee and prize, with each [prize NFT](../races/advanced-options.md#prize-nfts) named on a line of its own, and on a podium the place it goes to, the seats, the mode, who may join, the duration and join window, and the creator. Extras appear as their own rows when they apply: a sponsored badge, a minimum account age, a Track, AI commentary, a flexible start threshold, and whether boosts are allowed or disabled. A rematch says so instead, with its depth and the race the chain started from.

<figure><img src="../../.gitbook/assets/help/tg-race-announcement-banner.png" alt="A New Race post by the bot: the race's picture, then its name, entry fee, a prize of SOL and 3 NFTs, each NFT on its own line by name under the place it goes to, seats, mode, who may join, duration, join window, boosts and creator, with the Join on dApp button" width="375"><figcaption><p>Announcements carry the race link, so the group can join from the chat.</p></figcaption></figure>

When a race finishes, its post says what each paid place's winner won, each NFT by its name. A winner's single prize sits on their line; once any place has several, every place lists its prizes on a line each under it. A sponsored race's names no winner, only that there are winners and what each place won.

<figure><img src="../../.gitbook/assets/help/tg-race-results-banner.png" alt="A Race finished post by the bot: the race's picture, then 1st, 2nd and 3rd place, each with its prizes on a line each: its SOL, and for 1st and 2nd their NFTs by name, with the Replay on Telegram and View on dApp buttons" width="375"><figcaption><p>Each place's NFTs go to whoever finished there.</p></figcaption></figure>

### Why two groups show different races

{% hint style="info" %}
Each group has its own announcement policy, set by whoever added the bot: it can be scoped to particular join settings, tokens or NFT collections, or to sponsored races only. `/races` applies the same policy, so the list in one group is not the list in another, and neither is the full list. The site always shows everything.
{% endhint %}

### How you appear on a card

Announcements name you by the first of these that exists: your Telegram handle, if you verified with Telegram and switched its display on, then your nickname, then a shortened wallet address. The first two appear with your wallet beside them, because nicknames are not unique and a card naming two people identically is worse than one with an address on it.

Your handle is shown only if you opted in, and the same switch turns it off again. See [Player verification](../trust/verification.md#telegram-handle-in-group-announcements).

## The Arcade

`/arcade` posts a button for each game of [the Arcade](../arcade/README.md), and each game's own command posts it alone, with a **Play** button that opens it inside Telegram. A group's `/arcade` offers only the games whose commands it answers. Your runs count on the same boards as on the site, and with your Telegram account linked to your wallet they earn XP and badges: see [Player verification](../trust/verification.md).

A Lucky Fight between two players gets a result post in the group, with **Rematch** and **Replay** buttons. See [Lucky Fight](../arcade/lucky-fight.md).

Groups that turn it on also see a post whenever a player opens a game to others: a Lucky Fight challenge, a Lucky Squad or a Lucky Flaps flock, over the game's animated picture, with the seats taken and a button to join. A game waiting for particular players names them, and only they can take those seats. A game started from a command such as `/fight @handle` already has its own post, so it gets no second one. A group keeps one such post for each game: a new one replaces the last.

## Breadcrumbs 🍞

In a group that has them on, chatting earns **Breadcrumbs**, an XP of the group's own with ranks, badges and games: `/rank`, `/top`, `/dabble`, `/steal` and more, and `/breadcrumbs` explains them with the group's own figures. See [Breadcrumbs](breadcrumbs.md).

## Jackpot announcements

The bot posts three times for each period of [the jackpot](../competition/jackpot.md): when it starts, with the draw time and the rules; when it ends, with the prize and the finalists; and when the winner is drawn, naming them with their avatar. The start post is headed **New jackpot #N**, N being the number the Jackpot tab shows for that jackpot, and it carries the jackpot picture when the platform has set one. `/jackpot` answers with the card of the jackpot that is running whenever you ask: its number, the pot as it stands, the draw time, the rules and the leaders so far. A period that ends with no winner gets one post saying the pot rolls over, and none when the pot is empty. A jackpot the platform cancels before its draw gets one post saying so, with what the pot held. Each post has a button to the Jackpot tab, **View on dApp** on the start post, and the start and winner posts gain a button to the same announcement on X when there is one. The post that the jackpot has ended goes out as the draw starts and carries **Watch the draw on Telegram**: it opens the jackpot inside Telegram, with the pot, the countdown and the wheel turning to the winner, and the standings under it. Nothing in it needs a wallet or a tap. The winner post and the answer to `/jackpot` carry **View on Telegram**, which opens the same view. Whoever added the bot to a group can switch each of those posts off for it.

{% columns %}
{% column width="70%" %}

<figure><img src="../../.gitbook/assets/help/tg-jackpot-draw-desktop.png" alt="The jackpot opened inside Telegram while it runs: the pot in dollars, the countdown to the draw, the jackpot's number, period, dates, ranking, finalists and who may play, and the pot's SOL"><figcaption><p>The same jackpot as on the site. At the draw, its wheel turns to the winner here.</p></figcaption></figure>

{% endcolumn %}

{% column width="30%" %}

<figure><img src="../../.gitbook/assets/help/tg-jackpot-draw-mobile.png" alt="The jackpot opened inside Telegram while it runs: the pot in dollars, the countdown to the draw, the jackpot's number, period, dates, ranking, finalists and who may play, and the pot's SOL, on a phone"><figcaption><p>On a phone</p></figcaption></figure>

{% endcolumn %}
{% endcolumns %}

## Raids: boost the post together

A **raid** rallies the group around a post from The Lucky Ducks on X or a video on YouTube, Shorts and live streams included. While one is live the bot keeps a card updated in place:

<figure><img src="../../.gitbook/assets/help/tg-raid-card-banner.png" alt="A live raid card posted by the bot: the X post quoted, who wrote it, the link and the duration, then likes, reposts and replies each against its goal with a bar of green squares, and the Like, Repost, Reply, View on X and Open dApp buttons" width="375"><figcaption><p>One card per raid, updated in place as the counts climb.</p></figcaption></figure>

Each line shows the count against the goal, with a bar under it and a tick once the goal is met. Under the card sit Like, Repost and Reply buttons that open X with the action ready, so you never leave Telegram to find the post. When every goal lands, or the timer runs out, the bot posts a summary with the top raiders, over the same picture as the card, and the next post in the queue goes live.

**A YouTube raid** sets goals for views, likes and comments, and by default counts what the video gains after the raid starts: a line reads `+12/50`, with the count the video already had beside it, as in `👍 Likes: +1/25 (3 before)`, and the bar measures the gain alone. An X raid counts the post's totals by default. The card always says which: a `+` before the figure means the gain since the raid started. YouTube has no link that likes or comments for you, so a YouTube card carries two buttons: **Watch, like & comment**, which opens the video, and **Subscribe**, for its channel. Comment in your own words.

YouTube's counts trail by a few minutes. A figure the bot could not read shows `?`, and a like count the video's owner hides, or comments that are turned off, show `hidden on YouTube`. A raid never ends early on a figure it could not read: then only its timer ends it.

{% hint style="success" %}
You need not link anything to help a raid: **everyone's** likes, reposts, replies, views and comments count toward the group goals.
{% endhint %}

### Start a raid

In a group whose team allows it, any member can start a raid: send `/raid` followed by the link to an X post or a YouTube video, and nothing else. The goals and the duration are the group's raid settings, and a link sent with numbers after it is refused. A new raid waits behind the one running, and the bot takes a member's raid only after a short wait since the last one.

A group can also name **raid leaders**, who may set the goals and the duration themselves: `/raid <link> 50 20 10 2h` asks for 50 likes, 20 reposts and 10 replies on an X post (views, likes and comments on a YouTube video) over two hours. A group that allows neither answers `/raid` from its team alone.

### Earn points on the raid leaderboard

To have your engagement credited to you, link your X account once: from the Verification tab on the site, as a second link if you verified another way, or by [replying with a code](../trust/verification.md#linking-x-by-replying-with-a-code) from a race that asks for X actions. Either way counts the same, and you rank on the board under your @handle. See [Player verification](../trust/verification.md).

From then on, when a raid ends the bot tallies who engaged. A raid scored before you linked is not credited afterwards:

- Like = **2** points
- Repost = **3** points
- Reply = **4** points

Check standings with `/raidboard`, which ranks X and YouTube raiders together. Points feed your global XP and unlock raid badges, listed in [Badges](../competition/badges.md).

A post raided in several groups counts once for you: each group's board credits you, but your XP and badge progress come from the post, not from each group.

Linking stays optional. Without it you still push the group goals, you just do not appear on the personal board.

### YouTube raids: link your channel

YouTube never says who watched or liked a video, so on a YouTube raid only comments are credited, to raiders whose YouTube channel is linked to their Telegram account:

1. Send `/ytlink` to the bot in a private chat. It answers with a one-time code, good for 30 minutes, and a video to comment on.
2. From your own YouTube channel, post the code as a comment under that video.
3. Send `/ytlink` again with the video's link. The bot finds your comment and ties your channel to your Telegram account. Delete the comment once it is linked.

<figure><img src="../../.gitbook/assets/help/tg-link-reply-banner.png" alt="The bot's answer to /ytlink in a private chat: the one-time code, the video to comment on, and how long the code works" width="375"><figcaption><p>Post the code as a comment from your own channel, then send /ytlink again.</p></figcaption></figure>

The bot checks at most once every 20 seconds for you. A channel already linked to another Telegram account is refused, links are checked again every 25 days, and `/unlink` removes yours, as does pressing the YouTube tile under [Linked accounts](../trust/verification.md#linked-accounts) on the site.

Each linked commenter scores **4** points for their first comment on a raided video and **1** for each of the next three, so **7** at most. The video's own channel never scores. The points, XP and raid badges go to the wallet your Telegram account is [verified](../trust/verification.md) to. A channel linked to an account with no verified wallet still shows on the board under the channel's name, but earns no XP or badges. When a raid ends with comments from no linked channel, its summary reminds the group to `/ytlink`.

## FAQ

<details>

<summary>Do I need a wallet to raid?</summary>

No. Anyone can engage with the post. Points and XP need a linked, verified wallet.

</details>

<details>

<summary>How is engagement counted?</summary>

The live card reads the post's or the video's public counts. Personal points are tallied once, when the raid ends.

</details>

<details>

<summary>Why link both X and Telegram?</summary>

It ties both identities to one wallet, so raid points and future rewards land in the right place. A second link never costs an on chain step.

</details>
