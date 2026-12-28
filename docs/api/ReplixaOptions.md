# ReplixaOptions

```swift
public struct ReplixaOptions: Sendable, Hashable
```

Options of [`Replixa.configure(websiteId:options:)`](Replixa.md#configurewebsiteidoptions).

```swift
try Replixa.configure(
    websiteId: "YOUR_WIDGET_KEY",
    options: ReplixaOptions(colorScheme: .system, welcomeMessage: "Hi! Ask us anything about your order.")
)
```

## Initializer

```swift
public init(
    apiUrl: URL = ReplixaOptions.stagingApiUrl,
    colorScheme: ReplixaColorScheme = .workspace,
    locale: String? = nil,
    logLevel: ReplixaLogLevel = .warning,
    welcomeMessage: String? = nil
)
```

Every parameter has a default; pass only what you change.

## Properties

### apiUrl

```swift
public var apiUrl: URL
```

Replixa API base URL, including `/v1`. Default: `https://api.replixa.io/v1`. HTTPS only; `http` is accepted only for
`localhost`. `configure` throws `ReplixaError.insecureApiUrl` otherwise. You normally leave the default.

### colorScheme

```swift
public var colorScheme: ReplixaColorScheme
```

Colours of the chat screens. Default `.workspace`: the colour mode set in your workspace's widget settings. See
[`ReplixaColorScheme`](ReplixaColorScheme.md).

### locale

```swift
public var locale: String?
```

BCP 47 language tag for the chat and the visitor session, for example `"en"` or `"en-GB"`. Default `nil`: the
device's language.

### logLevel

```swift
public var logLevel: ReplixaLogLevel
```

How much the SDK logs. Default `.warning`. Tokens, signatures and message text are never logged. In 1.0 the SDK writes almost no log messages; the level is kept for the diagnostics of later versions. See
[`ReplixaLogLevel`](ReplixaLogLevel.md).

### welcomeMessage

```swift
public var welcomeMessage: String?
```

Text of the first bubble of the conversation and of the welcome screen's second line, used only when your workspace
has no welcome message of its own. The welcome message set in the Replixa dashboard always wins when there is one.
When neither is set, the chat shows "How can we help you?". Plain text, shown as is (not translated). The bubble is
shown only on the device; it is never sent as a message. See [Welcome message](../guides/welcome-message.md).

## Type properties

### stagingApiUrl

```swift
public static let stagingApiUrl: URL
```

The default API URL, `https://api.replixa.io/v1`; the default value of `apiUrl`.
