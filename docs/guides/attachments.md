# Attachments

Customers can attach images and documents to their messages, and see the files your team sends. Nothing needs to be
coded in your app.

## Turning it on or off

The attach button is shown when **Allow files** is on in your workspace's widget settings. Turn it off in the
Replixa dashboard to hide it in every app and on the website.

## What customers can send

| | |
| --- | --- |
| Types | PNG, JPEG, GIF, WebP images and PDF documents. The type is checked from the file's content, not its name. |
| Size | Up to your workspace's maximum file size. Larger files are rejected before upload with a clear message. |
| Count | Up to 10 files per message. |

The customer picks files with the system photo picker or document picker. These pickers run outside your app, so
**no photo library permission and no `Info.plist` usage description are needed**.

## Upload behaviour

- Files upload as soon as they are picked, with a progress ring in the composer. Send is available when all
  uploads have finished.
- Tapping an uploading file cancels it. A failed upload shows a retry control; a rejected file (too large, type not
  allowed) can only be removed.
- Network errors and busy-server answers are retried automatically twice.
- Text messages written offline are queued and sent when the connection is back. Files are kept in memory only:
  if the app is closed before they are sent, the message comes back as failed with Retry and Remove.

## Viewing files

Images open in a full-screen viewer. Files are fetched over TLS with the visitor's own token; they are not public
links.

## Privacy

Attachments are customer content sent to your workspace. Declare "Photos or Videos" and "Other User Content" in your
App Store privacy details. See [Privacy and data](privacy-and-data.md).
