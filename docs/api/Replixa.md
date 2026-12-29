# Replixa

```swift
public enum Replixa
```

The SDK entry point. `Replixa` is a namespace of static members on top of one shared [`ReplixaClient`](ReplixaClient.md)
(`Replixa.client`). Apps that do not want a shared instance (for example in unit tests) can create their own
`ReplixaClient`.

**Call order.** `configure`, `setCustomData` and `reset` return at once and run in the background, one after
another, in the order you call them. `identify` first waits for every call made before it, so this is safe:

```swift
try Replixa.configure(websiteId: "YOUR_WIDGET_KEY")
Replixa.setCustomData(["plan": "pro"])
try await Replixa.identify(ReplixaUser(userId: user.id, email: user.email))
```

## Topics

- [Properties](#properties): `version`, `client`, `unreadCount`, `unreadCountUpdates`, `events`
- [Setup](#setup): `configure(websiteId:options:)`
- [Users](#users): `identify(_:)`, `setCustomData(_:)`, `reset()`
- [Presenting the chat](#presenting-the-chat): `openChat(from:)`, `closeChat()`
- [Events](#events): `addListener(_:)`

## Properties

### version

```swift
public static let version: String
```

Semantic version of the SDK, for example `"1.0.0"`. Sent to the Replixa API with every request.

### client

```swift
public static let client: ReplixaClient
```

The client behind the facade. `ReplixaChatView()` and `openChat(from:)` show this client's chat.

### unreadCount

```swift
public static var unreadCount: Int { get }
```

Number of workspace messages that arrived while the chat was not on screen. Showing the chat sets it to 0. The last
message seen is remembered per widget key, so messages are not counted twice after a relaunch. Synchronous; any
thread.

### unreadCountUpdates

```swift
public static var unreadCountUpdates: AsyncStream<Int> { get }
```

A new stream of unread count changes on every access. It yields the current value first, then every change; if you
read slowly only the newest value is kept.

```swift
.task {
    for await count in Replixa.unreadCountUpdates { badge = count }
}
```

### events

```swift
public static var events: AsyncStream<ReplixaEvent> { get }
```

A new stream of [`ReplixaEvent`](ReplixaEvent.md)s on every access. It delivers events sent after you start
listening; past events are not replayed. Subscribe before `configure` if you want `.ready`.

## Setup

### configure(websiteId:options:)

```swift
public static func configure(websiteId: String, options: ReplixaOptions = ReplixaOptions()) throws
```

Sets the workspace the SDK talks to and its options. Call it once at launch, before any other call.

| Parameter | Description |
| --- | --- |
| `websiteId` | Your workspace's public widget key: `wk_` followed by 8 to 32 lower-case hexadecimal characters. It is not a secret. |
| `options` | See [`ReplixaOptions`](ReplixaOptions.md). Default: all defaults. |

**Throws** synchronously:

- [`ReplixaError.invalidWebsiteId`](ReplixaError.md) when the key does not have the shape above;
- [`ReplixaError.insecureApiUrl`](ReplixaError.md) when `options.apiUrl` is not `https` (`http` is accepted only for
  `localhost`).

Then it returns and applies the configuration in the background; `ReplixaEvent.ready` is sent when it is done. It
does not start a visitor session: that happens when the customer writes or you call `identify`. Messages that were
still queued from an earlier launch are sent again.

Calling it again with the same key and API URL keeps the session and updates the options. Calling it with another
key or API URL closes the connection and forgets everything held in memory for the previous key; data stored for the
previous key stays in its own storage slot and is never sent to another workspace.

Any thread.

## Users

### identify(_:)

```swift
@discardableResult
public static func identify(_ user: ReplixaUser) async throws -> IdentifyResult
```

Links the chat to your signed-in user. Starts a visitor session if there is none.

| Parameter | Description |
| --- | --- |
| `user` | The user's details and, for a verified contact, the signature from your server. See [`ReplixaUser`](ReplixaUser.md). |

**Returns** an [`IdentifyResult`](IdentifyResult.md): `verified` is true when the signature matched;
`ignoredFields` lists fields that were dropped because they were invalid (invalid fields never throw).

**Throws** [`ReplixaError`](ReplixaError.md): `.notConfigured`, `.network`, `.server(status:code:message:)` or
`.verificationRequired` (a new visitor was needed and the bot check could not be completed).

If this device's visitor is already verified as another person, the SDK starts a new visitor and identifies again
automatically. After a new visitor is created later (for example after the workspace revoked the old one) the
identity is sent again automatically.

Any thread. See [Identifying users](../guides/identifying-users.md).

### setCustomData(_:)

```swift
public static func setCustomData(_ data: [String: ReplixaValue])
```

Adds custom data to the contact, shown to your team in the Replixa inbox. Values are strings (up to 500 characters),
numbers or booleans; keys are 1 to 64 characters. Invalid entries are dropped. New keys are merged into the data set
before. Sent now if a visitor session exists, otherwise with the next one.

```swift
Replixa.setCustomData(["plan": "pro", "seats": 3, "trial": false])
```

Returns at once; any thread.

### reset()

```swift
public static func reset()
```

Logout. Forgets the visitor of the current widget key: its token in the Keychain, the conversation in memory, queued
messages, custom data and the unread count. The next message or `identify` starts a new visitor. Call it when your
user signs out.

Returns at once; any thread.

## Presenting the chat

Available on iOS (UIKit and SwiftUI).

### openChat(from:)

```swift
@MainActor
public static func openChat(from viewController: UIViewController? = nil)
```

Presents the chat full screen.

| Parameter | Description |
| --- | --- |
| `viewController` | The view controller to present from. Default `nil`: the top-most view controller of the key window. |

Does nothing if the chat is already open or no view controller can present it. The presentation is not animated
when Reduce Motion is on. `ReplixaEvent.chatOpened` is sent when the chat is on screen.

```swift
Button("Help") { Replixa.openChat() }
```

### closeChat()

```swift
@MainActor
public static func closeChat()
```

Dismisses the chat opened with `openChat(from:)`. Does nothing otherwise. The customer can also close it with the
close button.

## Events

### addListener(_:)

```swift
public static func addListener(
    _ handler: @escaping @MainActor @Sendable (ReplixaEvent) -> Void
) -> ReplixaSubscription
```

Calls `handler` on the main actor for every [`ReplixaEvent`](ReplixaEvent.md) until the returned
[`ReplixaSubscription`](ReplixaSubscription.md) is cancelled or released. Keep a reference to the subscription.

```swift
subscription = Replixa.addListener { event in
    if case .messageReceived(let preview) = event { showBanner(preview.text) }
}
```
