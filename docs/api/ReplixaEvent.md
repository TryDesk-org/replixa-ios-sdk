# ReplixaEvent

```swift
public enum ReplixaEvent: Sendable, Hashable
```

Events the SDK reports to your app, through [`Replixa.addListener(_:)`](Replixa.md#addlistener_) or
[`Replixa.events`](Replixa.md#events).

## Cases

| Case | When |
| --- | --- |
| `ready` | `configure` was applied; the SDK is usable. |
| `chatOpened` | The chat came on screen (`openChat` or `ReplixaChatView`). |
| `chatClosed` | The chat left the screen. |
| `messageReceived(MessagePreview)` | A new message from your team arrived while the app is running. See [`MessagePreview`](MessagePreview.md). |
| `unreadChanged(Int)` | The unread count changed; the payload is the new count. |
| `error(ReplixaError)` | Something failed in the background, for example a message rejected for good (`.messageFailed`) or a session the server ended (`.sessionEnded`). See [`ReplixaError`](ReplixaError.md). |

## Example

```swift
let subscription = Replixa.addListener { event in
    switch event {
    case .ready: break
    case .chatOpened, .chatClosed: break
    case .messageReceived(let preview):
        // Show your own in-app banner when the chat is not open.
        banner.show(title: preview.senderName ?? "Support", text: preview.text)
    case .unreadChanged(let count):
        badge = count
    case .error(let error):
        logger.error("Replixa: \(String(describing: error))")
    }
}
```

Or with a stream:

```swift
Task {
    for await event in Replixa.events { handle(event) }
}
```
