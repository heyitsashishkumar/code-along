# Troubleshooting · video 19

Find what you see below. Each section says what you see, why, and what to do. Where it matters, it says which words come from **VS Code** (the editor's own marks and the Problems list) and which come from **the deploy** (the box at the bottom right, and the Output).

## Still white, and a yellow line under `.slds-card`

**What you see:** you wrote a rule for `.slds-card`:

```css
.slds-card {
    background-color: #FFF8E1;
}
```

- **VS Code:** a yellow wavy line under `.slds-card`. In the Problems list (Ctrl+Shift+M on Windows, Shift+Cmd+M on a Mac), a warning: `Instead of overriding styles of the SLDS class ".slds-card".` then `replace "slds-card" with a custom class and update your markup.` `SLDS(OVERRIDE)` `[Ln 6, Col 1]`.
- **The deploy:** "SFDX: Deploy This Source to Org succeeded." No words of warning.
- **The page:** the card stays white.

**Why:** `slds-card` is a class on a tag inside Salesforce's card, and your CSS can't reach inside it. A rule for `lightning-card { background-color: #FFF8E1; }` deploys too, and changes nothing either.

**Fix:** delete the rule. Set the card's hook on `:host`:

```css
:host {
    --slds-c-card-color-background: #FFF8E1;
}
```

The yellow line goes with the rule. Save, deploy, hard refresh.

## Still white after the hook, and the deploy succeeded

The deploy says **succeeded** and VS Code shows no error, but the card is white. Each of these deploys silently:

- **One dash**: `-slds-c-card-color-background`. A hook starts with two dashes.
- **`colour`** for `color`: `--slds-c-card-colour-background`. Use the American `color`, no `u`.
- **A misspelt name**, such as `--slds-c-card-color-backround`. Match every word letter for letter.
- **The hook inside `.details`** instead of `:host`. `.details` is the name's tag inside your card; the card itself is the component's outer box, `:host`.
- **`host {` with no colon.** It must be `:host {`.

**Fix:** compare your three lines with the code in [README.md](README.md), letter for letter. Save, deploy, hard refresh.

If every word is right and the card is still white, see "Your org uses Salesforce's newer look" below.

## The card went see-through: the grey page shows through

**What you see:** the card has lost its white, and the page's grey shows through it.

**Why:** the hex has no `#`: `FFF8E1`. It deploys, but it isn't a colour, so the card gets none.

**Fix:** put the `#` back: `#FFF8E1`. Save, deploy, hard refresh.

## The deploy failed: LWC1709 and "Unclosed block"

**What you see:** the red box "Deploy completed with errors", and in the Output, from **the deploy**:

```text
LWC1709: Syntax error encountered while parsing file customerCard.css. Cause: <the path to your project>/force-app/main/default/lwc/customerCard/customerCard.css:6:1: Unclosed block
```

**Why:** the closing `}` of your rule is missing. `6:1` is line 6, column 1: where the open rule starts. Read it from its end: "Unclosed block" is the words, `6:1` is where.

**Fix:** put the `}` back on its own line after the hook's line. Save and deploy again. When a deploy fails, the page keeps the last good version, so it looks as it did before.

## No semicolon after the colour

If line 7 ends `#FFF8E1` with no `;`, it still deploys and the card is still cream. Keep the `;` anyway: it's how CSS tells one setting from the next, and your file then matches the one in this folder.

## Small letters: `#fff8e1`

It's the same cream. Your VS Code may write it so: after you type `#FFF8E1`, a one-row list opens with `#fff8e1` and the label "Emmet Abbreviation". Tab (or Enter) takes it and changes your capitals to small letters. That's harmless. To keep capitals, press Escape, or just type `;`.

## A list opened after the hook's colon

**What you see:** after `--slds-c-card-color-background:` a one-row list opens, showing `--slds-c-card-color-background` again (VS Code offering the hook's own name).

**Why:** VS Code thinks you may want a variable from the same file.

**Fix:** type a space and go on, or press Escape. **Don't press Enter**: it would put the hook's name where the colour should go.

## Other lists as you type

- After `:` in `.slds-card`'s rule or the hook, a list of colour names (`aliceblue`, `antiquewhite`, `aqua` and so on) can open. It inserts nothing; a space closes it.
- After `:` before `host`, a list of pseudo-classes opens (`::after`, `::backdrop`, `::before` and so on). Keep typing `host`: the list narrows to `:host`.
- After `--` a list of long names that start with `-o-` opens. Keep typing the hook's name.

## Line 7 reads `#FFE1F8FF`

**What you see:** in the small task, line 7 reads `#FFE1F8FF`, with too many characters.

**Why:** a selection slip while swapping the pairs (Shift+Left selected one character too few, so part of the old hex stayed).

**Fix:** keep the `#` and exactly six characters, and the `;`: `#E1F8FF;`. Save, deploy, hard refresh.

## Blue wavy lines under `12px` or the class

**What you see:** blue wavy lines under `12px` on lines 2 and 3 of `customerCard.css`, and under `slds-p-horizontal_small` in `customerCard.html`.

**Why:** these are the SLDS Validator's hints, from **VS Code**, not errors. The Problems list says `Consider replacing "12px" with an updated design token: SLDS(DESIGN_TOKEN)` and `Consider replacing "slds-p-horizontal_small" with an updated utility class: SLDS(DENSITY)` with `"slds-var-p-horizontal_small"` under it. The status bar still reads 0 errors, and the deploy succeeds. See "VS Code's three blue hints" in [README.md](README.md).

## Your org uses Salesforce's newer look

Ours does too: Salesforce Cosmos (SLDS 2), as Setup's Themes and Branding page shows, and the card's hook works there (checked 2026-12-18). But Salesforce's pages say these hooks are officially supported only on the older look, for now (the LWC guide: "Currently, SLDS 2 doesn't support component-level styling hooks, which have the prefix --slds-c."). If the card stays white with every word right, Setup's own banner says: "If you encounter issues, try an SLDS 1 theme." The README's paragraph on the newer look has the links.

## Still the old page after the deploy

**What you see:** the deploy says succeeded, but the card is still white.

**Fix:** do a hard refresh: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac. If it still shows the old page, wait a few seconds and refresh again (a plain reload showed the new colour within two seconds here, but on another day a page once took about 20 seconds).

## Still stuck?

Comment under the video with:
- the exact error, copied word for word (or a screenshot);
- the video number (19);
- whether you use Windows or a Mac.

Never post your password or your username.
