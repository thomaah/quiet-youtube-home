// Copyright 2026 thomaah
// Licensed under the Apache License, Version 2.0. See the LICENSE file.
// SPDX-License-Identifier: Apache-2.0

// Follows the Enable/Disable switch in the menu bar app. home.css does the rest.
// Safari can't reliably push a message to an open page, so the page asks: when
// it loads, when it comes back into view, and every two seconds while the home
// page is on screen.
const STORAGE_KEY = "quiet-youtube-home";

function apply(state) {
  if (document.documentElement.dataset.quietYoutubeHome === state) return;
  document.documentElement.dataset.quietYoutubeHome = state;
  localStorage.setItem(STORAGE_KEY, state);
  // YouTube works out its video grid on resize, and can't while it is hidden.
  window.dispatchEvent(new Event("resize"));
}

async function refresh() {
  if (document.hidden || location.pathname !== "/") return;
  try {
    const reply = await browser.runtime.sendMessage("isEnabled");
    if (typeof reply?.enabled === "boolean") apply(reply.enabled ? "on" : "off");
  } catch {
    // No answer from the app, so keep the last known state.
  }
}

// Start from the last known state so the page doesn't flash while waiting.
apply(localStorage.getItem(STORAGE_KEY) ?? "on");
refresh();
document.addEventListener("visibilitychange", refresh);
setInterval(refresh, 2000);
