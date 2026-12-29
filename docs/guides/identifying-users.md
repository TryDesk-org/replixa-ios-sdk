# Identifying users

Without identification, each install of your app is an anonymous visitor. When your user is signed in, call
`identify` so the conversation is linked to them and your team sees their name and email in the inbox.

## Unverified identity

```swift
let result = try await Replixa.identify(ReplixaUser(
    userId: user.id,
    email: user.email,
    name: user.name,
    phone: user.phone,
    avatarUrl: user.avatarURL?.absoluteString
))
```

Without a signature the details are stored as **unverified**: your team sees them, but they never merge into an
existing verified contact. Anyone can type any email into an app, so an unverified email never gives access to
someone else's history.

## Verified identity (recommended)

To have the contact verified and merged with your existing contact of the same email, your **server** signs the
user's identity with your workspace's identity secret, and the app passes the signature.

1. In the Replixa dashboard, open your website's install settings and copy the **identity secret**. Store it on your
   server only.
2. On your server, for the signed-in user, compute:

   ```text
   signatureTs = current Unix time in seconds
   payload     = "v1\n" + userId + "\n" + email + "\n" + signatureTs
   signature   = hex( HMAC-SHA256(identitySecret, payload) )
   ```

   - `email` is trimmed and lower-cased before signing (the SDK sends it that way).
   - `userId` is exactly the string you pass to the SDK (it is not trimmed); use the empty string if you send none.
   - The signature is accepted from 24 hours before to 5 minutes after the server's clock, so create a fresh one at
     sign-in or when your app starts a session.

3. Return `signature` and `signatureTs` to the app with the user's profile, and pass them to `identify`:

```swift
let result = try await Replixa.identify(ReplixaUser(
    userId: profile.id,
    email: profile.email,
    name: profile.name,
    signature: profile.replixaSignature,
    signatureTs: profile.replixaSignedAt
))
if !result.verified {
    // The server did not accept the signature: check the payload format and the secret.
}
```

Example server code (Node.js):

```js
import { createHmac } from 'node:crypto';

function replixaSignature(secret, userId, email) {
  const signatureTs = Math.floor(Date.now() / 1000);
  const payload = `v1\n${userId ?? ''}\n${email.trim().toLowerCase()}\n${signatureTs}`;
  const signature = createHmac('sha256', secret).update(payload).digest('hex');
  return { signature, signatureTs };
}
```

**Never put the identity secret in your app.** An app binary can be inspected; anyone with the secret could sign
in as any of your customers.

## Custom data

Add facts your team should see next to the conversation:

```swift
Replixa.setCustomData(["plan": "pro", "seats": 3, "trial": false])
```

Strings up to 500 characters, numbers and booleans; keys up to 64 characters. Calls merge into the data set before.

## Invalid fields

`identify` never throws because of an invalid field. It drops the field and lists it in `result.ignoredFields`:

| Field | Dropped when |
| --- | --- |
| `userId` | blank, longer than 200 characters or contains a line break |
| `email` | not an email address or longer than 254 characters |
| `name` | blank or longer than 120 characters |
| `phone` | blank or longer than 40 characters |
| `avatarUrl` | not an `http(s)` URL or longer than 2048 characters |
| `signature` | not 64 hexadecimal characters, or no valid `email` |
| `signatureTs` | not positive, or no valid `signature` |
| `custom` | a key is not 1 to 64 characters, or a string is longer than 500 characters |

## Switching users and logout

Call `reset()` when your user signs out:

```swift
func signOut() {
    Replixa.reset()
    // ... your own sign-out
}
```

`reset()` forgets the visitor on this device (token, queued messages, custom data, unread count). The next person
who uses the chat starts a new conversation and cannot see the previous user's messages.

If you call `identify` with a different verified user without `reset()`, the SDK detects that this device's visitor
already belongs to someone else, starts a new visitor and identifies again. Calling `reset()` on sign-out is still
the clear and recommended way.

## When identify runs

`identify` starts a visitor session if there is none yet, and waits for the `configure`, `setCustomData` and
`reset` calls made before it. If a new visitor is created later (for example after the workspace revoked the old
one), the SDK sends the identity again by itself.
