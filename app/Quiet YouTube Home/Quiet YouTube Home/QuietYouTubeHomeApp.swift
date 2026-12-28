// Copyright 2026 thomaah
// Licensed under the Apache License, Version 2.0. See the LICENSE file.
// SPDX-License-Identifier: Apache-2.0

import SafariServices
import SwiftUI

@main
struct QuietYouTubeHomeApp: App {
    @AppStorage(SharedSettings.enabledKey, store: SharedSettings.defaults) private var isEnabled = true
    @StateObject private var loginItem = LoginItem()
    @Environment(\.openURL) private var openURL

    var body: some Scene {
        MenuBarExtra("Quiet YouTube Home", systemImage: isEnabled ? "play.slash.fill" : "play.fill") {
            Text("Quiet YouTube Home")
            Divider()
            Button(isEnabled ? "Disable" : "Enable") {
                isEnabled.toggle()
            }
            Menu("Settings") {
                Toggle("Open at Login", isOn: Binding(get: { loginItem.isEnabled }, set: loginItem.setEnabled))
                // Safari has its own switch for each extension, which only it can change.
                Button("Safari Extension Settings…") {
                    SFSafariApplication.showPreferencesForExtension(withIdentifier: "local.quiet-youtube-home.Extension")
                }
            }
            Button("About") {
                openURL(URL(string: "https://github.com/thomaah/quiet-youtube-home")!)
            }
            Divider()
            Button("Quit") {
                NSApplication.shared.terminate(nil)
            }
        }
    }
}
