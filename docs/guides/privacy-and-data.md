# Privacy and data

## What the SDK sends

The SDK sends to the Replixa service only the data needed to provide chat (Replixa SDK License, section 6):

- **Messages and attachments** the customer writes or sends in the chat.
- **Visitor identifiers**: a visitor ID and token created by Replixa for this install.
- **User details you pass** to `identify` and `setCustomData`: user ID, email, name, phone, avatar URL, custom data.
  Nothing is sent about the user unless your app passes it or the customer types it (for example in the pre-chat
  form).
- **Device and app information**: the SDK version, your app's bundle ID, the iOS version and device model, and the
  language and time zone of the session.

All traffic uses TLS (HTTPS and secure WebSocket) with the system's trust store. The SDK does not track users across
apps or websites, does not use the advertising identifier, and contains no third-party analytics or advertising code.

## What the SDK stores on the device

| Data | Where | Removed by |
| --- | --- | --- |
| Visitor token | Keychain, this device only, available after first unlock | `Replixa.reset()` |
| Queued text messages and the last message seen | A file in the app's Application Support folder, excluded from backups | `Replixa.reset()` |

Everything is stored per widget key and API host; data of one workspace is never sent to another. Attachments are
not stored on disk by the SDK.

## Apple privacy manifest

`Replixa.xcframework` includes `PrivacyInfo.xcprivacy`:

- `NSPrivacyTracking`: false; no tracking domains.
- No required-reason APIs.
- Collected data types, all **linked to the user**, **not used for tracking**, purpose **App Functionality**:

| Data type (App Store Connect) | When |
| --- | --- |
| Name | when you pass it to `identify` or the customer enters it |
| Email Address | when you pass it to `identify` or the customer enters it |
| Phone Number | when you pass it to `identify` |
| User ID | when you pass it to `identify` |
| Customer Support | chat messages |
| Photos or Videos | image attachments |
| Other User Content | other attachments |

Xcode includes the manifest in your app's privacy report. You are responsible for disclosing this processing in your
app's privacy notice and its App Store privacy details; declare the data types above that your integration uses.

## Data in your workspace

Messages and contact data are stored in your Replixa workspace and handled under the Replixa Terms of Service,
Privacy Policy and Data Processing Agreement. You can delete a contact and their conversations from the Replixa
dashboard, for example when a customer asks you to.

## Secrets

Only your workspace's public widget key ships in your app. Never put your workspace's identity secret in an app;
compute signatures on your server ([Identifying users](identifying-users.md)).
