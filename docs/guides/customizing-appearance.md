# Customizing appearance

The chat takes its look from your workspace's **widget settings** in the Replixa dashboard, so your app and your
website widget match without code. Changes in the dashboard reach apps on their next launch or when they come back
to the foreground; you do not need to ship a new build.

## From the dashboard

| Setting | Effect in the app |
| --- | --- |
| Accent colour | Buttons, the send button, your customer's bubbles and highlights. The text colour on the accent is chosen automatically for a contrast of at least 4.5:1. |
| Conversation header | Shows the agent who replies (default) or always your workspace's name and logo. |
| Logo and team | Workspace logo on the welcome screen; operator photos or initials. |
| Greeting and welcome message | The welcome screen's texts and the first bubble of the conversation. See [Welcome message](welcome-message.md). |
| Reply time and online status | The "We typically reply in..." line and the online dot. |
| Require email | Shows the pre-chat form (name, email, question) before the first message. |
| Allow files | Shows or hides the attach button. See [Attachments](attachments.md). |
| Colour mode | Light, dark or following the system. |

## Light and dark mode from code

`ReplixaOptions.colorScheme` decides the colours of the chat:

```swift
try Replixa.configure(
    websiteId: "YOUR_WIDGET_KEY",
    options: ReplixaOptions(colorScheme: .system)
)
```

| Value | Result |
| --- | --- |
| `.workspace` (default) | Uses the colour mode in your widget settings. |
| `.system` | Follows the device's appearance, like most iOS apps. |
| `.light` / `.dark` | Always light / always dark, for apps with a fixed appearance. |

If your app lets users pick a theme, map it to `.light`, `.dark` or `.system` and call `configure` again with the
same widget key; the session is kept and the new option is used the next time the chat is shown.

## Presentation

- `Replixa.openChat()` presents the chat full screen with its own header and close button.
- `ReplixaChatView` can be pushed in a `NavigationStack` or shown in a sheet you present; pass `onClose` to control
  what the close button does.

## Accessibility

Built in, nothing to configure:

- **Dynamic Type**: all text scales, up to the accessibility sizes.
- **VoiceOver**: every control and message has a label; delivery states are read as words, not only shown as icons.
- **Touch targets**: at least 44 by 44 points.
- **Reduce Motion**: animations stop; the full-screen presentation is not animated.
- **Right-to-left**: the layout uses leading and trailing edges.

## Fonts

The chat uses the Inter typeface, bundled in the SDK and registered for its own screens only. It does not change
your app's fonts and needs no `Info.plist` entry.

## Not customizable in 1.0

Individual colours, corner radii and fonts beyond the accent colour and colour mode cannot be changed from code.
