---
icon: chart-pie
description: Winner Takes All or Podium Split, what each one pays, and why there are never any ties.
---

# Race modes

Two payout modes, picked when the race is created.

{% tabs %}
{% tab title="Winner Takes All (WTA)" %}
First place takes the whole prize pool, minus fees. Everyone else gets nothing.

WTA is the canonical mode. Reach for it when you want the simplest payout, one winner and everyone else chasing that slot, or when the entry fee is large enough that splitting it three ways would leave podium places feeling thin.

A 5 player race with a 0.1 SOL entry fee has a 0.5 SOL pool. At a 7.5% platform fee and with no jackpot fee, the winner receives about 0.46 SOL.
{% endtab %}

{% tab title="Podium Split" %}
The pool is divided between the top three, in shares the race's creator chooses. The create form suggests the platform's current split, and the creator can change it within these rules:

- Whole percentages that add up to 100.
- 1st gets at least as much as 2nd, and 2nd at least as much as 3rd.
- 2nd gets at least 1%. 3rd can get 0%, and then third place is paid no SOL or tokens.

On the create form the shares are behind the settings button beside the race mode. They open by themselves while the shares do not add up to 100% or 2nd is at 0%, and stay open until that is fixed.

The split is fixed when the race is created, and the race's details show what each place is paid. It needs at least 3 players.

Reach for it when you want more players to leave with something, or when the entry fee is moderate enough that three smaller payouts still matter.

A 10 player race with a 0.05 SOL entry fee has a 0.5 SOL pool. At a 10% platform fee, with no jackpot fee and a 50, 30 and 20 split, the three places receive 0.225, 0.135 and 0.09 SOL.
{% endtab %}
{% endtabs %}

The fee on a real race depends on its entry fee, and a race can also pay a jackpot fee. [Fees and prizes](../economy/fees-and-prizes.md) has both.

<figure><img src="../../.gitbook/assets/races/app-race-cards-modes-banner.png" alt="Two race cards side by side, one badged Winner Takes All and one badged Podium Split"><figcaption><p>The mode is on the card, before you open the race.</p></figcaption></figure>

## Choosing between them

WTA is the sharper rush: one winner, total commitment. Podium Split pays out more often for less each time. Neither is better, and communities land differently: some run WTA only, others switch by lobby size.

## What if there are ties?

{% hint style="info" %}
There are none. The on chain seed produces a strict order, so two ducks can look level and the contract still has one winner.
{% endhint %}

## Refunds

If a race never finalizes, whether the oracle stuck or the lobby never reached 2 players in WTA or 3 in Podium Split, every participant can claim a full refund. Your fee is never held hostage by a stuck race. See [Refunds and rent](../economy/refunds-and-rent.md).
