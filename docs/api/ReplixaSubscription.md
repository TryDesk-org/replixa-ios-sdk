# ReplixaSubscription

```swift
public final class ReplixaSubscription: Sendable
```

Returned by [`Replixa.addListener(_:)`](Replixa.md#addlistener_). The handler runs for as long as the subscription
exists. Releasing every reference to it, or calling `cancel()`, stops the handler. It has no public initializer.

## Methods

### cancel()

```swift
public func cancel()
```

Stops the handler. Calling it more than once is harmless.

## Example

```swift
@MainActor
final class SupportBadge: ObservableObject {
    @Published var count = 0
    private var subscription: ReplixaSubscription?

    func start() {
        subscription = Replixa.addListener { [weak self] event in
            if case .unreadChanged(let count) = event { self?.count = count }
        }
    }

    func stop() {
        subscription?.cancel()
        subscription = nil
    }
}
```
