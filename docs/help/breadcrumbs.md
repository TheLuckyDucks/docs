---
icon: bread-slice
description: Breadcrumbs, the XP you earn by chatting in a Lucky Ducks Telegram group. How you earn them, the ranks and their badges, and the games that move them.
---

# Breadcrumbs 🍞

Breadcrumbs are XP you earn by chatting in a Lucky Ducks Telegram group. Each group keeps its own count for you, so what you hold in one group has nothing to do with another.

They stand apart from every other XP: race XP, arcade XP and raid XP on X and YouTube. Nothing you do with Breadcrumbs adds to those or takes from them, and Breadcrumbs never count toward your XP on the platform.

{% hint style="info" %}
Each group's admins decide whether Breadcrumbs are on, and separately whether the games below are on. The bot also has to see the group's messages to count them, which it does as an admin of the group or with its privacy mode off. Where it cannot, only the commands answer.
{% endhint %}

## Earned and balance

Every member has two figures in each group:

- **Earned**: what chatting has paid you. It only ever goes up, and it sets your rank.
- **Balance**: what you have to play with. Games, gifts, steals and drops move only this one.

So a game never costs you a rank, and no game, gift or drop can buy you one.

## Earning by chatting

By default, and each group can set its own:

- **A text message earns 1 🍞.** Only text you write in the group counts: commands, forwarded messages, messages under 10 characters and a repeat of your own last message earn nothing.
- **One message a minute counts** at most.
- **Up to 100 🍞 a day** in each group from chatting, the day running on UTC.
- **A streak bonus**: each day in a row you chat in the group adds 10%, up to 50%. A whole day without a message starts the streak again.

## Ranks

Your rank in a group comes from what you have earned there.

| Rank              | Earned |
| ----------------- | ------ |
| 🥚 Egg            | 0      |
| 🐣 Duckling       | 50     |
| 💦 Paddler        | 250    |
| 📣 Quacker        | 1,000  |
| 🦆 Drake          | 3,000  |
| 🌿 Mallard        | 7,500  |
| 🏅 Golden Duck    | 15,000 |
| 👑 Legendary Duck | 30,000 |

Every rank from Duckling up is also a [badge](../competition/badges.md#breadcrumbs), earned in any one group. It goes to the wallet your Telegram account is [linked to](../trust/verification.md). Link it later and you receive every rank badge you have already reached the moment you link. Each is announced like any other badge: the notice on the site if you are online, and the bot's achievement post in groups that announce them.

When you reach a new rank, the bot says so in the chat. For a rank with a badge, it adds where the badge went, or, with your Telegram account not yet verified, that verifying it in the dApp brings the badge.

The bot names members by their Telegram @handle on every Breadcrumbs answer, `/top` included, which notifies them; a member with no handle is named by first name.

## Commands

In a group with Breadcrumbs on:

- **/rank**: your rank, earned, balance, streak, and the 🍞 left to the next rank. Reply to someone's message with /rank to see theirs.
- **/top**: the group's top 10.
- **/breadcrumbs** (or **/breadcrumb**): how Breadcrumbs work in this group, with its own figures, which can differ from the defaults on this page. It lists the games too when the group has them on.

All three answer right in the chat.

{% hint style="info" %}
`/breadcrumbs` answers each member once per the group's command wait. Sent again inside it, the bot stays silent, so the repeat looks ignored. The group's admins can send it at any time.
{% endhint %}

## Games

Only in a group with the games on. The figures are the defaults, and each group can set its own.

- **/dabble**: send your duck dabbling for crumbs, once every 4 hours. It usually finds 5 to 50 🍞, and your streak bonus multiplies it. 15% of the time you lose up to 20 instead, never more than you hold, and never from what you have earned or your rank.
- **/steal**: reply to someone's message. About 10 seconds later you learn how it went.
  - It works and you take 5% to 15% of what they hold, 200 🍞 at most. It fails and it backfires: you pay them the same share of yours.
  - Your first try of the day has a 40% chance, and each further try that day takes 10 points off it, so stealing a lot ends in paying out.
  - One try an hour at most. Someone just robbed is safe for 30 minutes.
  - Nobody steals or is stolen from in their first 24 hours in the group, you can only rob someone who has chatted in the last 2 days and holds something, and never yourself.
- **/give** with an amount: reply to someone's message to hand them that much of what you hold, once a minute.
- **/flip** with an amount: a coin flip. Win and you get double your bet back; lose and the bet is gone.
- **/dice** with an amount: a die. A 6 pays 3 times your bet, a 5 pays 1.5 times, a 4 returns your bet, and anything lower loses it.
- **Bets** are up to 100 🍞, one every 5 minutes, and never more than you hold.
- **Drops**: every 2 to 4 hours, in a group that has been chatting lately, a pile of 10 to 50 🍞 falls. The first to send **/grab** within 2 minutes takes it.

By default the bot deletes your game command once its answer has posted, to keep the chat tidy. If the answer cannot post, your command stays.

The group's admins have three more: **/storm** hits 3 to 5 members at random, each gaining or losing 5% to 20% of what they hold, once an hour; **/award** and **/deduct**, sent as a reply to a member, adjust that member by hand.

## Where you see them

- **In the chat**: `/rank` and `/top`, above.
- **In the dApp**: your profile shows a Breadcrumbs section once your Telegram account is linked to your wallet, with each group's balance, earned, place, streak and the 🍞 to the next rank. The [badge](../competition/badges.md) list carries the rank badges.

To receive the rank badges, verify your Telegram account in the dApp: see [Player verification](../trust/verification.md).
