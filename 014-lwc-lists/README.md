# 014 · Lists with for:each

The code at the end of **video 14** of *LWC & Apex from Zero: Code Along*, "Lists: for:each and key". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#14 · LWC: Lists: for:each and key](https://youtu.be/W2m3t5lXJ6c)

## What you built

A new component, `productList`, that shows a price list: three products, one line each, under "Top customer".

- The JavaScript holds the list: an array of three products, in square brackets. Each product is an object in curly braces: a name, a colon, a value, with commas between.
- The HTML is a `ul` with one `li` per product. You write the `li` once. `for:each` draws it once for each product.
- The price is **text**: `'$12,000'`, in quotes, so the page shows exactly what is written. A number would show `12000`.

The three words, and their rules:

- **`for:each={products}`**: curly braces, because `products` is a value from the JavaScript.
- **`for:item="product"`**: quotes, because `product` is a new name you are making up, for the one product being drawn.
- **`key={product.id}`**: on the tag that repeats, the `li` (not the inner `template`). A key tells the lines apart, like a roll number. Every product needs a different id. Nothing warns you if two ids are the same, so keep them different.

**`productList.js`**:

```js
import { LightningElement } from 'lwc';

export default class ProductList extends LightningElement {
    products = [
        { id: 1, name: 'Steel racks', price: '$12,000' },
        { id: 2, name: 'Plastic crates', price: '$450' },
        { id: 3, name: 'Packing tape', price: '$150' }
    ];
}
```

**`productList.html`**:

```html
<template>
    <ul>
        <template for:each={products} for:item="product">
            <li key={product.id}>{product.name} {product.price}</li>
        </template>
    </ul>
</template>
```

**`productList.js-meta.xml`**:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<LightningComponentBundle xmlns="http://soap.sforce.com/2006/04/metadata">
    <apiVersion>68.0</apiVersion>
    <isExposed>true</isExposed>
    <targets>
        <target>lightning__AppPage</target>
    </targets>
</LightningComponentBundle>
```

The other four components (`customerCard`, `customerGreeting`, `customerName`, `customerStatus`) are as the earlier videos left them, and are in this folder so it is a complete project. Ignore the `__tests__` folders until video 82.

## Step by step: typing it yourself

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5).

1. **Create the component.** Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac. Type `create lightning`, choose **SFDX: Create Lightning Web Component**, choose the default, name it `productList` (a small `p`, a capital `L`), and press Enter on `force-app/main/default/lwc`. You should see `productList` under the other four components, with three files and a `__tests__` folder.
2. **The JavaScript first.** The HTML needs the products to draw them, so type the list first. In `productList.js`, add lines 4 to 8 inside the class (the `products = [ ... ];` block above). Your VS Code adds a closing bracket as you type: one Enter between line 3's braces is enough, `[` adds `]`, and after you type `];` an extra `]` stays alone on line 9. Delete it. A typed `}` or `'` steps over the one VS Code added. You should see nine lines and no red.
3. **The HTML.** In `productList.html`, type lines 2 to 6. VS Code adds `</ul>`, `</template>` and `</li>` for you, so don't type them. After `for:each=` and after `key=`, press Backspace once (it removes both quote marks) and type the curly braces. After `for:item=`, keep the quotes: type `product` between them. Save with **Ctrl+S** on Windows, **Cmd+S** on a Mac. You should see seven lines and no red.
4. **Expose it.** In `productList.js-meta.xml`, change `isExposed` from `false` to `true`, and add the three target lines (`targets`, the `target` and its closing tag): `lightning__AppPage`, with two underscores. A new component needs both changes. Save.
5. **Deploy.** With the meta file open and your cursor inside it, open the palette, type `deploy this`, choose **SFDX: Deploy This Source to Org**. Wait for **SFDX: Deploy This Source to Org succeeded.** at the bottom right. Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

6. **Place it on the page.** In your browser, on the **Customer Desk** tab, click the gear at the top right, then **Edit Page**. Under Custom, `productList` is last (search "product" if you can't see it). Drag it onto the canvas just under "Top customer", at the green line. Click **Save**, then the back arrow at the top left.
7. **Hard refresh:** **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac.

## What you should see

Under "Top customer", three lines, in this order:

- **Steel racks $12,000**
- **Plastic crates $450**
- **Packing tape $150**

There are no bullet points and no indent. That is normal: the page doesn't show them yet. Video 18 brings them back. The lines are the same size as "Top customer". Nothing else on the page changes.

While you type, VS Code shows red when a tag or a bracket is still open. That is normal. Finish the tag and the red goes.

Still the old page, or nothing under "Top customer"? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

## The small task: try it first

Mr Miller adds Bubble wrap, at three hundred dollars.

1. In `productList.js`, line 7: add a comma after Packing tape's `}`.
2. A new line 8: a fourth product, id 4, Bubble wrap, `'$300'`.
3. Save, deploy, hard refresh. How many lines show? Why does the HTML stay the same?
4. Put `productList.js` back, deploy and hard refresh.

Red on line 8, `',' expected.`? Line 7 needs its comma.

### The answers

Only look after you've tried it.

1. **Four lines:** "Bubble wrap $300" shows under "Packing tape $150".
2. **The HTML stays the same** because `for:each` draws its `li` once for each product in the array, however many there are. Only `productList.js` changed: a comma after line 7, and line 8:

```js
        { id: 4, name: 'Bubble wrap', price: '$300' }
```

Then put the file back as in this folder, deploy and hard refresh: three lines again.

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)
