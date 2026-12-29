// Replixa iOS SDK sample app.
// Copyright (c) Replixa FZE. Sample code licensed under the MIT License (see LICENSE-SAMPLES at the repository root).
// The Replixa SDK itself (Replixa.xcframework) is licensed under the Replixa SDK License (LICENSE).

import Replixa
import SwiftUI

@main
struct ReplixaSampleApp: App {
    /// Your workspace's widget key (`wk_...`) from the Replixa dashboard. Also add this app's bundle ID to the
    /// workspace's list of mobile apps, or the API refuses the app.
    static let widgetKey = "YOUR_WIDGET_KEY"

    @StateObject private var model = SampleModel()

    var body: some Scene {
        WindowGroup {
            ContentView(model: model)
                .task { model.configure(widgetKey: Self.widgetKey) }
        }
    }
}
