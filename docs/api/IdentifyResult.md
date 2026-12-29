# IdentifyResult

```swift
public struct IdentifyResult: Sendable, Hashable
```

The result of [`Replixa.identify(_:)`](Replixa.md#identify_). It has no public initializer.

## Properties

### verified

```swift
public var verified: Bool
```

`true` only when the signature matched: the contact is verified and merged with your existing contact of the same
email. `false` when no signature was sent, it was dropped as invalid, or the server did not accept it.

### ignoredFields

```swift
public var ignoredFields: [String]
```

Names of fields that were not sent because they were invalid: any of `"userId"`, `"email"`, `"name"`, `"phone"`,
`"avatarUrl"`, `"signature"`, `"signatureTs"`, `"custom"`. Empty when everything was sent. Invalid fields never
make `identify` throw.

## Example

```swift
let result = try await Replixa.identify(user)
if !result.ignoredFields.isEmpty {
    print("Replixa dropped:", result.ignoredFields)
}
if !result.verified {
    // Check that your server signs the same userId and lower-cased email you pass here.
}
```
