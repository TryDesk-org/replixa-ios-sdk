# ReplixaColorScheme

```swift
public enum ReplixaColorScheme: String, Sendable, Hashable
```

Colour scheme of the chat screens, set with [`ReplixaOptions.colorScheme`](ReplixaOptions.md#colorscheme).

| Case | Raw value | Meaning |
| --- | --- | --- |
| `workspace` | `"workspace"` | Default. The colour mode in your workspace's widget settings (which can itself follow the system). |
| `system` | `"system"` | Follows the device's light or dark appearance. |
| `light` | `"light"` | Always light. |
| `dark` | `"dark"` | Always dark. |

```swift
try Replixa.configure(websiteId: "YOUR_WIDGET_KEY", options: ReplixaOptions(colorScheme: .system))
```

The accent colour always comes from the workspace; see [Customizing appearance](../guides/customizing-appearance.md).
