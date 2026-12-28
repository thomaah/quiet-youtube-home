// Copyright 2026 thomaah
// Licensed under the Apache License, Version 2.0. See the LICENSE file.
// SPDX-License-Identifier: Apache-2.0

import AppKit
import Combine
import ServiceManagement

/// The "Open at Login" setting. macOS keeps the real value, because the user can
/// also change it in System Settings, so this only mirrors it.
@MainActor
final class LoginItem: ObservableObject {
    @Published private(set) var isEnabled = false

    private static let hasChoiceKey = "hasLoginItemChoice"

    init() {
        // On by default, but only until it has been set once, so turning it off sticks.
        if !UserDefaults.standard.bool(forKey: Self.hasChoiceKey) {
            setEnabled(true)
        }
        refresh()
        // Pick up changes made in System Settings whenever the menu opens.
        NotificationCenter.default.addObserver(
            self, selector: #selector(refresh), name: NSMenu.didBeginTrackingNotification, object: nil)
    }

    func setEnabled(_ enabled: Bool) {
        do {
            if enabled {
                try SMAppService.mainApp.register()
            } else {
                try SMAppService.mainApp.unregister()
            }
        } catch {
            NSLog("Could not change Open at Login: %@", error.localizedDescription)
        }
        refresh()
        let needsApproval = SMAppService.mainApp.status == .requiresApproval
        // If macOS refused to turn it on, don't count it, so the next launch tries again.
        if !enabled || isEnabled || needsApproval {
            UserDefaults.standard.set(true, forKey: Self.hasChoiceKey)
        }
        // macOS wants the user to allow it in System Settings, so take them there.
        if enabled, needsApproval {
            SMAppService.openSystemSettingsLoginItems()
        }
    }

    @objc private func refresh() {
        isEnabled = SMAppService.mainApp.status == .enabled
    }
}
