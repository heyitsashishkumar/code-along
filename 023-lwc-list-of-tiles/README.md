# 023 · A list of tiles

The code at the end of **video 23** of *LWC & Apex from Zero: Code Along*, "#23 · LWC: A List of Tiles". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#23 · LWC: A List of Tiles](https://youtu.be/gQvUOqLiyL4)

This folder is the whole project at the end of video 23: video 22's project, plus a new `contactList` component and two changed files in `customerDesk`.

## What you built

A list that owns six customers and draws video 22's `contactTile` once for each, and a desk that now holds only the list's tag.

- `contactList` is a new component. Its field `contacts` holds six customers, each an object with an `Id` and a `Name`.
- Its HTML uses `for:each`, `for:item` and a `key` to draw one `contactTile` per customer, and hands each tile its own customer with `contact={contact}`.
- `customerDesk` no longer holds any customers. It holds the card, the greeting and `<c-contact-list>`.
- On the Customer Desk page you get six tiles under the greeting, in the array's order: Ryan Walker, Grace Walker, Paul Green, Nina Green, Laura Hayes, Zack King.

**`contactList.js`** (twelve lines; lines 4 to 11 are the ones you type):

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
}
```

**`contactList.html`** (five lines; lines 2 to 4 are the ones you type):

```html
<template>
    <template for:each={contacts} for:item="contact">
        <c-contact-tile key={contact.Id} contact={contact}></c-contact-tile>
    </template>
</template>
```

`contactList.js-meta.xml` stays as the create wrote it (five lines, `apiVersion` 68.0, `isExposed` false). The `__tests__` folder is the one the create made; it waits until video 82.

**`customerDesk.html`** (five lines; line 4 is the new one):

```html
<template>
    <c-customer-card></c-customer-card>
    <c-customer-greeting></c-customer-greeting>
    <c-contact-list></c-contact-list>
</template>
```

**`customerDesk.js`** (four lines; its two old fields, `contact` and `grace`, are gone):

```js
import { LightningElement } from 'lwc';

export default class CustomerDesk extends LightningElement {
}
```

`contactTile` and every other component are as video 22 left them.

A note on the tests: the `__tests__` folders wait until video 82. If you run `npm test` anyway, 7 of the 8 test files pass, including `contactList`'s. The one the create made for `contactTile` fails: it makes a tile with no `contact` handed to it, and the tile reads `contact.Name`, so it throws "Cannot read properties of undefined (reading 'Name')". We left it as the create wrote it.

## Why it works

- `for:each={contacts}` draws the tile's tag once for each item in `contacts`. **On the page the tiles kept the array's order**: Paul Green was third, Zack King last. That is what the page showed when we tried it, not a sentence from Salesforce's docs.
- `for:item="contact"` names the one item being drawn. Use that name in the two places that need it: `key={contact.Id}` and `contact={contact}`.
- The **key**, each customer's `Id`, tells the page which tile is which. It goes on the tag that repeats, the tile's tag.
- In `contact={contact}`, the **left side** names the tile's public field, `contact` (video 22). The **right side** is the item being drawn. It's never `contacts`, the whole array.
- The tile is unchanged: it shows whatever customer it is handed.
- **No expose step.** The list's meta file stays as created (`isExposed` false, no targets). The list works inside the exposed desk, because only the desk sits on the page. Salesforce says: "If `isExposed` is `false`, the component isn't exposed in the builders."
- **Why `Id` and `Name` have capitals.** The tile reads `contact.Name`, and a name must match letter for letter. With small letters in the data, the six tiles stay blank and nothing warns (TROUBLESHOOTING 2). A Salesforce contact names these fields `Id` and `Name` too (Field Types and Contact, below), so the same tile can show real contacts later. Salesforce's own Render Lists example uses our names: an array `contacts` of objects with `Id` and `Name` (the Ids in quotes), and `<template for:each={contacts} for:item="contact">` holding `<li key={contact.Id}>{contact.Name}, {contact.Title}</li>`. Their "Wire Apex Methods to Lightning Web Components" page reads real contacts the same way: `SELECT Id, Name ... FROM Contact`, and `<p key={contact.Id}>{contact.Name}</p>`.
- **A child can't change what it was given.** The list owns the customers, and the tile only shows its customer. To change a name, change it in the list's array. Salesforce's Data Flow page: "A non-primitive value like an object or array that's passed to a component is read-only. The component cannot change the content of the object or array."
- **One honest line on objects.** Salesforce's Data Flow page recommends primitive values for public properties (quoted below). This video passes one object per tile, as video 22 did, because a customer will carry more than its name. That is our reason, not Salesforce's advice.

## The problem first (watch only in the video)

Do the desk by hand for six customers: six one-name fields in `customerDesk.js` (`contact`, `grace`, `paul`, `nina`, `laura`, `zack`) and six tile tags in `customerDesk.html`. That is ten lines in each file, and 529 characters in the twelve lines of fields and tags. Every new customer would mean two more lines in two files. A list that owns its customers and draws a tile for each fixes it.

## Emma's slip (watch only in the video)

Emma types the tile's tag in the list as `<c-contact-tile key={contact.Id} contact={contacts}></c-contact-tile>`: the right side names the array, with an `s`. VS Code marks nothing ("ⓧ 0 ⚠ 0") and both deploys succeed. The page, after a hard refresh, shows the desk's card and greeting, then **nothing**: no tiles, no red box, no words anywhere. Each of the six tiles was handed the whole array, and an array has no `Name`, so each shows nothing.

The fix: the right side says `contact`, the item, `contact={contact}`. Save, deploy the list, hard refresh.

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

**Deploy the list first, then the desk.** "SFDX: Deploy This Source to Org" sends the component of the file that is open, so a deploy from a `customerDesk` file leaves the org's list as it was. If the desk goes first, its deploy fails with "No MODULE named markup://c:contactList found" (TROUBLESHOOTING 13).

1. Open a `contactList` file (for example `contactList.js`) and click inside the code. The deploy command only shows when your cursor is in your code.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**. Wait for **SFDX: Deploy This Source to Org succeeded.**
4. Open a `customerDesk` file (for example `customerDesk.html`) and do the same.

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## What you should see

On the **Customer Desk** tab, after a hard refresh (**Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac): the desk first, with Ryan's cream card and "Hello, Ryan!" and its input, then six tiles in the array's order, **Ryan Walker, Grace Walker, Paul Green, Nina Green, Laura Hayes, Zack King**, then the rest of the page, 78 px lower than before (four more tiles of 19.5 px). If you see the old page, hard refresh again: a plain reload can show the old page for a while after a deploy.

## Step by step: typing it yourself

1. **Create the list.** Open the command palette, type `create lightning` and choose **SFDX: Create Lightning Web Component**. At "Select template type" choose `default`. Type the name `contactList` and press Enter. At "Select output directory" choose `force-app/main/default/lwc`. VS Code opens `contactList.js` by itself. (If the folders turn red and the status bar shows "ⓧ 1", see TROUBLESHOOTING 17.)
2. **The list's JavaScript.** In `contactList.js`, click right of the end of line 3 (`...extends LightningElement {}`), press the left arrow so the cursor sits between the braces, and press Enter: your VS Code indents line 4, and the class's `}` moves down. Type the field `contacts` with its six customers, as written above. **Type each line with no leading spaces: VS Code indents for you.** `[` adds `]`, `{` adds `}` and `'` adds `'`, and typing a `}` or a `'` steps over the one it added. After you type `];`, a stray `]` stays on line 12: the tab shows "2" and the status bar turns red. Press Down, then End (⌘→ on a Mac), then Backspace three times: that deletes the `]`, its four spaces and the line break (TROUBLESHOOTING 15). Save.
3. **The list's HTML.** Open `contactList.html`. Click on line 2, after its four spaces, and type `<template for:each={contacts} for:item="contact">`. In your VS Code, `for:each=` adds two quote marks: **one Backspace removes both**, then type `{contacts}` (`{` adds `}`, and typing `}` steps over it). `for:item=` adds two quote marks too: type `contact` between them. **Press End** (⌘→ on a Mac) to step past the closing quote, then type `>`: VS Code adds `</template>` and shows a one-row suggestion. Press Escape to hide it.
4. **The tile's tag.** Press Enter between the two template tags: line 3 opens, indented, and the closing `    </template>` sits on line 4 by itself. **Don't type line 4.** On line 3 type `<c-contact-tile key={contact.Id} contact={contact}>`. Each `=` adds two quote marks: one Backspace removes both, then type the braces (`{` adds `}`). Type `>`: VS Code adds `</c-contact-tile>`. Press Escape to hide any suggestions. Save.
5. **Deploy the list**, from a `contactList` file (above).
6. **The desk's HTML.** Open the `customerDesk` folder in the Explorer if it is closed, then `customerDesk.html`. Click right of the end of line 3, Shift-click right of the end of line 5, and press Backspace: the two tile tags are gone. Press Enter (line 4 opens, indented) and type `<c-contact-list>`: `>` adds the closing tag. Press Escape. Save.
7. **The desk's JavaScript.** Open `customerDesk.js`. Click right of the end of line 3, Shift-click right of the end of line 5, and press Backspace: the two fields are gone, and four lines are left. Save.
8. **Deploy the desk**, from a `customerDesk` file, then a **hard refresh**.

**The End key.** Microsoft's keyboard shortcut sheets for Windows and for macOS list, under "Basic editing", "Home / End Go to beginning/end of line": <https://code.visualstudio.com/shortcuts/keyboard-shortcuts-windows.pdf> and <https://code.visualstudio.com/shortcuts/keyboard-shortcuts-macos.pdf>. On a Mac laptop, ⌘→ does the same (we tested it in VS Code in video 22: the same as End).

## The small task: try it first

On paper, with a made-up field in `contactList.js`: `people = [ { Id: '7', Name: 'Kyle Parker' }, { Id: '8', Name: 'Steve Reed' } ];`. This is `contactList.html`'s line 3 (the lines around it are as in the list above, with `for:each={people}` and `for:item="person"`):

```html
        <c-contact-tile contact={people}></c-contact-tile>
```

First, what is line 3's tag missing? Second, what should its right side say?

Hint: the key rule, the right-side rule.

### The answers

Only look after you've tried it.

1. **A key**: `key={person.Id}`.
2. **`person`**, the item, not `people`, the whole array.

The corrected line: `        <c-contact-tile key={person.Id} contact={person}></c-contact-tile>`.

## Salesforce's words

Word for word, as we read them (Salesforce's pages, checked 2026-12-23):

- **"Render Lists"** (<https://developer.salesforce.com/docs/platform/lwc/guide/create-lists.html>): "When using the `for:each` directive, use `for:item="currentItem"` to access the current item." and "When a list changes, the framework uses the `key` to rerender only the item that changed." and "To assign a key to the first element in the nested template, use the `key={uniqueId}` directive." Its Important box: "Every item in a list must have a `key`. ... The `key` must be a string or a number, it can't be an object."
- **"Data Flow"** (<https://developer.salesforce.com/docs/platform/lwc/guide/create-components-data-flow.html>), section "Objects Passed to Components Are Read-Only" (`#objects-passed-to-components-are-read-only`): "A non-primitive value like an object or array that's passed to a component is read-only. The component cannot change the content of the object or array." Section "Use Primitive Values for Public Properties" (`#use-primitive-values-for-public-properties`): "We recommend using primitive data types for properties instead of using object data types."
- **"Set Properties on Child Components"** (<https://developer.salesforce.com/docs/platform/lwc/guide/create-components-data-binding.html>, `#set-a-non-primitive-value-on-a-child-component`): "A non-primitive value like an object or array that's passed to a component is read-only." Its Note: "This mutation error requires Lightning Web Security (LWS) and development mode. If you don't see the error, verify that LWS is enabled and debug mode is active." (TROUBLESHOOTING 16.)
- **"Field Types"**, in the Object Reference for the Salesforce Platform (<https://developer.salesforce.com/docs/platform/object-reference/guide/field-types.html#id-field-type>): "With rare exceptions, all objects in the API have a field of type ID. The field is named `Id` and contains a unique identifier for each record in the object."
- **"Contact"**, in the Object Reference for the Salesforce Platform (<https://developer.salesforce.com/docs/platform/object-reference/references/standard-objects/object-contact.html#name>): "Represents a contact, which is a person associated with an account." It lists a field `Name`.
- **"XML Configuration File Elements"** (<https://developer.salesforce.com/docs/platform/lwc/guide/reference-configuration-tags.html>, `#isexposed`): "If `isExposed` is `false`, the component isn't exposed in the builders."
- **"Wire Apex Methods to Lightning Web Components"** (<https://developer.salesforce.com/docs/platform/lwc/guide/apex-wire-method.html>), for "real contacts later": its example prints "a list of contacts returned by an Apex method", with `SELECT Id, Name ... FROM Contact` and `<p key={contact.Id}>{contact.Name}</p>`.

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)

Before this: video 22. After this: video 24.
