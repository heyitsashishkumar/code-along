# Troubleshooting · video 21

Find what you see below. Each entry says what you see, why, and what to do. Where it matters, it says which words come from **VS Code** (the editor's own marks and the Problems list), which come from **the deploy** (the box at the bottom right, and the Output), and which come from **App Builder**. The deploy's words were recorded at API 68. After a deploy that fails, the page keeps the last good version. VS Code's Problems rows also show your file's full path, written here as `<the path to your project>`; the entries quote only the words after it.

The Problems list opens with **Ctrl+Shift+M** on Windows and **Shift+Cmd+M** on a Mac. Microsoft's sheets: "Ctrl+Shift+M Show Problems panel" (Windows) and "⇧⌘M Show Problems panel" (macOS), under "Navigation".

1. [`customerDesk` isn't under Custom in Edit Page](#1-customerdesk-isnt-under-custom-in-edit-page)
2. [Emma's self-closing tags, `<c-customer-card/>`](#2-emmas-self-closing-tags-c-customer-card)
3. [With a space, `<c-customer-card />`](#3-with-a-space-c-customer-card)
4. [One tag self-closing](#4-one-tag-self-closing)
5. [A closing tag missing, `<c-customer-card>`](#5-a-closing-tag-missing-c-customer-card)
6. [`c-` left out in the desk, `<customer-card></customer-card>`](#6-c--left-out-in-the-desk-customer-cardcustomer-card)
7. [The folder's name as it is, `<c-customerCard></c-customerCard>` in the desk](#7-the-folders-name-as-it-is-c-customercardc-customercard-in-the-desk)
8. [Two closing tags](#8-two-closing-tags)
9. [The meta file's deploy fails](#9-the-meta-files-deploy-fails)
10. [Each piece shows twice](#10-each-piece-shows-twice)
11. ["Grace is gone after a refresh"](#11-grace-is-gone-after-a-refresh)
12. ["I deployed but the page looks the same"](#12-i-deployed-but-the-page-looks-the-same)
13. ["The greeting doesn't show, and there's no error"](#13-the-greeting-doesnt-show-and-theres-no-error)
14. [The deploy fails: "must be marked 'isExposed=true'"](#14-the-deploy-fails-must-be-marked-isexposedtrue)
15. ["The desk landed in the wrong place"](#15-the-desk-landed-in-the-wrong-place)

## 1. `customerDesk` isn't under Custom in Edit Page

**What you see:** in App Builder (**App Builder**), the left panel lists no `customerDesk`. Custom stays at (5), and the search "desk" gives "0 results".

- It happens while `isExposed` is `false`.
- It also happens with `isExposed` `true` but no targets lines. That deploy succeeds, and **VS Code** marks neither.

**Why:** App Builder lists a block only with both, `isExposed` true and the `lightning__AppPage` target.

**Fix:** correct the meta file (eight lines, in the README), save and deploy. Then open Edit Page again: App Builder reads its list of blocks when it opens, so a page that was already open won't show it.

## 2. Emma's self-closing tags, `<c-customer-card/>`

**What you see:** lines 2 and 3 of `customerDesk.html` end with a slash:

```html
<template>
    <c-customer-card/>
    <c-customer-greeting/>
</template>
```

- **VS Code**, as you type: red wavy lines under both tags and under `</template>`. The Problems list has three rows: `LWC1058: Invalid HTML syntax: non-void-html-element-start-tag-with-trailing-solidus. …` at `[Ln 2, Col 5]` and at `[Ln 3, Col 5]`, and `LWC1058: Invalid HTML syntax: closing-of-element-with-open-child-elements. …` at `[Ln 4, Col 1]`.
- **The deploy** fails with one error only, file `lwc/customerDesk/customerDesk.html`, line 2 column 5:

```text
LWC1058: Invalid HTML syntax: non-void-html-element-start-tag-with-trailing-solidus. For more information, please visit https://html.spec.whatwg.org/multipage/parsing.html#parse-error-non-void-html-element-start-tag-with-trailing-solidus (2:5)
```

Line 3 gets no error of its own there (the first stops it), though VS Code shows three rows.

**Why:** the video calls this the self-closing tag error (its own name, not Salesforce's). Our component's tag needs its own closing tag.

**Fix:** each closing tag in full, `<c-customer-card></c-customer-card>`. **In your VS Code:** with the cursor after `/>`, press Backspace twice, then type `>` again, and VS Code adds the closing tag itself ("Ln 2, Col 22" for the card, "Ln 3, Col 26" for the greeting). Don't type it yourself (see 8).

## 3. With a space, `<c-customer-card />`

**What you see:** a space before the slash:

```html
    <c-customer-card />
```

- **VS Code:** the same three rows as in 2.
- **The deploy:** the same words, at the same (2:5).

**Fix:** as in 2: the tag, then its closing tag, `<c-customer-card></c-customer-card>`.

## 4. One tag self-closing

**What you see:** a lone `<c-customer-greeting />` on line 3, with line 2 written right (or the slip on the last tag only).

- **VS Code:** two rows: `trailing-solidus` at `[Ln 3, Col 5]` and `closing-of-element-with-open-child-elements` at `[Ln 4, Col 1]`.
- **The deploy** fails the same way, at (3:5).

**Fix:** as in 2.

## 5. A closing tag missing, `<c-customer-card>`

**What you see:** line 2 is only `<c-customer-card>`, with no closing tag.

- **VS Code:** red under `</template>` and one row, `LWC1058: Invalid HTML syntax: closing-of-element-with-open-child-elements. …` at `[Ln 4, Col 1]` (with the greeting's line still there).
- **The deploy**, with the card alone on line 2:

```text
LWC1058: Invalid HTML syntax: closing-of-element-with-open-child-elements. For more information, please visit https://html.spec.whatwg.org/multipage/parsing.html#parse-error-closing-of-element-with-open-child-elements (3:1)
```

The file is `customerDesk.html`, line 3 column 1: the `</template>`.

**Fix:** add the closing tag, `</c-customer-card>`.

## 6. `c-` left out in the desk, `<customer-card></customer-card>`

**What you see:** the tags without `c-`:

```html
    <customer-card></customer-card>
```

- **VS Code:** marks nothing.
- **The deploy** fails:

```text
No MODULE named markup://customer:card found : [markup://c:customerDesk]
```

There is no line or column, and the file named is `customerDesk.js`.

**Fix:** `<c-customer-card></c-customer-card>`: `c-` in front (video 20).

## 7. The folder's name as it is, `<c-customerCard></c-customerCard>` in the desk

**What you see:** the folder's name copied as it is (video 20's slip):

```html
    <c-customerCard></c-customerCard>
```

- **VS Code:** marks nothing.
- **The deploy** fails: `Compilation Failure`, then:

```text
/c/customercard/customerCard.js:0,0 : LWC1010: Failed to resolve entry for module "customerCard".
```

There is no line or column. The file named is `customerDesk.js`, while the mistake sits in the desk's HTML.

**Fix:** every letter small and a hyphen where each capital was: `<c-customer-card></c-customer-card>`.

## 8. Two closing tags

**What you see:** a second closing tag after the first.

**Why:** in your VS Code, typing `</` right after an opening tag whose closing tag VS Code already added adds a second one.

**Fix:** delete one. (`</` typed at the end of line 2, after the closing tag, completes `</template>` instead.) Better: after `>`, never type the closing tag.

## 9. The meta file's deploy fails

**What you see:** the target is written with one underscore, `lightning_AppPage` (video 7's slip).

- **VS Code:** marks nothing.
- **The deploy** fails:

```text
lightning_AppPage is not a valid TARGETS
```

There is no line or column, and **the file named is `customerDesk.js`**, not the meta file. (Video 7's lesson again: the file named isn't always the one with the mistake.)

**Fix:** two underscores, `lightning__AppPage`. Save, deploy.

## 10. Each piece shows twice

**What you see (App Builder and the page):** the loose card and greeting are still on the page beside the desk's, or the desk was dropped twice (the pair shows twice, 12 px between the desks).

**Fix:** in Edit Page, click the extra copy, then its trash icon. Save, then ←, then a hard refresh: one desk.

**The desk went instead?** In **App Builder**, one blue frame round the card and the greeting together means the whole desk is selected (a click on the desk's inner card or greeting selects the whole desk). Drag `customerDesk` on again, onto the loose greeting's Customer name input, then remove each loose piece left at the top (the loose card may still be there too).

## 11. "Grace is gone after a refresh"

**What you see:** with the example's two greetings, you typed Grace in the lower input, refreshed, and both say Ryan.

**Why:** a hard refresh brings both greetings back to Ryan. Each copy starts as Ryan again, and nothing is stored.

## 12. "I deployed but the page looks the same"

**Fix:** **a hard refresh first**: Ctrl+Shift+R (Windows), Cmd+Shift+R (Mac). A plain reload isn't enough: 20 seconds after the two-greetings deploy it still showed one greeting. The same holds after App Builder's Save and ←: the tab still showed the old page 12 and 30 seconds later, until a hard refresh.

## 13. "The greeting doesn't show, and there's no error"

**What you see:** the page shows the card alone, with no greeting and no error.

**Why:** the greeting's tag went inside the card's tags. Escape, then Enter without End, puts the cursor at "Ln 3, Col 9", between the card's two tags, so `<c-customer-greeting></c-customer-greeting>` lands inside the card. The file is five lines:

```html
<template>
    <c-customer-card>
        <c-customer-greeting></c-customer-greeting>
    </c-customer-card>
</template>
```

- **VS Code** marks nothing.
- **The deploy** succeeds.
- **The page**, after a hard refresh: the card alone.

**Fix:** put each tag on its own line, the card's closing tag right after its opening tag, so the file is the four lines in the README.

**No End key?** Click to the right of the line's end instead. (In our VS Code a click right of a line's end lands at its end, "Ln 2, Col 23" and "Ln 3, Col 48" in the two checks. On a Mac, ⌘→.)

## 14. The deploy fails: "must be marked 'isExposed=true'"

**What you see:** the meta file says `false`, and the desk is already on a page. **The deploy** says, word for word:

```text
ERROR: : The customerDesk component must be marked 'isExposed=true' as it is being used on a Lightning page.
```

You also see the toast "Deploy completed with errors. Check output for details.", and the Output opens by itself.

**Fix:** the meta file's `true`, save, deploy again.

## 15. "The desk landed in the wrong place"

**What you see (App Builder):** the desk is not where you wanted it.

**Fix:** select it, drag it by its move handle to the top, above Customer name, then Save and do a hard refresh. The move handle is at the top right of the desk's frame, beside the trash icon. "The top" is the very top of the canvas, above customerName's "Full name" lines: dragged there, a green line shows along the canvas's top edge. (Customer name is also the label of the greeting's own input, inside the desk.)

Salesforce Help's words for moving a piece, from "Create and Configure Lightning Record or Home Pages": "Reorder components by dragging them around the canvas."
