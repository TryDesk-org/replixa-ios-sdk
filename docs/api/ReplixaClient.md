# ReplixaClient

```swift
public actor ReplixaClient
```

The visitor client behind the [`Replixa`](Replixa.md) facade: session, identity, conversation, messages, realtime
connection, offline queue and unread count. `Replixa.client` is the shared instance; create your own where a
singleton is unwanted, for example to test your own integration code without touching the shared state.

One instance serves one widget key at a time. The chat UI (`ReplixaChatView`, `Replixa.openChat`) always shows
`Replixa.client`.

Unlike the facade, the client's methods are `async` and run when you await them (there is no background call queue).

## Initializer

```swift
public init()
```

A client with the default networking (`URLSession`, ephemeral, no cookies) and Keychain storage for the visitor token.

## Methods

### configure(websiteId:options:)

```swift
public func configure(websiteId: String, options: ReplixaOptions = ReplixaOptions()) async throws
```

Same rules as [`Replixa.configure(websiteId:options:)`](Replixa.md#configurewebsiteidoptions), but waits until the
configuration is applied. Throws `ReplixaError.invalidWebsiteId` or `ReplixaError.insecureApiUrl`. Emits `.ready`.

### identify(_:)

```swift
@discardableResult
public func identify(_ user: ReplixaUser) async throws -> IdentifyResult
```

See [`Replixa.identify(_:)`](Replixa.md#identify_).

### setCustomData(_:)

```swift
public func setCustomData(_ data: [String: ReplixaValue]) async
```

See [`Replixa.setCustomData(_:)`](Replixa.md#setcustomdata_). Returns once the data is merged and, if a session
exists, sent.

### reset()

```swift
public func reset() async
```

See [`Replixa.reset()`](Replixa.md#reset).

## Nonisolated members

These can be used without `await`, from any thread.

```swift
public nonisolated var unreadCount: Int { get }
public nonisolated var unreadCountUpdates: AsyncStream<Int> { get }
public nonisolated var events: AsyncStream<ReplixaEvent> { get }
public nonisolated func addListener(
    _ handler: @escaping @MainActor @Sendable (ReplixaEvent) -> Void
) -> ReplixaSubscription
```

Same behaviour as the facade members of the same names ([`Replixa`](Replixa.md#properties)).

## Example

```swift
let client = ReplixaClient()
try await client.configure(websiteId: "YOUR_TEST_WIDGET_KEY")
let result = try await client.identify(ReplixaUser(userId: "test-user", email: "test@example.com"))
await client.reset()
```

Use test workspaces and test data with your own clients. A client created this way stores its visitor token in the
same Keychain slot as `Replixa.client` for the same widget key, so call `reset()` when your test is done.
