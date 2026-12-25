# Troubleshooting · video 20

Find what you see below. Each section says what you see, why, and what to do. Where it matters, it says which words come from **VS Code** (the editor's own marks and the Problems list) and which come from **the deploy** (the box at the bottom right, and the Output). Tags are written in `customerGreeting.html`, as line 5. After a deploy that fails, the page keeps the last good version: you still see one card.

## The deploy failed on `<c-customerCard>` (Emma's mistake)

**What you see:** line 5 is the folder's name copied as it is:

```html
    <c-customerCard></c-customerCard>
```

- **VS Code:** nothing. No wavy line while you type, and none after you save.
- **The deploy:** the red box "Deploy completed with errors. Check output for details." The Output opens by itself ("Salesforce Metadata"), with `=== Deploy Errors (1) ===`, then:

```text
ERROR: <the path to your project>/force-app/main/default/lwc/customerGreeting/customerGreeting.js: Compilation Failure
	/c/customercard/customerCard.js:0,0 : LWC1010: Failed to resolve entry for module "customerCard".
```

- **VS Code, after the failed deploy:** the Problems list (Ctrl+Shift+M on Windows, Shift+Cmd+M on a Mac) gets one row. Its group is `customerGreeting.js`; the row reads `Compilation Failure` `LightningComponentBundle` `[Ln 1, Col 1]`, with the LWC1010 line under it.
- **The page:** the same as before, one card.

**Why:** the error names `customerGreeting.js`, but the mistake is the tag in `customerGreeting.html`. A capital letter in a tag is not read as a hyphen and a small letter.

**Fix:** every letter small, and a hyphen where each capital was: `<c-customer-card></c-customer-card>`. Fix both the opening tag and the closing tag. Save, deploy, hard refresh.

## The deploy failed on the class's name, `<c-CustomerCard>`

**What you see:** you wrote the class's name, with capitals, after `c-`:

```html
    <c-CustomerCard></c-CustomerCard>
```

- **VS Code:** nothing.
- **The deploy:** it fails with the same words as the section above: `Compilation Failure`, then `/c/customercard/customerCard.js:0,0 : LWC1010: Failed to resolve entry for module "customerCard".`
- **The page:** one card.

**Why:** the tag comes from the folder's name, `customerCard`, in kebab case, not from the class's name.

**Fix:** `<c-customer-card></c-customer-card>`. Save, deploy, hard refresh.

## The deploy failed: the `c-` is missing

**What you see:** you wrote only the kebab-case name:

```html
    <customer-card></customer-card>
```

- **VS Code:** nothing.
- **The deploy:** it fails. The error reads `No MODULE named markup://customer:card found : [markup://c:customerGreeting]`.
- **The page:** one card.

**Why:** a tag for our own component starts with `c-`, our family name. Without it, the page looks for a component named `card` in a family named `customer`.

**Fix:** put `c-` in front: `<c-customer-card></c-customer-card>`.

## The deploy failed: an underscore, `<c-customer_card>`

**What you see:**

```html
    <c-customer_card></c-customer_card>
```

- **VS Code:** nothing.
- **The deploy:** it fails. The error reads `No MODULE named markup://c:customer_card found : [markup://c:customerGreeting]`.
- **The page:** one card.

**Why:** the folder's name `customerCard` has no underscore. Salesforce's guide says that when a folder name does have an underscore, the tag keeps it as it is ("they don't map to kebab case in markup"). A capital letter becomes a hyphen, never an underscore.

**Fix:** `<c-customer-card></c-customer-card>`.

## Nothing shows and there's no error: `<customerCard>`

**What you see:** the deploy says "SFDX: Deploy This Source to Org succeeded." After a hard refresh, there is no second card and no message at all. The page looks the same as before.

```html
    <customerCard></customerCard>
```

- **The deploy:** succeeded. No words of warning.
- **VS Code:** the one place it tells you. A yellow wavy line under the opening tag, and "⚠ 1" in the status bar. The tab for `customerGreeting.html` shows a yellow "1". The words come from Salesforce's "Lightning Web Components" extension, in the Problems list and when you hover:

```text
LWC1123: Unknown html tag '<customercard>'. For more information refer to https://developer.mozilla.org/en-US/docs/Web/HTML/Element and https://developer.mozilla.org/en-US/docs/Web/SVG/Element
More Details: https://lwc.dev/guide/error_codes#lwc1123
```

**Why:** with no `c-` in front, the browser takes the tag for an element it doesn't know and shows nothing. It isn't a failed deploy.

**Fix:** check for the `c-` and for the yellow wavy line. Then write `<c-customer-card></c-customer-card>`, save, deploy, hard refresh.

## "A Component Error has occurred!": the tag inside `customerCard.html` itself

**What you see:** you put `<c-customer-card></c-customer-card>` inside **`customerCard.html`**, the card's own file, instead of `customerGreeting.html`.

- **VS Code:** no mark on the tag.
- **The deploy:** succeeded.
- **The page:** a box with "A Component Error has occurred!" and the message "Maximum call stack size exceeded".

**Why:** the card would contain a card, which contains a card, and so on without end.

**Fix:** open `customerCard.html` and delete that line, so it is back to video 19's six lines. Save, deploy, hard refresh. Put the tag only in `customerGreeting.html`.

## Red under `</template>` after you fixed one tag

**What you see:** you fixed the opening tag but not yet the closing one:

```html
    <c-customer-card></c-customerCard>
```

- **VS Code:** a red wavy line under `</template>` on line 6, and a red "1" on the file's tab. In the Problems list: `LWC1058: Invalid HTML syntax: closing-of-element-with-open-child-elements. For more information, please visit http…` `lwc` `[Ln 6, Col 1]`. In our take the status bar said "ⓧ 2", because the failed deploy's error was still there too.
- **The deploy:** nothing yet; you haven't deployed.

**Why:** the two tags don't match yet, so VS Code thinks the card isn't closed and blames the `</template>` after it.

**Fix:** fix the other tag the same way: `<c-customer-card></c-customer-card>`. The red goes at once.

## Two closing tags

**What you see:** line 5 ends with two closing tags:

```html
    <c-customer-card></c-customer-card></c-customer-card>
```

**Why:** when you type `>` after `<c-customer-card`, VS Code adds `</c-customer-card>` by itself. If you then type `</`, it completes a second one.

**Fix:** delete one. Type only the opening tag; never type the closing tag.

## I deployed but the page looks the same

**What you see:** the deploy says "SFDX: Deploy This Source to Org succeeded.", but the page shows the old version.

**Fix:** do a hard refresh: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac. In our check, one hard refresh showed the second card within 15 seconds. Plain reloads kept showing the old page for 4 minutes and more.

## Two cards stay after you put it back

**What you see:** you deleted the tag, but the page still shows two cards.

**Why:** one step is missing: line 5 isn't deleted, the file isn't saved, it isn't deployed, or there was no hard refresh after the deploy.

**Fix:** check that `customerGreeting.html` is the five lines in [README.md](README.md), ending with `</template>` on line 5. Then save, deploy and hard refresh.

## The red marks stay in VS Code after a failed deploy

**What you see:** after a failed deploy, the Explorer shows red names with a dot (`force-app/main/default`, `lwc`, `customerGreeting`) and the status bar shows "ⓧ 1". They stay after you fix the tag.

**Why:** these are the failed deploy's error, kept by **VS Code**. They stay until the next deploy.

**Fix:** deploy again. In our take they went at Enter, as the deploy started. After a deploy that succeeds, none are left.

## Still stuck?

Comment under the video with:
- the exact error, copied word for word (or a screenshot);
- the video number (20);
- whether you use Windows or a Mac.

Never post your password or your username.
