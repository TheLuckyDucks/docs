---
icon: circle-check
description: Linking an off-platform identity to your wallet, what it unlocks, what it stores, and how to remove it.
---

# Player verification

Every wallet has a player profile. Verification ties that wallet to an off-platform identity as well. It is optional, and [what it unlocks](#what-verification-unlocks) is listed below.

## Profile basics: nickname and avatar

Anyone can set a **nickname** and an **avatar** on the Player page, verified or not, and both appear beside your wallet in lobbies, participant lists, leaderboards and team rosters.

- **Nickname.** A short display name. Uniqueness is not enforced, so collisions are separated by the truncated wallet shown next to it.
- **Avatar.** An image you upload. Without one you get a pattern generated from your wallet address, the same one every time.

Both live off chain on your profile and can change any time.

Sign in without a nickname and the app offers to set one, with a picture, on the spot. **Not now** closes it until you next sign in or reload. Tick **Don't show this again** before you close it and it stays away for good, on every device. Either way, the Player page is always where you set them.

<figure><img src="../../.gitbook/assets/trust/app-nickname-avatar-fields-banner.png" alt="The nickname field and the avatar upload on the Player page"><figcaption><p>Open to everyone, verified or not, and changeable any time.</p></figcaption></figure>

## What gets verified

An account with one of the providers the platform has enabled. X and Telegram are the ones most players use, and the Verification tab on the Player page is the live list, so what you see there is what is on offer.

Verifying marks the wallet as verified and gives you access to that identity's display name and avatar, which you can adopt as your profile if you like.

{% columns %}
{% column width="70%" %}

<figure><img src="../../.gitbook/assets/trust/app-verification-tab-desktop.png" alt="The verification tab on the player page listing the available providers with a link button beside each"><figcaption><p>Whichever providers the platform has enabled.</p></figcaption></figure>

{% endcolumn %}

{% column width="30%" %}

<figure><img src="../../.gitbook/assets/trust/app-verification-tab-mobile.png" alt="The verification tab on the player page listing the available providers with a link button beside each, on a phone"><figcaption><p>On a phone</p></figcaption></figure>

{% endcolumn %}
{% endcolumns %}

## When verification is offered

{% hint style="info" %}
After your first race. A brand new wallet cannot verify: the providers are listed from the start but refuse until there is a race in your history, which stops an empty wallet minting a badge and walking away.
{% endhint %}

There is no deadline. Once you qualify you can verify whenever, or never.

It happens once, off chain: you authorise the provider, the platform confirms it, and your wallet is marked verified from then on. The mark lives on your profile and shows beside your nickname in lobbies, leaderboards and rosters.

## What verification unlocks

- **Signing in without your wallet app.** A linked account signs you in instead of a signed message, which on a phone is the difference between staying in your browser and being bounced to the wallet app and back. See [Signing in with a linked account](#signing-in-with-a-linked-account).
- **[Playing without signing every action](../races/delegated-play.md).** The program refuses to grant it to an unverified wallet, for one reason: the point is not reaching for your wallet, and a linked account is what gets you back in without one.
- **Races reserved for verified players.** A creator can admit verified wallets only, which keeps throwaway wallets out without an invite list. You need to be verified to enter one, and to host one. See [Race access and gating](../races/access-and-gating.md#verified-players-only).
- **Sponsored races that ask for X actions.** A linked X account is how you prove the like, repost or reply such a race asks for. See [X actions to join](../races/advanced-options.md#x-actions-to-join).
- **An identity badge**, a green dot on your avatar that other players see on race cards and in lobbies.
- **Your Telegram handle in announcements**, for Telegram-verified players who opt in. See below.

<figure><img src="../../.gitbook/assets/trust/app-verified-badge-banner.png" alt="A lobby participant row with the green verified dot on the player's avatar"><figcaption><p>The badge travels with you: race cards, lobbies, leaderboards, rosters.</p></figcaption></figure>

## Signing in with a linked account

Your first sign-in is always the wallet, because signing a message is the only thing that proves the wallet is yours. After you have linked an account, the login screen, which **Connect Wallet** in the top bar opens, offers it as a second way in.

It resolves, it does not create: signing in with a social account finds the wallet that account is linked to, and if it is linked to nothing the platform says so rather than making an account.

Two things it deliberately cannot do. It cannot link an account, since linking starts from a wallet you have already proved you own. And it never grants an operator session; an operator signs in with their wallet.

Which accounts appear depends on the providers the platform has enabled.

This is half of playing without ever opening your wallet app. [Playing without your wallet app](../races/without-the-wallet-app.md) is the other half, and the order to do them in.

## Telegram handle in group announcements

Verify with Telegram and you can opt into showing your **handle** in the platform's Telegram announcements: wins, podiums, tournament results and similar posts.

It is off by default, and you toggle it from the Player page once Telegram-verified. On, announcements tag your `@handle` so the broadcast reaches you and your contacts; off, they use your nickname only. Flip it whenever you like, though past announcements are not rewritten.

<figure><img src="../../.gitbook/assets/trust/app-telegram-handle-toggle-banner.png" alt="The Telegram handle toggle on the Player page, switched off"><figcaption><p>Off until you turn it on, and only offered once Telegram is linked.</p></figcaption></figure>

## Privacy

The platform stores only what it needs: a stable identifier from the provider, your display name and your avatar image. It never receives your email, phone number or any other personal data, and the permission you give covers only what confirms you control the account. The [Privacy policy](../help/privacy-policy.md) covers everything else the platform keeps.

{% hint style="danger" %}
Verification has no off switch of its own. The only way to undo it is to [close your player account](../economy/refunds-and-rent.md#your-player-account-rent), which also removes every social account linked to your wallet. Link an account deliberately rather than to try it out.
{% endhint %}

## Multiple providers per wallet

You can verify with several providers at once, and the platform shows whichever identity you make primary. The verified banner on the Player page always names the account that verified your wallet, however many you link after it. Future events may reward being verified across several, but the flag itself is binary.

**Any linked account signs you in, and none of them is the primary for that.** Verify with X, link Google later, and either will do. That is the practical reason to link a second: lose access to the first and the second is still a way back into your wallet without your wallet app. Only the first link costs an on-chain transaction.

{% hint style="warning" %}
**One social account belongs to one wallet.** A wallet can carry several providers, but a given X, Telegram or Facebook account links to exactly one wallet at a time, and trying it on a second is refused while it is linked to the first. See [Removing a linked account](#removing-a-linked-account). That is what stops one person fielding several verified players in a Verified Only race.
{% endhint %}

## Linked accounts

Under the sign-in buttons on the verification tab, **Linked accounts** shows the two accounts the platform credits you through: **X**, for [races that ask for X actions](../races/advanced-options.md#x-actions-to-join) and for raids, and **YouTube**, for [YouTube raids](../help/telegram-bot.md#youtube-raids-link-your-channel). A linked one shows green with your @handle or channel name, a missing one grey, and the line under them says how to link it: X by signing in with X above, or by replying with a code from a race that asks for X actions; YouTube with `/ytlink` to the Telegram bot, from your verified Telegram account.

<figure><img src="../../.gitbook/assets/trust/app-linked-accounts-banner.png" alt="The Linked accounts section on the verification tab: an X tile in green with the player's handle beside a grey YouTube tile, and the line saying how to link YouTube"><figcaption><p>Green is linked; the line under the tiles says how to link the rest.</p></figcaption></figure>

Pressing a green tile here asks you to confirm and removes the link, as on the sign-in tiles above. See [Removing a linked account](#removing-a-linked-account).

### Linking X by replying with a code

A signed in player can link X without signing in with X, from a race that asks for X actions: pressing **Join** with no X account linked opens the **Link X** window, and the race's **X engagement required** box offers the same.

1. The window shows your own code, such as `LD-7KQ2MX`, and **Reply on X**, which opens a reply to the race's post already written: a short line in your language, and the code on the line under it.
2. Post that reply from the X account you want linked. You may change the words, as long as the code stays in it.
3. The account is linked to your wallet as soon as the reply arrives. You can close the window once it is posted: the link completes either way.

Under an "or" line, **Link X account** offers the other way, signing in with X. The code renews by itself after a while, with no countdown to watch. If several replies carry the same code, the earliest counts and a later copy links nothing. The reply also counts as that race's reply action.

A code is not offered to a wallet that already has an X account, and the link is refused when that X account belongs to another wallet or when you ask for too many codes in an hour. When no code can be given, a notification says why and the window offers **New code** to try again. Replies from a protected X account never arrive, so a protected account links only by signing in with X. An X account linked by a reply counts for races and raids alike, but does not sign you in: only a link made by signing in with X does that.

### Removing a linked account

An account you linked once your wallet was already verified is yours to remove: press its green tile on the verification tab, then confirm. That covers the sign-in tiles (GitHub, Discord, Google, Facebook, LinkedIn, Reddit and X) and the **Linked accounts** tiles, X however you linked it and YouTube.

The account that verified your wallet is the exception. Its tile stays as it is, and pressing it tells you "This account verified your wallet. To remove it, contact the team or close your player account." If the team does remove it, your wallet stays verified, and that account can never verify or link another wallet.

You can still take it off yourself by [closing your player account](../economy/refunds-and-rent.md#your-player-account-rent). That removes the verification and every social account linked to your wallet, the one that verified it included. A linked YouTube channel or EVM wallet stays, so remove those first if you want them gone too.

A removed account can be linked again later, to the same wallet or another. Until you link one again, races that ask for X actions refuse you without X, and your raid comments stop counting without YouTube.

## What verification does not do

- It does not change your race history.
- It does not give you a boost.
- It does not discount entry fees.
- It does not let the platform refund you out of band. Refunds are always on chain.
