# ReplixaLogLevel

```swift
public enum ReplixaLogLevel: Int, Sendable, Hashable, Comparable
```

Log verbosity, set with [`ReplixaOptions.logLevel`](ReplixaOptions.md#loglevel). Tokens, signatures and message text
are never logged at any level.

In 1.0 the SDK writes almost no log messages; the level is kept for the diagnostics of later versions.

| Case | Raw value |
| --- | --- |
| `none` | 0 |
| `error` | 1 |
| `warning` | 2 (default) |
| `info` | 3 |
| `debug` | 4 |

Levels are ordered (`Comparable`): `.error < .warning < .debug`.

```swift
public static func < (a: ReplixaLogLevel, b: ReplixaLogLevel) -> Bool
```

```swift
#if DEBUG
let options = ReplixaOptions(logLevel: .debug)
#else
let options = ReplixaOptions()
#endif
```
