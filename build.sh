#!/bin/bash
# Copyright 2026 thomaah
# Licensed under the Apache License, Version 2.0. See the LICENSE file.
# SPDX-License-Identifier: Apache-2.0

# Wraps the extension in a Mac app with Xcode's own packager and opens the project.
set -euo pipefail
cd "$(dirname "$0")"

if [ ! -d "app" ]; then
  xcrun safari-web-extension-packager "$PWD/extension" \
    --project-location "$PWD/app" \
    --app-name "Quiet YouTube Home" \
    --bundle-identifier "local.quiet-youtube-home" \
    --swift --macos-only --no-open --no-prompt

  # The packager names the app's ID after its title. It must match the start of
  # the extension's ID, which is lowercase.
  find app \( -name project.pbxproj -o -name project.xcproj \) -exec \
    sed -i '' 's/local\.Quiet-YouTube-Home/local.quiet-youtube-home/g' {} +
fi

open "$(find app -name '*.xcodeproj' -maxdepth 3 | head -1)"
