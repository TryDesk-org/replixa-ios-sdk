# ReplixaError

```swift
public enum ReplixaError: Error, Sendable, Hashable
```

Errors the SDK reports to your app: thrown by `configure` and `identify`, and delivered in
[`ReplixaEvent.error`](ReplixaEvent.md) for background failures.

## Cases

| Case | Thrown or sent by | Meaning |
| --- | --- | --- |
| `notConfigured` | `identify` | `configure` was not called (or `reset` ran while the call was in flight). |
| `invalidWebsiteId(String)` | `configure` | The widget key does not have the shape `wk_` + 8 to 32 lower-case hexadecimal characters. The payload is the value you passed. |
| `insecureApiUrl(URL)` | `configure` | `ReplixaOptions.apiUrl` is not `https` (`http` is accepted only for `localhost`). |
| `network` | `identify`, events | No connection to Replixa (offline, DNS, TLS, timeout). Messages stay queued and are retried. |
| `server(status: Int, code: String, message: String?)` | `identify`, events | The API refused the request. `code` is the Replixa API error code, for example `RATE_LIMITED`; `status` is the HTTP status. |
| `verificationRequired` | `identify`, events | A new visitor had to be created and the automatic bot check could not be completed. Try again later. |
| `messageFailed(code: String)` | events | A message was rejected for good; `code` is the API error code. The chat shows it as failed with Retry. |
| `sessionEnded(SessionEndReason)` | events | The server ended the visitor session. See [`SessionEndReason`](SessionEndReason.md). |

## Example

```swift
do {
    try Replixa.configure(websiteId: key)
} catch ReplixaError.invalidWebsiteId(let value) {
    assertionFailure("Not a Replixa widget key: \(value)")
} catch {
    assertionFailure("Replixa configuration failed: \(error)")
}

do {
    try await Replixa.identify(user)
} catch ReplixaError.network {
    // Offline: call identify again when the connection is back.
} catch {
    logger.error("Replixa identify failed: \(String(describing: error))")
}
```
