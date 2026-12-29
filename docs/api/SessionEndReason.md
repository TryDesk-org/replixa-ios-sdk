# SessionEndReason

```swift
public enum SessionEndReason: Sendable, Hashable
```

Why the visitor session ended without your app asking for it. Delivered as
[`ReplixaError.sessionEnded(_:)`](ReplixaError.md) in a [`ReplixaEvent.error`](ReplixaEvent.md) event; the chat
screen shows the matching state itself.

## Cases

| Case | Meaning | What to do |
| --- | --- | --- |
| `visitorRevoked` | The visitor token was revoked, rotated or expired. | Nothing: the next message starts a new visitor, and the identity you passed to `identify` is sent again. |
| `widgetDisabled` | Your workspace turned the chat off, or removed this app. | Check the widget settings and the mobile apps list in the Replixa dashboard. |
| `appNotAllowed` | The Replixa API refused this app: its bundle ID is not in the workspace's mobile apps list. | Add the app's bundle ID in the Replixa dashboard. |

## Example

```swift
if case .error(.sessionEnded(.appNotAllowed)) = event {
    assertionFailure("Add this bundle ID to the workspace's mobile apps in Replixa")
}
```
