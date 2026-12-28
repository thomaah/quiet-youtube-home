// Copyright 2026 thomaah
// Licensed under the Apache License, Version 2.0. See the LICENSE file.
// SPDX-License-Identifier: Apache-2.0

import SafariServices

/// Answers background.js, which asks whether the extension is enabled.
class SafariWebExtensionHandler: NSObject, NSExtensionRequestHandling {
    func beginRequest(with context: NSExtensionContext) {
        let response = NSExtensionItem()
        response.userInfo = [SFExtensionMessageKey: ["enabled": SharedSettings.isEnabled]]
        context.completeRequest(returningItems: [response])
    }
}
