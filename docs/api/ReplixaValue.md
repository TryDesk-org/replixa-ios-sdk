# ReplixaValue

```swift
public enum ReplixaValue: Codable, Hashable, Sendable,
    ExpressibleByStringLiteral, ExpressibleByIntegerLiteral,
    ExpressibleByFloatLiteral, ExpressibleByBooleanLiteral
```

A custom data value for [`Replixa.setCustomData(_:)`](Replixa.md#setcustomdata_): a string, a number or a boolean.

## Cases

| Case | Notes |
| --- | --- |
| `string(String)` | Up to 500 characters; longer values are dropped. |
| `number(Double)` | Integers are stored as `Double`. |
| `bool(Bool)` | |

## Literals

Thanks to the literal conformances you can write plain values:

```swift
Replixa.setCustomData([
    "plan": "pro",          // .string("pro")
    "seats": 3,             // .number(3)
    "mrr": 49.5,            // .number(49.5)
    "trial": false          // .bool(false)
])
```

```swift
public init(stringLiteral value: String)
public init(integerLiteral value: Int)
public init(floatLiteral value: Double)
public init(booleanLiteral value: Bool)
```

## Codable

```swift
public init(from decoder: any Decoder) throws
public func encode(to encoder: any Encoder) throws
```

Encodes as a single JSON value (`"pro"`, `3`, `false`). Decoding tries a boolean, then a number, then a string.
