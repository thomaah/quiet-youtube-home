# Quiet YouTube Home

A Safari extension for macOS that turns the YouTube home page into a search page.

- Hides the recommended videos, Shorts, ads and topic buttons on the home page.
- Puts a large logo and the search bar in the middle.
- Keeps the sidebar with your subscriptions.
- Leaves every other YouTube page as it is.

It makes no network requests and collects nothing.

## Files

| Path | What it does |
| --- | --- |
| `extension/home.css` | Hides the feed and lays out the home page |
| `extension/footer.js` | Adds the footer line with the link to this repository |
| `extension/manifest.json` | Tells Safari what to load, and that it runs only on www.youtube.com |
| `app/` | The Xcode project for the Mac app that Safari needs around an extension |
| `build.sh` | Opens the Xcode project, and creates it first if `app/` is missing |

## Install

You need a Mac with Xcode and an Apple ID added in Xcode's settings.

1. Run `bash build.sh`.
2. In Xcode, select the project, open Signing & Capabilities, and pick your team for both targets.
3. Press Run.
4. In Safari > Settings > Extensions, turn on Quiet YouTube Home and allow it on www.youtube.com.

Safari runs the extension from inside the built app, so don't delete the app.

## Try it without building

1. In Safari > Settings > Advanced, turn on "Show features for web developers".
2. In Safari > Settings > Developer, click "Add Temporary Extension…" and choose the `extension` folder.

Safari removes temporary extensions when you quit it, or after 24 hours.

## If YouTube changes

The extension relies on YouTube's own element names. If the feed comes back after a YouTube redesign, update the selectors in `extension/home.css`.

## Licence

Copyright 2026 thomaah. Licensed under the [Apache License 2.0](LICENSE).
