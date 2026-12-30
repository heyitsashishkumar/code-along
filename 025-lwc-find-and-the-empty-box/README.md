# 025 · From an Id to a Customer: find, lwc:if and the Empty Box

The code at the end of **video 25** of *LWC & Apex from Zero: Code Along*, "#25 · LWC: From an Id to a Customer: find, lwc:if and the Empty Box". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: https://youtu.be/alkT_Sm47h4

This folder is the whole project at the end of video 25: video 24's project, with two changed files, both in `contactList`.

## What you built

The list now keeps the Id of the tile you clicked, works out which customer that is, and shows the customer's name under the tiles.

- `contactList.js` gets a field `selectedId;`, a handler that sets it (`this.selectedId = event.detail;`), and a getter `selectedContact` that uses `find`.
- `contactList.html` gets one new line, line 6: `<p lwc:if={selectedContact}>Selected: {selectedContact.Name}</p>`.
- Before any click there is no line on the page: no gap and no red box. After a click on Ryan's tile the page shows "Selected: Ryan Walker" under the six tiles; a click on the third tile changes it to "Selected: Paul Green".
- The handler no longer writes in the browser console: a click prints nothing there now.

**`contactList.js`** (twenty-two lines; lines 12, 15 and 18 to 21 are the new ones, and line 15 replaces video 24's `console.log(event.detail);`):

```js
import { LightningElement } from 'lwc';

export default class ContactList extends LightningElement {
    contacts = [
        { Id: '1', Name: 'Ryan Walker' },
        { Id: '2', Name: 'Grace Walker' },
        { Id: '3', Name: 'Paul Green' },
        { Id: '4', Name: 'Nina Green' },
        { Id: '5', Name: 'Laura Hayes' },
        { Id: '6', Name: 'Zack King' }
    ];
    selectedId;

    handleSelect(event) {
        this.selectedId = event.detail;
    }

    get selectedContact() {
        return this.contacts.find(
            (contact) => contact.Id === this.selectedId);
    }
}
```

**`contactList.html`** (seven lines; line 6 is the new one):

```html
<template>
    <template for:each={contacts} for:item="contact">
        <c-contact-tile key={contact.Id} contact={contact}
            onselect={handleSelect}></c-contact-tile>
    </template>
    <p lwc:if={selectedContact}>Selected: {selectedContact.Name}</p>
</template>
```

Neither file ends with a newline. Nothing else changed: no meta file, no new component, `contactTile`, the desk and every other component are as video 24 left them.

A note on the tests: the `__tests__` folders wait until video 82. If you run `npm test` anyway, 7 of the 8 test files pass, including `contactList`'s. The one the create made for `contactTile` fails: it makes a tile with no `contact` handed to it, and the tile reads `contact.Name`, so it throws "Cannot read properties of undefined (reading 'Name')". We left it as the create wrote it. The new handler and getter have no test.

## Why it works

- The handler sets a field (video 9): `this.selectedId = event.detail;` keeps the Id the tile sent in its `select` event (video 24).
- The getter reads that field and works the customer out every time the page asks (video 10), so the page follows the field.
- `find` calls the job `(contact) => contact.Id === this.selectedId` once for each customer, until one answers yes. It hands back that customer, or `undefined` when none does.
- `===` asks "exactly equal?". The Ids in `contacts` are text (`'1'` to `'6'`) and `event.detail` is text too, so they can match. A number such as `1` never equals the text `'1'` (TROUBLESHOOTING 3).
- `lwc:if` shows its tag only for a truthy value. Before any click `selectedId` has no value, `find` gives `undefined`, and the `<p>` is not there at all.
- The empty box: the video names five falsy values, `undefined`, `null`, `''`, `0` and `false`. They all count as no, so `lwc:if` shows nothing for them.

## `find` against `filter`

`filter` (video 15) hands back a new array of every match, here an array of one customer. `find` hands back the first match itself, or `undefined`. The page needs one customer with a `Name`, so the getter uses `find` (TROUBLESHOOTING 2 shows what `filter` does here).

## No expose step

The desk is unchanged and only the list changes inside it, so there is nothing to expose and no meta file to touch.

## The empty box and MDN's longer list

The video names five of MDN's nine falsy values. The other four are `NaN`, `-0`, `0n` and `document.all`.

**Not these.** `'0'`, `[]` and `{}` count as yes, as in MDN's own Truthy example line, `if ({}); if ([]); if (42); if ("0");`, and so does `3`. With `lwc:if`, each of them shows the line "Selected: " with nothing after it, since none has a `Name`.

## The browser console

The browser console also holds Salesforce's own lines, some yellow or red, none ours (7 when the page loads on our Mac; a red-box page holds three more). Today nothing of ours prints there.

## The problem first (watch only in the video)

The list gets the clicked customer's Id, but an Id is not a name: the page can't show who was clicked yet.

## Emma's slip (watch only in the video)

Emma types the new line without `lwc:if`: `<p>Selected: {selectedContact.Name}</p>`. VS Code marks nothing and the deploy succeeds. The page, after a hard refresh, shows a red box before any click (TROUBLESHOOTING 1). The fix is `lwc:if={selectedContact}` on the `<p>`.

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

**Deploy the list from a `contactList` file: one deploy sends both of its files.** We saw "Deploying 1 component", then "SFDX: Deploy This Source to Org succeeded."

1. Open a `contactList` file (for example `contactList.js`) and click inside the code. The deploy command only shows when your cursor is in your code.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**. Wait for **SFDX: Deploy This Source to Org succeeded.**

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## What you should see

On the **Customer Desk** tab, after a hard refresh (**Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac): the page looks exactly as in video 24, six tiles, with no line and no red box under them. Click Ryan's tile: "Selected: Ryan Walker" shows under the six tiles, and everything below moves down 19.5 px. Click the third tile: the line changes in place to "Selected: Paul Green". The same tile twice gives the same line. A click on the card, the greeting's input or the new line changes nothing. The page shows nothing else at a click, and after a plain reload or a hard refresh the line is gone. If you see the old page, hard refresh again (TROUBLESHOOTING 15).

## Step by step: typing it yourself

1. **The field.** In `contactList.js`, click right of the end of line 11 (`];`) and press Enter. Type `selectedId;`. Your VS Code indents the new line by itself, so type it with no spaces in front.
2. **The handler.** In `handleSelect`, click before `console`, Shift-click at the end of that line, and type `this.selectedId = event.detail;` over it.
3. **The getter.** After the handler's closing `}`, press Enter twice and type `get selectedContact() {`, then Enter. Type the `return` line, `return this.contacts.find(`, press Enter and type `(contact) => contact.Id === this.selectedId);`. The video splits the line after `find(`; one line works the same (Prettier's default 80 columns would keep it on one line of 79 characters).
4. **What your VS Code adds by itself.** `(` adds `)`, ` {` adds `}`, and Enter moves that `}` down, so you never type the getter's `}`. Enter after `find(` can leave its `)` alone on a line of its own. If yours did, delete only that line with Delete Line: **Ctrl+Shift+K** on Windows and **Shift+Cmd+K** on a Mac, as VS Code's own references list them (below: "Ctrl+Shift+K Delete line" in VS Code's Windows reference, "⇧⌘K Delete line" in its macOS reference). We pressed the Mac key; the Windows key we never pressed on Windows.
5. **Suggestion lists.** They open after `this.` and `contacts.`: press Escape to close them, never Enter. Save.
6. **The HTML.** In `contactList.html`, click right of the end of line 5 (`</template>`) and press Enter. Type `<p lwc:if={selectedContact}>Selected: {selectedContact.Name}</p>`. In your VS Code `=` adds two quote marks, which one Backspace removes; `{` adds `}`; `>` adds `</p>`. An Emmet suggestion may show: press Escape. Save.
7. **Deploy the list**, from a `contactList` file (above).
8. **A hard refresh**, Ctrl+Shift+R (Windows) or Cmd+Shift+R (Mac). A plain reload once showed the old page.
9. **Click a tile.**

If something looks different from the lines above, TROUBLESHOOTING 17 and 18 cover the extra lines and the red marks a wrong click can leave.

## The small task: try it first

On paper, with a made-up `petCard`. In its JavaScript:

```js
    pets = [
        { Id: '7', Name: 'Rex' },
        { Id: '8', Name: 'Milo' }
    ];
    chosenId = 8;

    get chosenPet() {
        return this.pets.find((pet) => pet.Id === this.chosenId);
    }
```

and in its HTML: `<p lwc:if={chosenPet}>{chosenPet.Name}</p>`.

First, what does the `find` method give back? Second, what does the page show: the line, a red box, or nothing?

Hint: triple equals, the empty box.

### The answers

Only look after you've tried it.

1. **`undefined`**, because the number `8` never exactly equals the text `'8'`.
2. **Nothing at all, and no error**, since `undefined` is in the empty box.

With quote marks, `chosenId = '8';`, the page shows Milo.

## Words from MDN and Salesforce

Word for word, as we read them (read 2026-12-23):

- **MDN, "Array.prototype.find()"** (<https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Array/find>): "The `find()` method of `Array` instances returns the first element in the provided array that satisfies the provided testing function. If no values satisfy the testing function, `undefined` is returned."
- **MDN, "Array.prototype.filter()"** (<https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Array/filter#description>): "It calls a provided `callbackFn` function once for each element in an array, and constructs a new array of all the values for which `callbackFn` returns a truthy value."
- **MDN, "Falsy"** (<https://developer.mozilla.org/en-US/docs/Glossary/Falsy>): "A falsy (sometimes written falsey) value is a value that is considered false when encountered in a Boolean context." Then "The following table provides a complete list of JavaScript falsy values:".
- **MDN, "Truthy"** (<https://developer.mozilla.org/en-US/docs/Glossary/Truthy>): "All values are truthy unless they are defined as falsy."
- **MDN, "JavaScript data types and data structures"** (<https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide/Data_structures#undefined_type>): "Conceptually, `undefined` indicates the absence of a value, while `null` indicates the absence of an object" and "Many methods, such as `Array.prototype.find()` and `Map.prototype.get()`, return `undefined` when no element is found."
- **Salesforce, "Render DOM Elements Conditionally"** (in the sidebar: "Render HTML Conditionally") (<https://developer.salesforce.com/docs/platform/lwc/guide/create-conditional.html>): "The `lwc:if|elseif` directives bind `{property}` to the template, removing and inserting DOM elements based on whether the data is a truthy or falsy value."
- **Salesforce, "HTML Template Directives"** (<https://developer.salesforce.com/docs/platform/lwc/guide/reference-directives.html#directives-for-html-elements>): "You can use certain directives on an HTML element, such as on a `<p>` tag, a base component, or your own custom component."

**The Delete Line keys.** VS Code's own references: "Keyboard shortcuts for Windows" (<https://code.visualstudio.com/shortcuts/keyboard-shortcuts-windows.pdf>), "Ctrl+Shift+K Delete line"; "Keyboard shortcuts for macOS" (<https://code.visualstudio.com/shortcuts/keyboard-shortcuts-macos.pdf>), "⇧⌘K Delete line".

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)

Before this: video 24. After this: video 26.
