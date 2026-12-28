// Copyright 2026 thomaah
// Licensed under the Apache License, Version 2.0. See the LICENSE file.
// SPDX-License-Identifier: Apache-2.0

import Foundation

/// The on/off choice. The app writes it and the Safari extension reads it, so it
/// lives in an app group, the one place both sandboxes can reach.
enum SharedSettings {
    static let enabledKey = "isEnabled"
    static let defaults = UserDefaults(suiteName: Bundle.main.object(forInfoDictionaryKey: "AppGroup") as? String)

    /// On until the user turns it off.
    static var isEnabled: Bool {
        defaults?.object(forKey: enabledKey) as? Bool ?? true
    }
}
