// Copyright 2026 thomaah
// Licensed under the Apache License, Version 2.0. See the LICENSE file.
// SPDX-License-Identifier: Apache-2.0

// Adds the footer line. A stylesheet can't create a link, so this needs a script.
// home.css positions it and shows it only on the home page.
const footer = document.createElement("footer");
footer.id = "quiet-youtube-home-footer";

const link = document.createElement("a");
link.href = "https://github.com/thomaah/quiet-youtube-home";
link.target = "_blank";
link.rel = "noopener noreferrer";
link.textContent = "GitHub";

footer.append("Quiet YouTube Home extension · ", link);
document.body.append(footer);
