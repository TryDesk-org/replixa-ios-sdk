# Getting started

This guide takes you from an empty project to a working chat in your iOS app.

## 1. Prepare your workspace

In the Replixa dashboard:

1. Open your website's install settings and copy the **widget key**. It starts with `wk_`. It is public: it
   identifies your workspace and is safe to ship in your app.
2. Add your app's **bundle ID** (for example `com.yourcompany.yourapp`) to the workspace's list of **mobile apps**.
   The Replixa API refuses apps that are not on this list.

## 2. Add the SDK

Requirements: iOS 16.0 or later, Xcode 26 or later.

**Swift Package Manager (recommended).** In Xcode choose **File > Add Package Dependencies...**, enter
`https://github.com/TryDesk-org/replixa-ios-sdk`, pick **Up to Next Major Version** from `1.0.0` and add the
**Replixa** product to your app target.

**CocoaPods.** The CocoaPods trunk has been read-only since December 2026, so use the podspec of the release tag
(replace `<version>` with the version you want, for example `1.0.0`):

```ruby
platform :ios, '16.0'
use_frameworks!

target 'YourApp' do
  pod 'Replixa', :podspec => 'https://raw.githubusercontent.com/TryDesk-org/replixa-ios-sdk/<version>/Replixa.podspec'
end
```

Swift Package Manager is the recommended way.

The SDK needs no entries in your `Info.plist` and no extra capabilities. The photo and file pickers are the system
pickers, which need no permission prompt.

## 3. Configure at launch

SwiftUI:

```swift
import Replixa
import SwiftUI

@main
struct YourApp: App {
    init() {
        do {
            try Replixa.configure(websiteId: "YOUR_WIDGET_KEY")
        } catch {
            assertionFailure("Replixa: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup { ContentView() }
    }
}
```

UIKit:

```swift
import Replixa
import UIKit

@main
final class AppDelegate: UIResponder, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        try? Replixa.configure(websiteId: "YOUR_WIDGET_KEY")
        return true
    }
}
```

`configure` returns at once. It throws only when the key or the API URL is malformed.

## 4. Open the chat

The SDK has no floating button: open the chat from a button, menu item or row of your own.

```swift
Button("Contact support") { Replixa.openChat() }
```

`openChat()` presents the chat full screen from the top-most view controller. In UIKit you can pass the presenting
view controller: `Replixa.openChat(from: self)`.

To place the chat inside your own navigation or sheet, use `ReplixaChatView`:

```swift
NavigationLink("Contact support") { ReplixaChatView() }
```

## 5. Show an unread badge

```swift
struct SupportButton: View {
    @State private var unread = 0

    var body: some View {
        Button { Replixa.openChat() } label: {
            Label("Support", systemImage: "bubble.left")
        }
        .overlay(alignment: .topTrailing) {
            if unread > 0 { Text("\(unread)").font(.caption2).padding(4).background(.red, in: Capsule()) }
        }
        .task {
            for await count in Replixa.unreadCountUpdates { unread = count }
        }
    }
}
```

## 6. Identify your users (recommended)

When your user is signed in, pass their details so your team sees who they are. See
[Identifying users](identifying-users.md).

```swift
try await Replixa.identify(ReplixaUser(userId: user.id, email: user.email, name: user.name))
```

Call `Replixa.reset()` when they sign out.

## Next steps

- [Customizing appearance](customizing-appearance.md)
- [Welcome message](welcome-message.md)
- [Attachments](attachments.md)
- [Privacy and data](privacy-and-data.md): what to declare in App Store Connect
- [Troubleshooting](troubleshooting.md)
- [API reference](../api/README.md)
