# ReplixaChatView

```swift
public struct ReplixaChatView: View
```

The Replixa chat as a SwiftUI view: welcome screen, pre-chat form, conversation, attachments, connection banners and
errors. Embed it in your own navigation or sheet, or use [`Replixa.openChat(from:)`](Replixa.md#openchatfrom), which
presents this view full screen.

It shows the chat of [`Replixa.client`](Replixa.md#client); call `Replixa.configure` before showing it. Colours
follow [`ReplixaOptions.colorScheme`](ReplixaOptions.md#colorscheme) and your workspace's settings; text scales with
Dynamic Type; motion stops with Reduce Motion; the layout uses leading and trailing edges (right-to-left ready).

Main actor (it is a SwiftUI `View`). Available on iOS.

## Initializer

```swift
public init(onClose: (@MainActor () -> Void)? = nil)
```

| Parameter | Description |
| --- | --- |
| `onClose` | Runs when the customer taps the close button. Default `nil`: the view dismisses itself from its presentation (SwiftUI `dismiss`). |

## Property

```swift
public var body: some View { get }
```

## Examples

In a navigation stack:

```swift
NavigationLink("Help") { ReplixaChatView() }
```

In a sheet you control:

```swift
@State private var showChat = false

var body: some View {
    Button("Help") { showChat = true }
        .sheet(isPresented: $showChat) {
            ReplixaChatView(onClose: { showChat = false })
        }
}
```

While the view is on screen, new messages are not counted as unread and `ReplixaEvent.chatOpened` /
`ReplixaEvent.chatClosed` are sent when it appears and disappears.
