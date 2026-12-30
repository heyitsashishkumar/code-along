# 026 · A setter: work it out when the parent hands it in

The code at the end of **video 26** of *LWC & Apex from Zero: Code Along*, "#26 · LWC: A Setter: Work It Out When the Parent Hands It In". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#26 · LWC: A Setter: Work It Out When the Parent Hands It In](https://youtu.be/bdjTAXWLeM0)

This folder is the whole project at the end of video 26: video 25's project, with two changed files, both in `contactTile`. No new component and no meta file changed. `contactList` (video 25's two files), the desk and every other component are as video 25 left them.

## What you built

A tile that keeps the customer the list hands it and works out the customer's initials right then.

- `contactTile`'s `@api contact;` becomes a pair: a getter, `get contact()`, and a setter, `set contact(value)`. The list's `contact={contact}` is unchanged. It now hands each customer to the setter.
- The setter keeps the value in `_contact` and works out `initials` from the name: `split(' ')` cuts the name at its space, `map((word) => word.charAt(0))` takes each word's first letter, and `join('')` glues the letters together. When no customer is handed in, it gives `''`.
- The getter gives `_contact` back each time the page asks, so `handleClick` still reads `this.contact.Id`.
- The HTML shows the initials, a space and the name, only when there is a customer: `lwc:if={contact}` (video 25).
- On the Customer Desk page, after a hard refresh, you see six tiles in the array's order, each with its initials: `RW Ryan Walker`, `GW Grace Walker`, `PG Paul Green`, `NG Nina Green`, `LH Laura Hayes`, `ZK Zack King`. No size changes: each tile is 19.5 px high, as before. A click on Ryan's tile shows "Selected: Ryan Walker", and a click on the third tile shows "Selected: Paul Green".

**`contactTile.js`** (twenty-two lines; line 4 is now `_contact;` and lines 5 to 16 are new, with `@api` alone on line 7):

```js
import { LightningElement, api } from 'lwc';

export default class ContactTile extends LightningElement {
    _contact;
    initials;

    @api
    get contact() {
        return this._contact;
    }
    set contact(value) {
        this._contact = value;
        this.initials = value
            ? value.Name.split(' ').map((word) => word.charAt(0)).join('')
            : '';
    }

    handleClick() {
        const event = new CustomEvent('select', { detail: this.contact.Id });
        this.dispatchEvent(event);
    }
}
```

`handleClick` and its `select` event are as video 24 left them.

**`contactTile.html`** (three lines; line 2 gains ` lwc:if={contact}` after `<p` and `{initials} ` before `{contact.Name}`):

```html
<template>
    <p lwc:if={contact} onclick={handleClick}>{initials} {contact.Name}</p>
</template>
```

`contactList.js`, `contactList.html` and the meta files are not changed. The `__tests__` folders wait until video 82.

## Why it works

- The list's `contact={contact}` hands each customer to the tile's **setter**, `set contact(value)`. The setter runs when the parent hands the value in.
- **`@api` goes on just one of the pair**, never both. Salesforce's guide puts it on the getter, for consistency, and so do we: `@api` sits alone on the line above `get contact() {`. Because `@api` marks the pair, `contact` is still the name the list sets.
- **The setter keeps the value in `_contact`.** Nothing lands in a field by itself: if the setter never writes `this._contact = value;`, the getter has nothing to give back (TROUBLESHOOTING 1).
- **The getter gives `_contact` back each time the page asks.** The HTML's `{contact.Name}` and `handleClick`'s `this.contact.Id` both go through it.
- **`split(' ')`** cuts the name at its space into a list of words. **`map`** hands each word to the job `(word) => word.charAt(0)` and gives back a new list of first letters (`charAt(0)`: the first letter is number zero, as in video 10). **`join('')`** glues the letters together with nothing between them: `RW`.
- **`value ? … : ''`** is a short if/else that gives back a value: the initials when a customer is handed in, and a text with no characters (two quote marks with nothing between them) when none is.
- **`lwc:if={contact}`** shows the line only when there is a customer (video 25).
- **The order, as we recorded it** (a throwaway log, never on camera): on the page's first draw, each tile's setter runs when its customer is handed in, before the HTML reads the getter. A click runs the getter (in `handleClick`) and never the setter. A hard refresh hands the six customers in again. We make no claim about how many times anything runs, or how fast.
- **Why `_contact`.** Writing `contact`, from any line, runs its setter. So if the setter wrote `this.contact = value`, it would run itself again and again (what the page then shows: TROUBLESHOOTING 2). The value is kept in a field with another name. Any other name works, as long as it isn't `contact`. The underscore is only our habit for that name, not a JavaScript rule. Salesforce's guide keeps the value in a field whose name starts with an underscore, `_uppercaseItemName`, and lwc-recipes' `todoList` has our shape (`_todos`, `@api` above `get todos()`, and `set todos(value)` with `this._todos = value;` first).
- **A getter could work the initials out too**: a `get initials()` runs each time the page asks, as video 10's small task did. The guide gives the setter's job: to run code each time the value is handed in. Here the setter works the initials out right then.
- **No expose step.** The desk is unchanged, and only the tile changes inside it.

## The problem first (watch only in the video)

Until now the tile only shows the name it's handed, and works nothing out. To show initials, something has to work them out from the name as the customer is handed in. A setter runs when the parent hands the value in, so it is the place for that job.

## Emma's slip (watch only in the video)

Emma types the setter with the initials line but no line that keeps the value:

```js
    set contact(value) {
        this.initials =
            value.Name.split(' ').map((word) => word.charAt(0)).join('');
    }
```

VS Code marks nothing in these lines. The deploy succeeds. The page, after a hard refresh and before any click, shows the red box "A Component Error has occurred!" with the Message "Cannot read properties of undefined (reading 'Name')". The desk, the greeting and the tiles are gone, so there is nothing to click. The setter worked out the initials but never kept the customer, so the getter gave back nothing, and `{contact.Name}` read the name of nothing.

The fix: add `this._contact = value;` as the setter's first line. Save, deploy the tile, hard refresh.

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

**Deploy the tile from a `contactTile` file: one deploy sends both of its files.** "SFDX: Deploy This Source to Org" sends the component of the file that is open, so the `.js` and the `.html` ride in the same deploy. Save both files first. Only the tile changes, so the list and the desk need no deploy.

1. Open a `contactTile` file (for example `contactTile.js`) and click inside the code. The deploy command only shows when your cursor is in your code.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**. Wait for **SFDX: Deploy This Source to Org succeeded.**
4. Do a **hard refresh** on the Customer Desk tab: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac.

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## What you should see

On the **Customer Desk** tab, after a hard refresh: the desk first, with Ryan's cream card and "Hello, Ryan!" and its input, then six tiles in the array's order, each with its initials, a space and its name: **RW Ryan Walker, GW Grace Walker, PG Paul Green, NG Nina Green, LH Laura Hayes, ZK Zack King**. Nothing is lower than before: each tile is still 19.5 px high. There is no line under the tiles and no red box until you click. A click on Ryan's tile shows "Selected: Ryan Walker", and a click on the third tile "Selected: Paul Green", changing in place. A click on the initials part gives the same line. If you see the old page, hard refresh again: a plain reload can show the old page for a while after a deploy. If you see names with no initials, see TROUBLESHOOTING 15.

## Step by step: typing it yourself

Open `contactTile.js`, then follow these steps. Your VS Code may suggest words or close brackets for you (the notes below say what to press): compare your file with the folder's `contactTile.js` at the end.

1. **The fields.** In `contactTile.js`, highlight line 4, `    @api contact;` (click before `@api`, then Shift-click right of the end of the line), and type `_contact;` over it. Press Enter and type `initials;` (your VS Code indents line 5 itself, so type no leading spaces). Press Enter twice.
2. **The getter.** On line 7 type `@api` on its own line. In your VS Code, after `@api` a suggestion list opens: **press Escape, then Enter**. (Enter alone takes the suggestion and joins the next word onto `@api`: TROUBLESHOOTING 8.) On the new line type `get contact() {`: `(` adds `)`, and typing `)` steps over it; ` {` adds the closing `}`, and Enter moves it down onto its own line, so **you never type the closing `}`**. Press Enter, then type `return this._contact;`. (A suggestion list opens at `this.`: type on, and the right word, `_contact`, is the one it offers.)
3. **The setter.** Click right of the end of line 10, the getter's closing `}` (not the end of line 9: TROUBLESHOOTING 8), and press Enter. Type `set contact(value) {`. **Type `(value)` whole**: leaving it out and typing `value` later can make a suggestion add a stray word and a new `import` line at the top (TROUBLESHOOTING 8). Press Enter and type `this._contact = value;`. Press Enter and type `this.initials = value`. Here a suggestion list is open: **press Escape, then Enter**.
4. **The question mark line.** On the new line, press **Tab once** (it sits four spaces further in than the line above), then type `? value.Name.split(' ').map((word) => word.charAt(0)).join('')`. Each `(` and each `'` your VS Code closes by itself, and a closer you type steps over the one it added, so type the line as written. Press Enter and type `: '';`. Save.
5. **The HTML.** Open `contactTile.html`. Click right after `<p` on line 2 and type ` lwc:if={contact}`: `=` adds two quote marks, which **one Backspace removes**, and `{` inside the tag adds `}`, which a typed `}` steps over. Then click right before `{contact.Name}` and type `{initials} `: a `{` between the tags adds no `}`, so type `}` and then a space. Save.
6. **Deploy the tile**, from a `contactTile` file (above), then a **hard refresh**.

## The small task: try it first

On paper, with a made-up `orderTile.js`. Ten lines:

```js
    _order;
    label;

    @api
    get order() {
        return this._order;
    }
    set order(value) {
        this.label = value.count === 1 ? 'one pen' : 'many pens';
    }
```

The parent hands in `{ count: 3 }`. First, what does `label` become? Second, what does the getter, `get order`, give back?

Hint: the fork's two parts, and what the setter keeps.

### The answers

Only look after you've tried it.

1. **`'many pens'`**, since three isn't exactly one, so the no part wins.
2. **`undefined`**, because no line keeps the value in `_order`. The fix is a new line in the setter, before the `label` line: `this._order = value;`.

## The tests

The `__tests__` folders are the ones the create made, and they wait until video 82. If you run `npm test` anyway (inside this folder, after `npm install --ignore-scripts`), all 8 test files pass, 8 of 8 tests. We left every test as the create wrote it.

## Salesforce's and MDN's words

Word for word, as we read them (checked 2026-12-24 to 2026-12-26; Salesforce's pages use the typographic apostrophe, MDN's article text the straight one):

- Salesforce, **"Use Getters and Setters to Modify Data"** (in the sidebar: "Getters and Setters") (<https://developer.salesforce.com/docs/platform/lwc/guide/js-props-getters-setters.html>): "To execute logic each time a public property is set, write a custom setter." Then: "If you write a setter for a public property, you must also write a getter. Annotate either the getter or the setter with `@api`, but not both." Its Note: "For consistency, the examples in this guide and in the lwc-recipes repo annotate the getter and present the getter before the setter." And, for the underscore: "To hold the property value inside the getter and setter, use a field. This example uses the `_uppercaseItemName` property, which is prefixed with an underscore to indicate that the property is private." (Its field, `_uppercaseItemName`, starts with an underscore, as our `_contact` does.)
- **lwc-recipes, `todoList`** (the page's Tip) (<https://github.com/trailheadapps/lwc-recipes/tree/main/force-app/main/default/lwc/todoList>): Salesforce's own code with our shape. A pointer, not a quote.
- MDN, **"set"** (<https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Functions/set>): "The `set` syntax binds an object property to a function to be called when there is an attempt to set that property."
- MDN, **"String.prototype.split()"** (<https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/split>): "The `split()` method of `String` values takes a pattern and divides this string into an ordered list of substrings by searching for the pattern, puts these substrings into an array, and returns the array." For `split('')`: "If `separator` is an empty string (`""`), `str` is converted to an array of each of its UTF-16 "characters"…"
- MDN, **"Array.prototype.map()"** (<https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Array/map>): "The `map()` method of `Array` instances creates a new array populated with the results of calling a provided function on every element in the calling array."
- MDN, **"Array.prototype.join()"** (<https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Array/join>): "The `join()` method of `Array` instances returns a new string that is the concatenation of all elements in this array, separated by commas or a specified separator string." For the comma: "If omitted, the array elements are separated with a comma (",")."
- MDN, **"Conditional (ternary) operator"** (<https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Operators/Conditional_operator>): "This operator is frequently used as an alternative to an `if...else` statement." Beside it, MDN's own example of our check's shape: `const name = person ? person.name : "stranger";`.
- MDN, **"String.prototype.charAt()"** (<https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/charAt>): "The index of the first character is `0`…"
- MDN, **"InternalError: too much recursion"** (<https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Errors/Too_much_recursion#class_error_too_much_recursion>): "When a value is assigned to the property name (this.name = name;) JavaScript needs to set that property. When this happens, the setter function is triggered." Then: "This causes the function to call itself, again and again, making it infinitely recursive." And: "To avoid this problem, make sure that the property being assigned to inside the setter function is different from the one that initially triggered the setter."

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)

Before this: video 25. After this: video 27.
