# Replixa iOS SDK API reference

Version 1.0.0. Module: `Replixa` (`import Replixa`). iOS 16.0 or later.

This reference lists every public type, method, property and option of the SDK. It is written from the SDK's public
interface and its documentation comments; the same content is in Xcode's Quick Help and in the DocC archive of each
release.

## Essentials

| Type | Kind | Summary |
| --- | --- | --- |
| [`Replixa`](Replixa.md) | enum (namespace) | The entry point: configure, identify, open the chat, unread count, events. |
| [`ReplixaOptions`](ReplixaOptions.md) | struct | Options of `configure`: API URL, colour scheme, locale, log level, welcome message. |
| [`ReplixaColorScheme`](ReplixaColorScheme.md) | enum | Colour scheme of the chat screens. |
| [`ReplixaLogLevel`](ReplixaLogLevel.md) | enum | Log verbosity. |

## Users

| Type | Kind | Summary |
| --- | --- | --- |
| [`ReplixaUser`](ReplixaUser.md) | struct | The signed-in user of your app, passed to `identify`. |
| [`ReplixaValue`](ReplixaValue.md) | enum | A custom data value: string, number or boolean. |
| [`IdentifyResult`](IdentifyResult.md) | struct | Result of `identify`: verified or not, fields that were dropped. |

## Chat UI

| Type | Kind | Summary |
| --- | --- | --- |
| [`ReplixaChatView`](ReplixaChatView.md) | SwiftUI view | The chat as a view you embed or present yourself. |
| [`Replixa.openChat(from:)` / `Replixa.closeChat()`](Replixa.md#presenting-the-chat) | static methods | Present and dismiss the chat full screen. |

## Events and unread

| Type | Kind | Summary |
| --- | --- | --- |
| [`ReplixaEvent`](ReplixaEvent.md) | enum | Events the SDK reports to your app. |
| [`MessagePreview`](MessagePreview.md) | struct | Short form of a workspace message, for banners. |
| [`ReplixaSubscription`](ReplixaSubscription.md) | class | Keeps an `addListener` handler alive. |
| [`SessionEndReason`](SessionEndReason.md) | enum | Why a visitor session ended without your app asking. |

## Errors

| Type | Kind | Summary |
| --- | --- | --- |
| [`ReplixaError`](ReplixaError.md) | enum | Errors thrown by the SDK and reported in `.error` events. |

## Advanced

| Type | Kind | Summary |
| --- | --- | --- |
| [`ReplixaClient`](ReplixaClient.md) | actor | The client behind the `Replixa` facade; create your own instance for tests. |

## Concurrency at a glance

- The SDK is built with Swift 6 strict concurrency. Every public type is `Sendable`.
- `Replixa.configure`, `setCustomData` and `reset` can be called from any thread. They return at once and are applied
  in the order you call them; `identify` waits for the calls made before it.
- `Replixa.openChat(from:)`, `Replixa.closeChat()` and `ReplixaChatView` are main-actor APIs.
- `addListener` handlers run on the main actor.
- `ReplixaClient` is an actor: its methods are `async`; `unreadCount`, `unreadCountUpdates`, `events` and
  `addListener` are `nonisolated` and synchronous.

## Not in 1.0

There is no public API for push notifications, a list of past conversations, the help center or read receipts in
1.0. They will be added in a minor release, never as placeholder APIs.
