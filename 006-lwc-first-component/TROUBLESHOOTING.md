# Troubleshooting · video 6

Find what you see below. Each section says what you see, why, and what to do.

## "Component name must start with a lowercase letter..."

**What you see:** while you type the component's name, a red box appears under the name box: "Component name must start with a lowercase letter and contain only alphanumeric characters and underscores." Pressing Enter does nothing while it shows.

**Why:** the name has a hyphen (`customer-card`), a space (`customer card`) or a capital first letter (`CustomerCard`). All three get the same message.

**Fix:** type `customerCard`: a lowercase first letter, then letters and digits only. The red box goes and Enter works. Escape cancels the whole command, so you can start again.

## `lwc` and `force-app` are red, with 1 problem in `jsconfig.json`

**What you see:** the `lwc` and `force-app` folders turn red in the Explorer, the bar at the bottom shows 1 error, and the file `lwc/jsconfig.json` says: "Option 'baseUrl' is deprecated and will stop functioning in TypeScript 7.0. Specify compilerOption '"ignoreDeprecations": "6.0"' ... Visit https://aka.ms/ts6 for migration information."

**Why:** `jsconfig.json` is a helper file Salesforce's add-ons write for themselves. The problem is a note about a future version.

**Fix:** none needed. Nothing breaks, and the project's `.forceignore` skips this file, so it never goes to your org.

## "SFDX: Deploy This Source to Org" is not in the list

**What you see:** you type `deploy this` in the command palette and the line isn't there. Other lines show instead.

**Why:** the deploy line only shows when your cursor is in your code. If focus is somewhere else, such as the Output panel, it is missing.

**Fix:**
1. Press Escape to close the palette.
2. Click inside the code in `customerCard.html`.
3. Open the palette again and type `deploy this`.

## LWC1079: Expected root tag to be template, found div (1:1)

**What you see:** red squiggles under the first and last tag in `customerCard.html` and a red tab, even before you deploy. In the Problems list: "LWC1079: Expected root tag to be template, found div [Ln 1, Col 1]". If you deploy anyway, a red box says "Deploy completed with errors. Check output for details." and the Output shows `ERROR: ...customerCard.html: LWC1079: Expected root tag to be template, found div (1:1)`.

**Why:** the root tag, the one around everything in the HTML file, must be `template`. Yours is `div` (or another tag, such as `section`). On a web page any tag can wrap the rest. In a component the root tag must be `template`. `(1:1)` means line 1, character 1, where that tag starts. The failed deploy changes nothing in your org.

**Fix:** put `<template>` back as the first tag and `</template>` as the last, then save and deploy again. A `div` inside the `template` is fine.

## The closing tag is doubled: `<h1>Ryan Walker</h1>h1></h1>`

**What you see:** you typed `<h1>Ryan Walker</h1>` and the line ends as `<h1>Ryan Walker</h1>h1></h1>`.

**Why:** VS Code closes tags for you. When you type `<h1>`, it adds `</h1>` right away. When you then type `</`, it completes the closing tag, and the rest of what you type is added again.

**Fix:** delete everything after the first `</h1>`. Next time, type only the text between the tags and let VS Code write the closing tag.

## Still stuck?

Comment under the video with:
- the exact error, copied word for word (or a screenshot);
- the video number (6);
- whether you use Windows or a Mac.

Never post your password or your username.
