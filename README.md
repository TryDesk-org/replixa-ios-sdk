# Replixa iOS SDK

Replixa is a customer-support platform: your team answers website chat, in-app chat and other channels from one
shared inbox. The Replixa iOS SDK adds the Replixa chat to your iOS app, connected to your Replixa workspace, with the
same conversation, team and settings as your website widget.

The SDK ships as one closed binary, `Replixa.xcframework`, attached to each
[GitHub release](https://github.com/TryDesk-org/replixa-ios-sdk/releases) of this repository. This repository holds
the package manifest, the podspec, the documentation and a sample app. It does not contain the SDK source code.

<p>
  <img src="docs/screenshots/welcome-dark.png" width="200" alt="Welcome screen, dark">
  <img src="docs/screenshots/conversation-light.png" width="200" alt="Conversation, light">
  <img src="docs/screenshots/attachments-dark.png" width="200" alt="Attachments uploading in the composer, dark">
  <img src="docs/screenshots/prechat-light.png" width="200" alt="Pre-chat form, light">
</p>

More screens in light and dark: [Screenshots](#screenshots).

## Requirements

- iOS 16.0 or later
- Xcode 26 or later (Swift 6 toolchain); the binary is built with library evolution, so newer Xcode versions can use
  it too
- A Replixa workspace, its widget key (`wk_...`) and your app's bundle ID added to the workspace's list of mobile apps

## Installation

### Swift Package Manager (recommended)

In Xcode: **File > Add Package Dependencies...**, enter

```text
https://github.com/TryDesk-org/replixa-ios-sdk
```

choose **Up to Next Major Version** from `1.0.0` and add the product **Replixa** to your app target.

Or in your own `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/TryDesk-org/replixa-ios-sdk", from: "1.0.0")
],
targets: [
    .target(name: "YourApp", dependencies: [
        .product(name: "Replixa", package: "replixa-ios-sdk")
    ])
]
```

Swift Package Manager downloads the release zip and checks it against the checksum in `Package.swift`.

### CocoaPods

Replixa is not published to the CocoaPods trunk. Point your `Podfile` at the podspec of the release tag:

```ruby
platform :ios, '16.0'
use_frameworks!

target 'YourApp' do
  pod 'Replixa', :podspec => 'https://raw.githubusercontent.com/TryDesk-org/replixa-ios-sdk/1.0.0/Replixa.podspec'
end
```

Then run `pod install`. The podspec downloads the same release zip and checks its SHA-256.

## Quick start

### 1. Configure at launch

```swift
import Replixa
import SwiftUI

@main
struct YourApp: App {
    init() {
        // Your workspace's widget key, from the Replixa dashboard. It is public; no secret ships in your app.
        try? Replixa.configure(websiteId: "YOUR_WIDGET_KEY")
    }

    var body: some Scene {
        WindowGroup { ContentView() }
    }
}
```

`configure` checks the key's shape and the API URL at once and throws `ReplixaError.invalidWebsiteId` or
`ReplixaError.insecureApiUrl`; the rest runs in the background and `ReplixaEvent.ready` is sent when it is done.

### 2. Open the chat from your own button

The SDK draws no floating button. Put the entry point wherever it fits your app:

```swift
// UIKit, or any SwiftUI button: presents the chat full screen from the top-most view controller.
Button("Help") { Replixa.openChat() }

// Or from a specific view controller:
Replixa.openChat(from: viewController)

// Close it from code (the customer can also close it with the X):
Replixa.closeChat()
```

To embed the chat in your own navigation instead, use the SwiftUI view:

```swift
NavigationLink("Help") { ReplixaChatView() }

// In a sheet you present yourself:
.sheet(isPresented: $showChat) {
    ReplixaChatView(onClose: { showChat = false })
}
```

Show an unread badge on your button:

```swift
.task {
    for await count in Replixa.unreadCountUpdates { unread = count }
}
```

### 3. Identify your signed-in user

```swift
let result = try await Replixa.identify(ReplixaUser(
    userId: user.id,
    email: user.email,
    name: user.name,
    signature: signatureFromYourServer,   // HMAC-SHA256, computed on YOUR server
    signatureTs: signedAt                  // Unix seconds the server signed at
))
// result.verified is true when the signature matched.

Replixa.setCustomData(["plan": "pro", "seats": 3, "trial": false])
```

Without a signature the user's details are stored as unverified. Never put your workspace's identity secret in the
app. See [Identifying users](docs/guides/identifying-users.md).

On logout:

```swift
Replixa.reset()
```

### 4. Options

```swift
try Replixa.configure(
    websiteId: "YOUR_WIDGET_KEY",
    options: ReplixaOptions(
        colorScheme: .system,                             // .workspace (default), .system, .light or .dark
        locale: "en",                                     // nil = device locale
        logLevel: .warning,                               // .none, .error, .warning (default), .info, .debug
        welcomeMessage: "Hi! Ask us anything about your order."
    )
)
```

| Option | Default | What it does |
| --- | --- | --- |
| `apiUrl` | `https://api.replixa.io/v1` | Replixa API. HTTPS only. You normally leave it as is. |
| `colorScheme` | `.workspace` | `.workspace` follows the colour mode set in your widget settings; `.system` follows the device; `.light` / `.dark` force one. |
| `locale` | `nil` | BCP 47 language of the chat and the session; `nil` uses the device language. |
| `logLevel` | `.warning` | How much the SDK logs. Tokens, signatures and message text are never logged. |
| `welcomeMessage` | `nil` | First bubble of the conversation and second line of the welcome screen, used only when your workspace has no welcome message of its own. |

### 5. Theming and dark mode

The chat takes its look from your workspace's widget settings in the Replixa dashboard, so the app and the website
widget match without code: accent colour (buttons, your customer's bubbles; text on the accent is picked for 4.5:1
contrast), header (agent or workspace), team photos, reply-time line, welcome texts, whether files are allowed and
the light or dark mode. Change them in the dashboard; apps pick them up on the next launch or foreground.

`ReplixaOptions.colorScheme` lets the app override the colour mode. The chat supports Dynamic Type, VoiceOver and
Reduce Motion, and its layout is ready for right-to-left languages. See
[Customizing appearance](docs/guides/customizing-appearance.md).

### 6. Events

```swift
let subscription = Replixa.addListener { event in
    switch event {
    case .messageReceived(let preview): showInAppBanner(preview.senderName, preview.text)
    case .unreadChanged(let count): badge = count
    case .error(let error): log(error)
    default: break
    }
}
// Keep `subscription` alive for as long as you want events; call subscription.cancel() to stop.
```

## Screenshots

| | Dark | Light |
| --- | --- | --- |
| Welcome | <img src="docs/screenshots/welcome-dark.png" width="220" alt="Welcome, dark"> | <img src="docs/screenshots/welcome-light.png" width="220" alt="Welcome, light"> |
| Conversation | <img src="docs/screenshots/conversation-dark.png" width="220" alt="Conversation, dark"> | <img src="docs/screenshots/conversation-light.png" width="220" alt="Conversation, light"> |
| Attachments | <img src="docs/screenshots/attachments-dark.png" width="220" alt="Attachments, dark"> | <img src="docs/screenshots/attachments-light.png" width="220" alt="Attachments, light"> |
| Pre-chat form | <img src="docs/screenshots/prechat-dark.png" width="220" alt="Pre-chat, dark"> | <img src="docs/screenshots/prechat-light.png" width="220" alt="Pre-chat, light"> |
| Offline | <img src="docs/screenshots/offline-dark.png" width="220" alt="Offline, dark"> | <img src="docs/screenshots/offline-light.png" width="220" alt="Offline, light"> |

Screenshots use sample data and the default accent colour; your chat uses your workspace's settings.

## What is in 1.0

- One conversation per user, like the website widget: welcome screen, pre-chat form, conversation, typing,
  delivery states, attachments (images and PDF), offline queue and reconnect, unread count, events.
- Not yet: push notifications, a list of past conversations, the help center and read receipts. See the
  [changelog](CHANGELOG.md).

## Privacy and data

The SDK sends to the Replixa service only the data needed to provide chat: messages, attachments, visitor
identifiers, and the device and app information you configure. All traffic uses TLS. The SDK does not track users,
uses no advertising identifier and has no third-party analytics.

`Replixa.xcframework` includes an Apple privacy manifest (`PrivacyInfo.xcprivacy`). You are responsible for
disclosing this processing in your app's privacy notice and App Store privacy details. See
[Privacy and data](docs/guides/privacy-and-data.md) for the data types to declare.

## Documentation

- Guides: [Getting started](docs/guides/getting-started.md) ·
  [Identifying users](docs/guides/identifying-users.md) ·
  [Customizing appearance](docs/guides/customizing-appearance.md) ·
  [Welcome message](docs/guides/welcome-message.md) ·
  [Attachments](docs/guides/attachments.md) ·
  [Privacy and data](docs/guides/privacy-and-data.md) ·
  [Troubleshooting](docs/guides/troubleshooting.md)
- [API reference](docs/api/README.md): every public type, method, property and option
- [Sample app](Example/README.md)
- [Changelog](CHANGELOG.md)

## Support

Questions and bug reports: support@replixa.io. Security issues: see [SECURITY.md](SECURITY.md).

## License

The SDK (`Replixa.xcframework`) is proprietary and licensed under the [Replixa SDK License](LICENSE). Third-party
notices are in [NOTICES](NOTICES). The sample app in `Example/` and the code snippets in the documentation are
licensed under the [MIT License](LICENSE-SAMPLES).

Replixa™ is a trademark of Replixa FZE.
