// Replixa iOS SDK sample app.
// Copyright (c) Replixa FZE. Sample code licensed under the MIT License (see LICENSE-SAMPLES at the repository root).
// The Replixa SDK itself (Replixa.xcframework) is licensed under the Replixa SDK License (LICENSE).

import Replixa
import SwiftUI

/// A minimal host app: configure, open the chat from the app's own buttons, show the unread badge, sign a user in and
/// out, and print the last SDK event.
@MainActor
final class SampleModel: ObservableObject {
    @Published var status = "Not configured"
    @Published var configured = false
    @Published var unread = 0
    @Published var lastEvent = "none"
    @Published var signedIn = false
    @Published var colorScheme: ReplixaColorScheme = .workspace

    private var widgetKey = ""
    private var subscription: ReplixaSubscription?
    private var unreadTask: Task<Void, Never>?

    func configure(widgetKey: String) {
        guard !configured else { return }
        self.widgetKey = widgetKey
        guard widgetKey != "YOUR_WIDGET_KEY" else {
            status = "Set your widget key in ReplixaSampleApp.swift"
            return
        }
        apply()
        subscription = Replixa.addListener { [weak self] event in
            self?.lastEvent = String(describing: event)
        }
        unreadTask = Task { [weak self] in
            for await count in Replixa.unreadCountUpdates { self?.unread = count }
        }
    }

    /// Calling `configure` again with new options applies them.
    func apply() {
        do {
            try Replixa.configure(
                websiteId: widgetKey,
                options: ReplixaOptions(
                    colorScheme: colorScheme,
                    // Used only when your workspace has no welcome message of its own.
                    welcomeMessage: "Hi! Ask us anything about the sample app."
                )
            )
            configured = true
            status = "Configured"
        } catch {
            status = "Configuration failed: \(error)"
        }
    }

    func signIn() async {
        // Sample data only. In a real app pass your signed-in user, and a `signature` (plus `signatureTs`) computed
        // on YOUR server with the workspace's identity secret; without it the details are stored as unverified.
        do {
            let result = try await Replixa.identify(ReplixaUser(
                userId: "sample-user-1",
                email: "sample.user@example.com",
                name: "Sample User"
            ))
            Replixa.setCustomData(["plan": "sample", "seats": 1])
            signedIn = true
            status = result.verified ? "Signed in (verified)" : "Signed in (unverified)"
        } catch {
            status = "Identify failed: \(error)"
        }
    }

    func signOut() {
        Replixa.reset()
        signedIn = false
        status = "Signed out"
    }
}

struct ContentView: View {
    @ObservedObject var model: SampleModel
    @State private var showSheet = false

    var body: some View {
        NavigationStack {
            List {
                Section("Status") {
                    Text(model.status).font(.footnote)
                }
                Section("Chat") {
                    Button("Open chat (\(model.unread) unread)") { Replixa.openChat() }
                    Button("Open chat in a sheet") { showSheet = true }
                    NavigationLink("Embedded chat") { ReplixaChatView() }
                }
                .disabled(!model.configured)
                Section("Appearance") {
                    Picker("Colour scheme", selection: $model.colorScheme) {
                        Text("Workspace").tag(ReplixaColorScheme.workspace)
                        Text("System").tag(ReplixaColorScheme.system)
                        Text("Light").tag(ReplixaColorScheme.light)
                        Text("Dark").tag(ReplixaColorScheme.dark)
                    }
                    .onChange(of: model.colorScheme) { _ in model.apply() }
                }
                .disabled(!model.configured)
                Section("User") {
                    if model.signedIn {
                        Button("Sign out", role: .destructive) { model.signOut() }
                    } else {
                        Button("Sign in as the sample user") { Task { await model.signIn() } }
                    }
                }
                .disabled(!model.configured)
                Section("Last event") {
                    Text(model.lastEvent).font(.footnote)
                }
                Section {
                    Text("Replixa SDK \(Replixa.version)").font(.footnote).foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Replixa sample")
        }
        .sheet(isPresented: $showSheet) {
            ReplixaChatView(onClose: { showSheet = false })
        }
    }
}
