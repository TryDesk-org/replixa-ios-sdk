# Changelog

All notable changes to the Replixa iOS SDK. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/)
and versions follow [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - Unreleased

First public release.

### Added

- `Replixa.xcframework`: one closed binary framework for iOS 16 and later, installed with Swift Package Manager or
  CocoaPods. Includes an Apple privacy manifest.
- Setup: `Replixa.configure(websiteId:options:)` with `ReplixaOptions` (`apiUrl`, `colorScheme`, `locale`,
  `logLevel`, `welcomeMessage`).
- Users: `Replixa.identify(_:)` with `ReplixaUser` (user ID, email, name, phone, avatar URL, server-side signature),
  `Replixa.setCustomData(_:)` and `Replixa.reset()` for logout.
- Chat UI: `Replixa.openChat(from:)`, `Replixa.closeChat()` and the embeddable SwiftUI `ReplixaChatView`. Welcome
  screen, pre-chat form when the workspace asks for an email, conversation with typing indicator, delivery states and
  day separators, attachments (PNG, JPEG, GIF, WebP, PDF) with upload progress, retry and remove, connection banners
  (offline, reconnecting, back online) and error screens.
- Theming from the workspace's widget settings (accent colour, header, team photos, welcome texts, colour mode),
  light and dark, Dynamic Type, VoiceOver, Reduce Motion, right-to-left ready layout.
- Welcome message as the first bubble of the conversation; `ReplixaOptions.welcomeMessage` is used when the workspace
  has none of its own.
- Reliability: messages written offline are queued and sent in order when the connection is back (each message is
  sent once); the realtime connection reconnects with backoff.
- Unread count (`Replixa.unreadCount`, `Replixa.unreadCountUpdates`) and host events (`Replixa.addListener(_:)`,
  `Replixa.events`): `ready`, `chatOpened`, `chatClosed`, `messageReceived`, `unreadChanged`, `error`.
- Injectable `ReplixaClient` for apps and tests that do not want the shared instance.

### Not in this release

Planned for a later minor release: push notifications, a list of past conversations, the help center, read receipts
("Seen") and the team's return time in the away message.

### Requirements

- iOS 16.0 or later, Xcode 26 or later.
- Your app's bundle ID must be listed in your workspace's mobile apps.
