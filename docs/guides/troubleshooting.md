# Troubleshooting

## `configure` throws `invalidWebsiteId`

The widget key must be `wk_` followed by 8 to 32 lower-case hexadecimal characters. Copy it again from your
website's install settings in the Replixa dashboard; check for spaces or upper-case letters. The sample app does not
call `configure` until you replace its `YOUR_WIDGET_KEY` placeholder.

## The chat cannot start, or you get `.sessionEnded(.appNotAllowed)`

The Replixa API accepts only apps whose **bundle ID** is in your workspace's list of mobile apps. Add the exact
bundle ID (it is case-sensitive) in the Replixa dashboard. Debug and release builds with different bundle IDs each
need their own entry.

## `.sessionEnded(.widgetDisabled)`

The chat was turned off for the workspace, or this app was removed from the mobile apps list. Check the widget
settings.

## `verificationRequired`

When a new visitor is created, the SDK runs an automatic, invisible bot check. It failed or timed out, usually
because of a poor connection. Ask the customer to try again in a moment. Returning visitors are never checked.

## `identify` returns `verified == false`

- Check that your server signs `"v1\n" + userId + "\n" + email + "\n" + signatureTs` with the identity secret of
  the **same workspace** as the widget key.
- Sign the email trimmed and lower-cased, and the `userId` exactly as you pass it to the SDK.
- `signatureTs` is in seconds, not milliseconds. A signature older than 24 hours or more than 5 minutes in the future
  is refused: create a new one.
- Look at `result.ignoredFields`: a signature is dropped when the email is invalid.

See [Identifying users](identifying-users.md).

## The previous user's conversation is visible after sign-out

Call `Replixa.reset()` in your sign-out code.

## Messages show "Waiting for network"

The device is offline or cannot reach Replixa. Messages are queued and sent in order when the connection is back;
nothing needs to be done. A message that could not be sent shows "Not sent. Tap to retry".

## `openChat()` does nothing

- It does nothing while the chat is already open.
- It needs a view controller to present from. Call it after your first screen is on screen, or pass one:
  `Replixa.openChat(from: viewController)`.
- Call it on the main actor (for example from a button action).

## The unread badge does not change

- Listen with `for await count in Replixa.unreadCountUpdates` or `Replixa.addListener`, and keep the task or the
  `ReplixaSubscription` alive.
- Messages that arrive while the chat is on screen are not counted; showing the chat sets the count to 0.

## No `.ready` event

`Replixa.events` and `addListener` deliver events sent after you subscribed. Subscribe before calling `configure`.

## Colours do not match your settings

With the default `colorScheme: .workspace` the chat follows your widget settings. A value of `.system`, `.light` or
`.dark` overrides the colour mode. Dashboard changes reach the app on the next launch or foreground.

## Swift Package Manager: checksum mismatch

Xcode refuses a downloaded binary whose checksum differs from `Package.swift`. Use a released version tag (for
example `from: "1.0.0"`), not a branch, then choose **File > Packages > Reset Package Caches**.

## Still stuck

Email support@replixa.io with the SDK version (`Replixa.version`), the iOS version, what you expected and what
happened. Never send your identity secret.
