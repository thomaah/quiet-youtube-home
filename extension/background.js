// Copyright 2026 thomaah
// Licensed under the Apache License, Version 2.0. See the LICENSE file.
// SPDX-License-Identifier: Apache-2.0

// Only the background script may talk to the app, so it passes the question on.
// Safari ignores the first argument and always asks this extension's own app.
browser.runtime.onMessage.addListener((message) => {
  if (message === "isEnabled") {
    return browser.runtime.sendNativeMessage("local.quiet-youtube-home", message);
  }
});
