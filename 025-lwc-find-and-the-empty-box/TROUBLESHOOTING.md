# Troubleshooting · video 25

Find what you see below. Each entry says what you see, why, and what to do. Where it matters, it says which words come from **VS Code** (the editor's own marks), which come from **the deploy** (the box at the bottom right, or the command line), which come from **the page** (the Customer Desk tab) and which come from **the browser console**.

Five things hold for every entry.

- Each slip below was deployed from the finished project in `desk-org`. The page was read after a hard refresh, before a click and after a click on Ryan's tile.
- VS Code's marks were read in the recording profile; entries 16 to 18 come from a default VS Code. **VS Code marked nothing on any JavaScript slip.**
- A refused deploy never changes the page: the org keeps the last good version. The refusals' words below are the command-line deploy's; VS Code's Output was never opened.
- VS Code's hovers show your file's full path; the entries quote only the words after it, and the hovers' full path is left out. Error paths are written as `<the path to your project>`.
- "Script error." (entry 9) is the browser console's message at the click. **The browser masks the real error**, so the line never names the cause or your code.

1. [A red box before any click: the line with no `lwc:if`](#1-a-red-box-before-any-click-the-line-with-no-lwcif)
2. ["Selected: " with no name: `filter` in the getter](#2-selected--with-no-name-filter-in-the-getter)
3. [No line after a click: the Id compared as a number](#3-no-line-after-a-click-the-id-compared-as-a-number)
4. [No line after a click: the handler unchanged](#4-no-line-after-a-click-the-handler-unchanged)
5. [The deploy refused: a comparison inside `lwc:if`](#5-the-deploy-refused-a-comparison-inside-lwcif)
6. [No line, no error: the getter without `return`](#6-no-line-no-error-the-getter-without-return)
7. [No line, no error: the arrow with curly braces and no `return`](#7-no-line-no-error-the-arrow-with-curly-braces-and-no-return)
8. [A red box before any click: `this.` left out in the getter](#8-a-red-box-before-any-click-this-left-out-in-the-getter)
9. ["Script error." at each click: `this.` left out in the handler](#9-script-error-at-each-click-this-left-out-in-the-handler)
10. [No line, no error: the whole event kept](#10-no-line-no-error-the-whole-event-kept)
11. [No line, no error: two spellings of the field](#11-no-line-no-error-two-spellings-of-the-field)
12. [No line, no error: the getter's name with a small c in the HTML](#12-no-line-no-error-the-getters-name-with-a-small-c-in-the-html)
13. [No line, no error: the field never declared](#13-no-line-no-error-the-field-never-declared)
14. [`lwc:if` on an inner template: fine; on the outer template: refused](#14-lwcif-on-an-inner-template-fine-on-the-outer-template-refused)
15. ["I deployed but the page looks the same"](#15-i-deployed-but-the-page-looks-the-same)
16. [A red wavy line: quote marks left in](#16-a-red-wavy-line-quote-marks-left-in)
17. [An extra line in your VS Code](#17-an-extra-line-in-your-vs-code)
18. [Red marks after a wrong click](#18-red-marks-after-a-wrong-click)

## 1. A red box before any click: the line with no `lwc:if`

**What you see:** line 6 of `contactList.html` is `<p>Selected: {selectedContact.Name}</p>`, with no `lwc:if` (Emma's slip in the video).

- **VS Code:** nothing.
- **The deploy:** succeeds.
- **The page**, after a hard refresh, before any click, in Chrome and Edge: the red box "A Component Error has occurred!" with the Message `Cannot read properties of undefined (reading 'Name')`. The whole desk is gone (only customerName, customerStatus and productList show), so there is no tile to click.

**Why:** before a click `selectedContact` is `undefined`, and the line tried to read `Name` from nothing. With `null` in place of `undefined` the Message is `Cannot read properties of null (reading 'Name')`.

**Fix:** put `lwc:if={selectedContact}` on the `<p>`. Save, deploy the list, hard refresh.

## 2. "Selected: " with no name: `filter` in the getter

**What you see:** the getter uses `this.contacts.filter(` where it should use `find`.

- **VS Code:** nothing.
- **The deploy:** succeeds.
- **The page:** shows the seventh line "Selected: " with nothing after it, before any click and after one.
- **The browser console:** nothing.

**Why:** `filter` hands back a new array, which counts as yes, and an array has no `Name`. Any yes value with no `Name` shows the same bare line (seen with `'0'`, `[]`, `{}` and `3`).

**Fix:** `find`.

## 3. No line after a click: the Id compared as a number

**What you see:** the getter compares with `contact.Id === 1`, a number.

- **VS Code:** nothing.
- **The deploy:** succeeds.
- **The page:** no line before or after a click, and no error.

**Why:** every customer answers no, so `find` gives `undefined`. The Ids are text, and `===` says text and a number are never equal.

**Fix:** `contact.Id === this.selectedId`.

## 4. No line after a click: the handler unchanged

**What you see:** the handler still reads `console.log(event.detail);`, as in video 24.

- **VS Code:** nothing.
- **The deploy:** succeeds.
- **The page:** no line.
- **The browser console:** still prints `1` at a click on Ryan's tile.

**Fix:** type `this.selectedId = event.detail;` over the console line.

## 5. The deploy refused: a comparison inside `lwc:if`

**What you see:** a comparison between the curly braces. Two variants were tried.

`lwc:if={selectedContact !== undefined}`:

- **VS Code:** a red wavy line under `!==`, the tab's count "1", and a hover that reads "LWC1058: Invalid HTML syntax: unexpected-character-in-unquoted-attribute-value. For more information, please visit" and a link.
- **The deploy:** refuses it: `LWC1058: Invalid HTML syntax: unexpected-character-in-unquoted-attribute-value. For more information, please visit https://html.spec.whatwg.org/multipage/parsing.html#parse-error-unexpected-character-in-unquoted-attribute-value (6:34)`, in `contactList.html`, line 6, column 34, 1 error.

`lwc:if={selectedId === '1'}`:

- **VS Code:** a red wavy line under `===` and `'1'`, the tab's count "4" (its hover words were not read).
- **The deploy:** refuses it: `LWC1058: Invalid HTML syntax: unexpected-equals-sign-before-attribute-name. For more information, please visit https://html.spec.whatwg.org/multipage/parsing.html#parse-error-unexpected-equals-sign-before-attribute-name (6:27)`, line 6, column 27.

**The page** stays the old one: the org keeps the last good version.

**Why:** Salesforce's HTML Template Directives page says: "Complex expressions like `!condition`, `object?.property?.condition` or `sum % 2 === 1` aren’t supported. To compute such expressions, use a getter in the JavaScript class."

**Fix:** name the getter only, `lwc:if={selectedContact}`.

## 6. No line, no error: the getter without `return`

**What you see:** the getter's body is `this.contacts.find(...)` with no `return` in front.

- **VS Code:** nothing.
- **The deploy:** succeeds.
- **The page:** no line before or after a click, and no error.

**Why:** a getter that returns nothing gives `undefined` (MDN, "JavaScript data types and data structures": "A function returns `undefined` if a value was not `returned`."), and `lwc:if` shows nothing for it.

**Fix:** `return` before `this.contacts.find(`.

## 7. No line, no error: the arrow with curly braces and no `return`

**What you see:** `(contact) => { contact.Id === this.selectedId; }`.

- **VS Code:** nothing.
- **The deploy:** succeeds.
- **The page:** no line before or after a click, and no error.

**Fix:** no braces, as the video types it (video 15: braces and `return` go together).

## 8. A red box before any click: `this.` left out in the getter

**What you see:** `contacts.find(` (variant 1) or `=== selectedId` (variant 2), with no `this.`.

- **VS Code:** nothing.
- **The deploy:** succeeds.
- **The page**, after a hard refresh, before any click, in Chrome and Edge: the red box "A Component Error has occurred!" with the Message `contacts is not defined` (variant 1) or `selectedId is not defined` (variant 2). The whole desk is gone, so there is no tile to click.

**Fix:** `this.contacts` and `this.selectedId`.

## 9. "Script error." at each click: `this.` left out in the handler

**What you see:** the handler's line is `selectedId = event.detail;`, with no `this.`.

- **VS Code:** nothing.
- **The deploy:** succeeds.
- **The page:** no line before a click, and after one no line, red box or toast.
- **The browser console:** one error line, "Script error.", at each click. It is masked: the browser hides the real error, so the line doesn't name the cause.

**Fix:** `this.selectedId = event.detail;`.

## 10. No line, no error: the whole event kept

**What you see:** the handler's line is `this.selectedId = event;`.

- **VS Code:** nothing.
- **The deploy:** succeeds.
- **The page:** no line after a click, and no error.

**Fix:** `event.detail`, the Id the tile put in the event (video 24).

## 11. No line, no error: two spellings of the field

**What you see:** `selectedID` in the getter and `selectedId` in the handler.

- **VS Code:** nothing.
- **The deploy:** succeeds.
- **The page:** no line after a click, and no error.

**Fix:** `selectedId`, capital I, small d, in the field, the handler and the getter.

## 12. No line, no error: the getter's name with a small c in the HTML

**What you see:** `lwc:if={selectedcontact}` (variant 1), or both names with a small c (variant 2).

- **VS Code:** nothing.
- **The deploy:** succeeds (an unknown name is not refused).
- **The page:** no line before or after a click, and no error.

**Fix:** `selectedContact`, capital C, in both places, as in the getter.

## 13. No line, no error: the field never declared

**What you see:** no `selectedId;` line after the array, with the handler's line kept.

- **VS Code:** nothing.
- **The deploy:** succeeds.
- **The page:** no line after a click on Ryan's tile or on the third tile, and no error.

**Fix:** `selectedId;` after the array, as line 12.

## 14. `lwc:if` on an inner template: fine; on the outer template: refused

On an inner template, `<template lwc:if={selectedContact}>` around the `<p>`, the deploy succeeds, the page is the same, and VS Code marks nothing. That is not a mistake.

On the outer `<template>`:

- **VS Code:** a red wavy line on the first lines, the tab's count "1", and a hover that reads "LWC1080: Root template has unknown or disallowed attributes: lwc:if" (source `lwc`).
- **The deploy:** refuses it: `LWC1080: Root template has unknown or disallowed attributes: lwc:if (1:1)`, in `contactList.html`, line 1, column 1, 1 error.
- **The page** stays the old one.

**Why:** Salesforce's Render DOM Elements Conditionally page says: "The outer `<template>` tag is the root template element and must not have a directive."

**Fix:** put it on the `<p>`, or on an inner template.

## 15. "I deployed but the page looks the same"

A plain reload about 32 seconds after a deploy showed the old page once in four tries. A hard refresh, **Ctrl+Shift+R** on Windows or **Cmd+Shift+R** on a Mac, shows the new one. Today the page also looks the same until you click a tile.

If `contactList.html` was not saved before the deploy, the new JavaScript runs with the old HTML: six tiles and no line at any click.

**Fix:** save both files, deploy the list, hard refresh.

## 16. A red wavy line: quote marks left in

**What you see:** `lwc:if="{selectedContact}"`, with quote marks round the curly braces.

- **VS Code:** a red wavy line under the quoted value, the tab's count "1" (its hover words were not read).

Your VS Code adds two quote marks after `=`: one Backspace right after removes both.

**Fix:** no quote marks round the curly braces.

## 17. An extra line in your VS Code

Enter after `find(` moves the `)` VS Code added to a line of its own, and after you type `);` on line 20 it stays alone on line 21.

**Fix:** compare your getter with the card. Only if a line holds just that `)`, put the cursor on it (a click on it, or the Down arrow from line 20's end), then use Delete Line:

- **Ctrl+Shift+K on Windows**, as VS Code's "Keyboard shortcuts for Windows" lists it: "Ctrl+Shift+K Delete line" (<https://code.visualstudio.com/shortcuts/keyboard-shortcuts-windows.pdf>). We never pressed it on Windows.
- **Shift+Cmd+K on a Mac**, as VS Code's "Keyboard shortcuts for macOS" lists it: "⇧⌘K Delete line" (<https://code.visualstudio.com/shortcuts/keyboard-shortcuts-macos.pdf>). We pressed it on a Mac.

Other extra lines, and what to do:

- **A second `}` under the getter** means it was typed after VS Code added one: delete one, then save the file again.
- **A second `</p>` at the end of line 6** means it was typed after VS Code added one: delete one.
- **A wrong word after Enter** means a suggestion list took the key (its first row `ariaCurrent` after `this.`; `flat` highlighted after `contacts.`; an Emmet suggestion after `{selectedContact.Name`): delete the word, and press Escape to close a list, never Enter.
- **A line fewer than the card** means a line was deleted that should stay: undo with Ctrl+Z (Cmd+Z on a Mac), as video 13 did, until it is back, then save the file again. No mark or page is claimed for it.
- **A line fewer and nothing deleted:** your VS Code added no `}` (type it, as the card's line 21 shows), or the `return` is on one line (it works the same). Don't undo. We didn't run this in a default VS Code, and no mark or page is claimed for it.

Whatever you fix in `contactList.js` after saving it, the extra line included, save it again: a deploy sends the files as saved (entry 15).

## 18. Red marks after a wrong click

- The getter typed after line 15's end instead of line 16's lands inside `handleSelect`: red marks, and the status bar's count "5".
- The getter typed after line 17's `}` lands outside the class: red marks.
- The HTML line typed after line 4's end instead of line 5's pushes the `>` of `</c-contact-tile>` after the new line: red marks, and the count "3".

**Fix:** undo the typing, click right of the line the card names, and type it again.
