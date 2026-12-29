# ReplixaUser

```swift
public struct ReplixaUser: Sendable, Hashable
```

The signed-in user of your app, passed to [`Replixa.identify(_:)`](Replixa.md#identify_).

Without `signature` the details are stored as unverified and never merge into an existing verified contact. The
signature is an HMAC-SHA256 that your server computes with your workspace's identity secret. Never put the identity
secret in an app. See [Identifying users](../guides/identifying-users.md).

## Initializer

```swift
public init(
    userId: String? = nil,
    email: String? = nil,
    name: String? = nil,
    phone: String? = nil,
    avatarUrl: String? = nil,
    signature: String? = nil,
    signatureTs: Int? = nil
)
```

## Properties

All properties are optional and mutable (`var`). Invalid values are not sent: they are listed in
[`IdentifyResult.ignoredFields`](IdentifyResult.md) instead of throwing.

| Property | Type | Rule |
| --- | --- | --- |
| `userId` | `String?` | Your own user ID. Up to 200 characters, no line breaks, not blank. Sent exactly as given (not trimmed), because the signature covers it. |
| `email` | `String?` | Trimmed and lower-cased, up to 254 characters, must look like an email address. |
| `name` | `String?` | Trimmed, up to 120 characters. |
| `phone` | `String?` | Trimmed, up to 40 characters. |
| `avatarUrl` | `String?` | `https://` or `http://` URL, up to 2048 characters. |
| `signature` | `String?` | 64 hexadecimal characters (HMAC-SHA256, case-insensitive). Needs a valid `email`; dropped otherwise. |
| `signatureTs` | `Int?` | Unix time in seconds at which your server signed. Sent only with a valid `signature`; must be positive. |

## Example

```swift
let user = ReplixaUser(
    userId: "user-1234",
    email: "jane@example.com",
    name: "Jane Example",
    signature: response.signature,      // from your server
    signatureTs: response.signedAt      // from your server
)
let result = try await Replixa.identify(user)
```
