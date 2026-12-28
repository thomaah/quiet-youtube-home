# Quiet YouTube Home

A Safari extension for macOS that turns the YouTube home page into a search page.

- Hides the recommended videos, Shorts, ads and topic buttons on the home page.
- Puts a large logo and the search bar in the middle.
- Keeps the sidebar with your subscriptions.
- Leaves every other YouTube page as it is.
- Adds a menu bar item to turn it on and off.

It makes no network requests and collects nothing.

## Files

| Path | What it does |
| --- | --- |
| `extension/home.css` | Hides the feed and lays out the home page |
| `extension/footer.js` | Adds the footer line with the link to this repository |
| `extension/switch.js`, `extension/background.js` | Ask the Mac app whether the extension is enabled |
| `extension/manifest.json` | Tells Safari what to load, and that it runs only on www.youtube.com |
| `app/` | The Xcode project for the menu bar app, which also carries the extension into Safari |

## Install

You need a Mac with Xcode and an Apple ID added in Xcode's settings.

1. Open `app/Quiet YouTube Home/Quiet YouTube Home.xcodeproj` in Xcode.
2. Select the project, open Signing & Capabilities, and pick your team for both targets.
3. Press Run.
4. In Safari > Settings > Extensions, turn on Quiet YouTube Home and allow it on www.youtube.com.

Safari runs the extension from inside the built app, so don't delete the app.

## Turn it on and off

Click the play icon in the menu bar and choose Disable or Enable. An open YouTube home page follows within a couple of seconds. The choice is remembered even when the app isn't running.

The app opens at login. To change that, use Settings > Open at Login in the same menu.

## Try it without building

1. In Safari > Settings > Advanced, turn on "Show features for web developers".
2. In Safari > Settings > Developer, click "Add Temporary Extension…" and choose the `extension` folder.

Safari removes temporary extensions when you quit it, or after 24 hours.

## If YouTube changes

The extension relies on YouTube's own element names. If the feed comes back after a YouTube redesign, update the selectors in `extension/home.css`.

## Licence

Copyright 2026 thomaah. Licensed under the [Apache License 2.0](LICENSE).
