# 015 · Functions as values: filter, map and arrow functions

The code at the end of **video 15** of *LWC & Apex from Zero: Code Along*, "Functions as Values: filter, map and Arrow Functions". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#15 · LWC: Functions as Values: filter, map and Arrow Functions](https://youtu.be/xgHupYcAhhc)

## What you built

`productList` now shows only the products in stock, one line each, with a hyphen between the name and the price.

- Each product has an **`inStock`** field, `true` or `false`, with no quotes (quotes would make it text).
- **`filter`** keeps the items your function answers `true` for. It builds a new list and the old list stays whole. `get inStockProducts()` holds it.
- **`map`** makes one new item from each item, and keeps every answer in order. `get labels()` holds it, and reads `inStockProducts`: `this.inStockProducts`, with no round brackets after the name, because a getter is read like a field.
- A function can be **handed over as a value**. `filter((p) => p.inStock)` hands `filter` the job, and `filter` runs it, once for each product. We don't call it ourselves: no round brackets after the job.
- An **arrow function** writes the same job shorter, in three steps. Each step gives `filter` the same answers (`true`, `false`, `true`, `true`), so the page doesn't change between them:
  1. `function (p) { return p.inStock; }`
  2. `(p) => { return p.inStock; }`
  3. `(p) => p.inStock`

  Braces and `return` go together, or neither. Read the last one as "given p, give back p dot inStock".
- **`map` gives back objects**, `{ id, text }`, not just text. Each `li` needs a key, and text can repeat (names and prices can; ids never should). So `map` keeps the product's id beside the text, and the HTML uses `key={label.id}`.
- An arrow that gives back an object needs **round brackets around the curly braces**: `(p) => ({ id: p.id, text: ... })`. Without them the braces are the function's own lines (see TROUBLESHOOTING).
- **Plastic crates stays in the field** (`inStock: false`) and is left out of the list.

**`productList.html`** (lines 3 and 4 changed):

```html
<template>
    <ul>
        <template for:each={labels} for:item="label">
            <li key={label.id}>{label.text}</li>
        </template>
    </ul>
</template>
```

**`productList.js`** (lines 5 to 8 changed or new, lines 10 to 20 new):

```js
import { LightningElement } from 'lwc';

export default class ProductList extends LightningElement {
    products = [
        { id: 1, name: 'Steel racks', price: '$12,000', inStock: true },
        { id: 2, name: 'Plastic crates', price: '$450', inStock: false },
        { id: 3, name: 'Packing tape', price: '$150', inStock: true },
        { id: 4, name: 'Bubble wrap', price: '$300', inStock: true }
    ];

    get inStockProducts() {
        return this.products.filter((p) => p.inStock);
    }

    get labels() {
        return this.inStockProducts.map((p) => ({
            id: p.id,
            text: `${p.name} - ${p.price}`
        }));
    }
}
```

The separator is a plain hyphen with a space on each side, typed with the minus key. Any mark between the name and the price works.

`productList.js-meta.xml` is unchanged from video 14 (`isExposed` true, the target `lightning__AppPage`). `customerCard`, `customerGreeting`, `customerName` and `customerStatus` are as you left them after video 13 (ignore the `__tests__` folders until video 82).

## Type it step by step

Your VS Code may add closing brackets, braces, quotes and backticks by itself. Where Emma's doesn't, yours does: don't type what it already wrote. Details in [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

1. **`productList.js`: `inStock` on each product.** Click just before each line's closing `}` and type `, inStock: true` on lines 5 and 7, and `, inStock: false` on line 6. Then put a comma after Packing tape and type Bubble wrap back on line 8 with `inStock: true` (video 14's small task put it away), and save with **Ctrl+S** (Windows) or **Cmd+S** (Mac). No red.
2. **The getter with `filter`.** Under the field, type `get inStockProducts() {`, press Enter **once**, then type `return this.products.filter(function (p) { return p.inStock; });`. The getter's closing `}` is already there: don't type it. A little red while the getter's brace is open is normal.
3. **`productList.html`, line 3.** Double-click `products` and type `inStockProducts`. Save, deploy, hard refresh: three lines, without Plastic crates.
4. **The arrow, in three steps.** On line 12, delete the word `function` and the space after it, then type ` =>` after `(p)`. Save: no red. Then select `{ return ` (**Shift+Right arrow**, nine times), delete it, press **End**, select `; }` with **Shift+Left arrow** and delete it. Save. Line 12 is now `return this.products.filter((p) => p.inStock);`.
5. **The getter with `map`.** Under the first getter, type `get labels() {` and press Enter once. Type `return this.inStockProducts.map((p) => ({`, press Enter once (the `}))` is already on its own line), then `id: p.id,`, Enter, and `text: ` with a template literal in backticks: `` `${p.name} - ${p.price}` ``. Then type only the `;` at the end of the `}))` line.
6. **`productList.html`, lines 3 and 4.** On line 3, `labels` replaces `inStockProducts`, and `label` replaces `product`. Select line 4's text (**End**, then **Shift+Home**), delete it, and type `<li key={label.id}>{label.text}</li>`. Your VS Code adds the closing `</li>` after you type `>`: don't type it. Save.

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

1. Save both files, then open one in `productList` and **click inside the code**. The deploy command only shows when your cursor is in your code.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**.
4. Wait for the box at the bottom right: **SFDX: Deploy This Source to Org succeeded.**

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## What you should see

On the **Customer Desk** tab, under **Top customer**, three lines, in this order, with no bullets and no indent:

- **Steel racks - $12,000**
- **Packing tape - $150**
- **Bubble wrap - $300**

Plastic crates is not shown, but it is still in the field. The page is the old one? Do a hard refresh: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac.

## The small task: try it first

Packing tape sells out too. In `productList.js`, change line 7 to `inStock: false`, then save, deploy and hard refresh.

1. How many lines show?
2. Why did neither getter need a change?

When you've answered, put line 7 back to `inStock: true`, deploy and hard refresh: three lines again.

### The answers

Only look after you've tried it.

1. **Two lines:** "Steel racks - $12,000" and "Bubble wrap - $300".
2. **Neither getter changed** because each works its list out every time from the field. `filter` now gets `false` for Packing tape, and `map` gets only the two that are left.

Then put line 7 back to `true`. These answers open video 16, which starts from this folder's files.

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)

Before this: video 14, "Lists: for:each and key". Next: video 16, "iterator: the First and the Last".
