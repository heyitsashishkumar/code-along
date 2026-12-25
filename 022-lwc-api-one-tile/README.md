# 022 · One tile, one customer

The code at the end of **video 22** of *LWC & Apex from Zero: Code Along*, "#22 · LWC: Parent to Child: @api (One Tile, One Customer)". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#22 · LWC: Parent to Child: @api (One Tile, One Customer)](https://youtu.be/gNTBywb8t5A)

This folder is the whole project at the end of video 22: video 21's project, plus a new `contactTile` component and two changed files in `customerDesk`.

## What you built

A tile that shows one customer, and a desk that hands each tile its own customer.

- `contactTile` is a new component with a **public field**, `contact`, made public with `@api`.
- `customerDesk` now holds two customers, `contact` and `grace`, and two tags: each one hands one customer object to its own tile.
- On the Customer Desk page you get two tiles under the greeting: Ryan Walker, then Grace Walker.

**`contactTile.html`** (three lines; line 2 is the one you type):

```html
<template>
    <p>{contact.Name}</p>
</template>
```

**`contactTile.js`** (five lines; line 1 changed, line 4 is the one you type):

```js
import { LightningElement, api } from 'lwc';

export default class ContactTile extends LightningElement {
    @api contact;
}
```

`contactTile.js-meta.xml` stays as the create wrote it (five lines, `apiVersion` 68.0, `isExposed` false). The `__tests__` folder is the one the create made; it waits until video 82.

**`customerDesk.js`** (six lines; lines 4 and 5 are new):

```js
import { LightningElement } from 'lwc';

export default class CustomerDesk extends LightningElement {
    contact = { Name: 'Ryan Walker' };
    grace = { Name: 'Grace Walker' };
}
```

**`customerDesk.html`** (six lines; lines 4 and 5 are new):

```html
<template>
    <c-customer-card></c-customer-card>
    <c-customer-greeting></c-customer-greeting>
    <c-contact-tile contact={contact}></c-contact-tile>
    <c-contact-tile contact={grace}></c-contact-tile>
</template>
```

`customerCard`, `customerGreeting`, `customerName`, `customerStatus` and `productList` are as video 21 left them.

A note on the tests: the `__tests__` folders wait until video 82. If you run `npm test` anyway, the one the create made for `contactTile` fails. It makes a tile with no `contact` handed to it, and the tile reads `contact.Name`: it's the same slip as the red box in TROUBLESHOOTING 1, in a test. We left it as the create wrote it.

## Why it works

- `@api` makes a field public, so the parent can set it. In Salesforce's words: "To expose a public property, decorate a field with `@api`."
- The **named import** `{ LightningElement, api }` picks `api` from `lwc`. Leave `api` out of the braces and the `@api` line is an error (TROUBLESHOOTING 4).
- In `contact={contact}`, the **left side** names the tile's public field, `contact`. The **right side**, in curly braces, is the desk's value: its field `contact`.
- Salesforce calls this **data binding**, and it runs one way: from the parent (the desk) to the child (the tile).
- A field of two words would be set with a kebab-case attribute: `contactName` in the tile becomes `contact-name=` in the desk. Salesforce says: "Property names in JavaScript are in camel case while HTML attribute names are in kebab case (dash-separated) to match HTML standards." and "HTML attributes in a template can't contain uppercase characters." Our `contact` is one word, so both sides are spelt the same.
- **Which "property"?** The red error box says "properties": those are the parts inside an object, its named values, like `Name`. Salesforce's "Bind Data in a Template" page says "dot notation that accesses a property from an object (person.firstName)". A "public property" is a component's field made public with `@api`; the video says "public field" for that.
- **No expose step.** The tile's meta file stays as created (`isExposed` false, no targets). In App Builder, the Custom list stays at six components, and a search for "tile" finds "0 results". The tile works inside the exposed desk, because only the desk sits on the page.

## The problem first (watch only in the video)

Start with `<p>Ryan Walker</p>` typed in the tile, and two bare tags in the desk. The page shows two tiles, and **both say Ryan Walker**: the tile can't know which customer it should show. Giving the tile a public field, and each tag its own customer, fixes it.

## Emma's slip (watch only in the video)

Emma types the second tag as `<c-contact-tile grace={grace}></c-contact-tile>`, then deploys. VS Code marks nothing and both deploys succeed. The page, after a hard refresh, shows Salesforce's red box: its title "A Component Error has occurred!", its Message `Cannot read properties of undefined (reading 'Name')`, and its Component Descriptor with the same words. The whole desk is gone (the card, the greeting and the tiles).

Read it part by part:

- **`Cannot read properties of undefined`**: something has no value.
- **`(reading 'Name')`**: the tile was reading `Name` from it, in `{contact.Name}`.
- Together: the tile's `contact` has no value. The left side of the tag says `grace`, but the tile's public field is `contact`.

The fix: the left side says `contact`, `<c-contact-tile contact={grace}></c-contact-tile>`. Save, deploy the desk, hard refresh.

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

**Deploy the tile first, then the desk.** "SFDX: Deploy This Source to Org" sends the component of the file that is open, so a deploy from a `customerDesk` file leaves the org's tile as it was.

1. Open a `contactTile` file (for example `contactTile.js`) and click inside the code. The deploy command only shows when your cursor is in your code.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**. Wait for **SFDX: Deploy This Source to Org succeeded.**
4. Open a `customerDesk` file (for example `customerDesk.html`) and do the same.

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## What you should see

On the **Customer Desk** tab, after a hard refresh (**Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac): the desk first, with Ryan's cream card and "Hello, Ryan!" and its input, then two tiles, **Ryan Walker** and **Grace Walker**, then the rest of the page, a little lower than before. If you see the old page, hard refresh again: a plain reload can show the old page for a while after a deploy.

## Step by step: typing it yourself

1. **Create the tile.** Open the command palette, type `create lightning` and choose **SFDX: Create Lightning Web Component**. At "Select template type" choose `default`. Type the name `contactTile` and press Enter. At "Select output directory" choose `force-app/main/default/lwc`. VS Code opens `contactTile.js` by itself.
2. **The tile's HTML.** Open `contactTile.html` from the Explorer. Click on line 2 and type `<p>{contact.Name}</p>`. In your VS Code, `<p>` adds `</p>` for you, but `{` adds no `}`: **type the closing `}` yourself**. A red mark shows on the `{` until you do, and a small list may linger: it's harmless. Save.
3. **The tile's JavaScript.** Open `contactTile.js`. On line 1, click right after `LightningElement` and type `, api`. Click at the end of line 3 (`...extends LightningElement {}`), press the left arrow so the cursor sits between the braces, and press Enter: your VS Code indents line 4. Type `@api contact;`. A small list and a red mark may show while you type `@api`; the space after it closes the list. Save.
4. **The desk's JavaScript.** Open `customerDesk.js`. Click right of line 3's end, press the left arrow (the cursor lands between the braces) and press Enter. Type the field `contact` holding `Ryan Walker`, as written above, then Enter and the field `grace` holding `Grace Walker`, the same way. Your VS Code adds the closing `}` and `'`; typing them only steps over. Save.
5. **The desk's HTML.** Open `customerDesk.html`. Click right of line 3's end and press Enter: line 4 opens, indented. Type `<c-contact-tile contact=`. A list of our tags opens as you type `<c-`: just keep typing. `=` adds two quote marks; **one Backspace removes both**. Type `{contact}`: `{` adds the closing `}`, and typing `}` steps over it. Type `>`: VS Code adds `</c-contact-tile>`. Press Escape to close any small list, then **press End** (on a Mac laptop, ⌘→), then Enter, and type line 5 the same way with `grace`. Save.
6. **Deploy the tile, then the desk** (above), then a **hard refresh**.

**The End key.** Microsoft's keyboard shortcut sheets for Windows and for macOS list, under "Basic editing", "Home / End Go to beginning/end of line": <https://code.visualstudio.com/shortcuts/keyboard-shortcuts-windows.pdf> and <https://code.visualstudio.com/shortcuts/keyboard-shortcuts-macos.pdf>. On a Mac laptop, ⌘→ does the same (we tested: on line 5, ⌘→ gives "Ln 5, Col 54", the same as End). Without End, Enter after the first tile's `>` puts the cursor between its two tags, and the second tile's tag goes inside the first one: only one tile shows, with no error (TROUBLESHOOTING 13).

## The small task: try it first

On paper, with a made-up field in the desk: `rachel = { Name: 'Rachel Davis' };`. Each of these two tags is tried alone in the desk:

1. `<c-contact-tile rachel={rachel}></c-contact-tile>`
2. `<c-contact-tile contact={rachel}></c-contact-tile>`

First, which one shows Rachel Davis? Second, what does the other show, and why?

Hint: the left side's rule.

### The answers

Only look after you've tried it.

1. **Line two** shows Rachel Davis, because its left side is `contact`.
2. **Line one** gives the red error box: the tile has no `rachel` field.

## Salesforce's words

Word for word, as we read them (Salesforce's pages, checked 2026-12-22):

- **"Public Properties"** (<https://developer.salesforce.com/docs/platform/lwc/guide/reactivity-public.html>): "To expose a public property, decorate a field with `@api`. Public properties define the API for a component." and "Import the `@api` decorator from `lwc`." Its tip: "Decorators are a JavaScript language feature. The `@api` decorator is unique to Lightning Web Components. A field can have only one decorator."
- **"Set Properties on Child Components"** (<https://developer.salesforce.com/docs/platform/lwc/guide/create-components-data-binding.html>): "To set the public `itemName` property, `todoApp.html` sets the `item-name` attribute on each `c-todo-item` component." Its second example has our shape exactly, the same word on both sides, `<c-child obj={obj}></c-child>` with `@api obj;`: "The reactive object `obj` is passed from the parent component to the child component." And one honest line on objects: "A non-primitive value like an object or array that's passed to a component is read-only." The page calls the left side an "attribute"; the video says "setting".
- **"Decorators"** (<https://developer.salesforce.com/docs/platform/lwc/guide/reference-decorators.html#api>), under "@api": "To expose a public property, decorate a field with `@api`."
- **"Component JavaScript File"** (<https://developer.salesforce.com/docs/platform/lwc/guide/create-components-javascript.html#lwc-import-declarations>), section "LWC Import Declarations": "You can use only these named imports for the `lwc` module." (then `LightningElement`, `api`, `track`, `wire`) and "You can import multiple names from the `lwc` module." ("Named imports" is the guide's term; "curly braces" is our own wording.)
- **"Data Flow"** (<https://developer.salesforce.com/docs/platform/lwc/guide/create-components-data-flow.html>), for "data binding": "If the parent owns the data, the parent can change the property value, which propagates down to the child component via the one-way data binding." and "data should flow in one direction, from parent to child".

Two more pages are named by title only: "Set Properties on Child Components" says the camel-case and kebab-case sentence above, and "Property and Attribute Names" says "HTML attributes in a template can't contain uppercase characters." The "which property" line comes from "Bind Data in a Template".

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)

Before this: video 21. After this: video 23.
