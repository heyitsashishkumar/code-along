# Troubleshooting · video 18

Find what you see below. Each section says what you see, why, and what to do. Where it matters, it says which words come from **VS Code** (the editor's own marks and the Problems list: Ctrl+Shift+M on Windows, Shift+Cmd+M on a Mac) and which come from **the deploy** (the box at the bottom right, and the Output). After a deploy that fails, the page keeps the last good version, so it looks as it did before.

## Nothing moves, and no error: `details {` without the dot

**What you see:** the rule is written `details {` with no dot. VS Code marks nothing for it, and the deploy says "SFDX: Deploy This Source to Org succeeded." Nothing on the page moves.

**Why:** without the dot the rule looks for tags *named* `details`, and there are none. The dot means a class.

**Fix:** `.details {`. Save, deploy, hard refresh.

## Only one line moves

**What you see:** only "Ryan Walker" moves in (or only the other line).

**Why:** `class="details"` is on one tag only. Every tag that should move carries the label.

**Fix:** put `class="details"` on line 3 and on line 4 (or use Salesforce's class on line 4, as the video does later). Save, deploy, hard refresh.

## Nothing moves: the file's name or place

**What you see:** the deploy succeeds and nothing warns you, but line 3 has no room.

**Why:** the file is not used. Three ways to get this:

- A file named `card.css` in the `customerCard` folder is not used. Line 3 loses its room.
- **A deploy of the component without `customerCard.css` also removes `customerCard.css` from the org.**
- A `customerCard.css` put in the `lwc` folder is not part of the component. Deploying the `lwc` folder succeeds without it, and deploying the file alone says "No local changes to deploy."

**Fix:** the file is `customerCard.css`, in the `customerCard` folder, next to `customerCard.html`. Save, deploy, hard refresh.

## `padding-left="12px";`: red, and the deploy fails

**What you see:** you wrote the HTML's equals sign and quote marks in the CSS.

- **VS Code:** `colon expected` (css-colonexpected) [Ln 2, Col 17].
- **The deploy:** `LWC1709: Syntax error encountered while parsing file customerCard.css. Cause: … Unknown word padding-left= (2:5)`

**Fix:** in CSS it's a colon and no quote marks: `padding-left: 12px;`.

## `padding-left 12px;`: no colon

- **VS Code:** `colon expected` [Ln 2, Col 18].
- **The deploy:** `LWC1709: … Unknown word padding-left (2:5)`

**Fix:** `padding-left: 12px;`.

## A semicolon missing

**What you see:** no semicolon after `padding-left: 12px`.

- **VS Code:** `semi-colon expected` (css-semicolonexpected) [Ln 3, Col 18] and `at-rule or selector expected` [Ln 4, Col 1].
- **The deploy:** `LWC1709: … Missed semicolon (2:23)`

**Why:** the cause sits at the end of line 2, though VS Code marks line 3.

**Fix:** each line inside the rule ends with a semicolon.

## One curly brace too many

**What you see:** your VS Code adds the closing brace when you type `{`. If you also type one, you have two.

- **VS Code:** `at-rule or selector expected` (css-ruleorselectorexpected) [Ln 5, Col 1].
- **The deploy:** `LWC1709: … Unexpected } (5:1)`

**Fix:** delete one `}`.

## An empty `customerCard.css`

**What you see:** the deploy fails: `Lightning Component Resource [lwc/customerCard/customerCard.css] for Lightning Component Bundle customerCard cannot be empty.`

**Fix:** keep the rule in the file (or don't have the file). Save, deploy.

## `class=".details"`

**What you see:** the deploy succeeds and nothing moves.

**Why:** the dot belongs in the CSS only. In the HTML the label is `details`.

**Fix:** `class="details"`.

## `className=` from React

**What you see:** you wrote `className="details"` on line 3.

- **VS Code**, red at once: `LWC1055: className="details" is not valid attribute for h1. All attributes name should be all lowercase.` [Ln 3, Col 13].
- **The deploy** fails with the same words and `(3:13)`.

**Fix:** in an LWC's HTML it's `class`.

## Line four is back at the card's edge

**What you see:** you wrote `slds-p-horizontal-small`, with a hyphen before `small`.

- **VS Code**, red: `Replace this deprecated or invalid utility class: "slds-p-horizontal-small". To find replacements read on lightningdesignsystem.com` `SLDS(INVALID)` [Ln 4, Col 19].
- **The deploy still succeeds**, and line 4 has no room.

**Fix:** an underscore comes before the size: `slds-p-horizontal_small`.

## No dots on the list

- **`slds-list-dotted`** (hyphen): **VS Code**, red: `Replace this deprecated or invalid utility class: "slds-list-dotted". …` `SLDS(INVALID)` [Ln 2, Col 16]. The deploy still succeeds, and there are no dots.
- **The class on the `li`** instead of the `ul`: VS Code marks nothing, the deploy succeeds, and there are no dots.

**Fix:** `class="slds-list_dotted"` on the `ul`, with an underscore.

## Red while I type an SLDS class's name

**What you see:** **VS Code** marks each unfinished `slds-` name red, for example `Replace this deprecated or invalid utility class: "slds-p-h". …` `SLDS(INVALID)`.

**Why:** the half-typed name is not a class yet. The red goes once the name is a real class.

**Fix:** keep typing.

## Red and yellow while the rule is open

**What you see:** while you type the rule, **VS Code** shows `} expected` (css-rcurlyexpected) at the cursor's line, and `Do not use empty rulesets` (css(emptyRules)) until the rule's first line.

**Why:** the rule isn't finished yet.

**Fix:** keep typing. Both go once the rule is finished.

## Blue wavy lines under `12px` and the class

**What you see:** blue wavy lines under `12px` in `customerCard.css`, and under `slds-p-horizontal_small` in `customerCard.html`.

**Why:** these are hints from Salesforce's SLDS extension in **VS Code**, not errors. The deploy still succeeds. Video 19 explains them.

- Under `12px`: `Consider replacing "12px" with an updated design token:` `SLDS(DESIGN_TOKEN)`.
- Under the class: `Consider replacing "slds-p-horizontal_small" with an updated utility class: "slds-var-p-horizontal_small"` `SLDS(DENSITY)`.

**Fix:** none needed.

## Still the old page after the deploy

**What you see:** the deploy says succeeded, but the page looks as before.

**Fix:** do a hard refresh: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac. If it still shows the old page, wait a few seconds and refresh again.

## Still stuck?

Comment under the video with:
- the exact error, copied word for word (or a screenshot);
- the video number (18);
- whether you use Windows or a Mac.

Never post your password or your username.
