# MessagePreview

```swift
public struct MessagePreview: Sendable, Hashable
```

Short form of a message from your team, delivered with
[`ReplixaEvent.messageReceived`](ReplixaEvent.md). Use it for your own in-app banner. It has no public initializer.

## Properties

| Property | Type | Description |
| --- | --- | --- |
| `senderName` | `String?` | The operator's name, or the workspace name when operators are hidden; `nil` when unknown. |
| `text` | `String` | The first 120 characters of the message, as plain text (formatting not rendered). |
| `hasAttachments` | `Bool` | `true` when the message has files or images. |
| `createdAt` | `Date` | When the message was sent. |

## Example

```swift
if case .messageReceived(let preview) = event {
    let body = preview.text.isEmpty && preview.hasAttachments ? "Sent an attachment" : preview.text
    banner.show(title: preview.senderName ?? "Support", text: body)
}
```
