# 012 · If / else in your HTML

The code at the end of **video 12** of *LWC & Apex from Zero: Code Along*, "One Message or Another: if / else in Your HTML". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#12 · LWC: One Message or Another: if / else in Your HTML](https://youtu.be/FIbMu0rUIcQ)

## What you built

A new component, `customerStatus`, that shows one message or another: "New customer", "Regular" or "Top customer", depending on `orderCount`.

- **`lwc:if`, `lwc:elseif` and `lwc:else`** are the if, else if and else you know from JavaScript, written in the HTML.
- A **getter asks each question**. `isNew` holds `this.orderCount === 0`. `isRegular` holds `this.orderCount < 10`. The HTML only names them: `lwc:if={isNew}`.
- `lwc:if` shows or hides whole parts of the page, tags and all. A getter that returns words only gives words.
- `orderCount` ends at **12**, so the page says "Top customer".

**`customerStatus.html`**:

```html
<template>
    <template lwc:if={isNew}>
        <p>New customer</p>
    </template>
    <template lwc:elseif={isRegular}>
        <p>Regular</p>
    </template>
    <template lwc:else>
        <p>Top customer</p>
    </template>
</template>
```

**`customerStatus.js`**:

```javascript
import { LightningElement } from 'lwc';

export default class CustomerStatus extends LightningElement {
    orderCount = 12;
    get isNew() {
        return this.orderCount === 0;
    }
    get isRegular() {
        return this.orderCount < 10;
    }
}
```

**`customerStatus.js-meta.xml`**:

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

The other components, `customerCard`, `customerGreeting` and `customerName`, are as video 11 left them (the small task is put back). Ignore the `__tests__` folders until video 82.

## Triple equals: `===`

Say it "triple equals". It asks: **is it exactly equal?**

- `0 === 0` is **true**.
- `'0' === 0` is **false**. `'0'` in quotes is text; `0` is a number. Text and a number are never exactly equal, even when they look alike.

A single `=` is different: it gives a value (`orderCount = 12;`). Older code writes `==`. We always write `===`.

## First true wins

The parts are asked from top to bottom, and the first true one shows.

With 0 orders, `isNew` and `isRegular` are **both** true. The order decides. In the video, Emma moved the Regular part above the New customer part and swapped the words `lwc:if` and `lwc:elseif`. Then 0 orders showed "Regular", not "New customer". She put it back.

With the parts in the right order, change line 4 of `customerStatus.js`, deploy, hard refresh:

| `orderCount` | The page says |
|---|---|
| 0 | New customer |
| 3 | Regular |
| 12 | Top customer |

## Where `lwc:if` can go

- On an **inner `<template>`** (what the video types): a wrapper the page doesn't show. Only its message shows.
- Straight on a tag such as `<p lwc:if={isNew}>`: this works too.
- **Never on the outer `<template>`**: the very first line of the file. See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

An earlier version of this lesson said only inner templates work. That was wrong: a tag works too.

## Emma's mistake: `lwc:else={isTop}`

Emma gave `lwc:else` a question of its own, because she thought every part needs one. VS Code draws a red line at once. The Problems list (Ctrl+Shift+M on Windows, Shift+Cmd+M on a Mac) reads it in three parts:

1. **The code:** `LWC1161`
2. **The words:** `lwc:else directive cannot have a value`
3. **Where:** `[Ln 8, Col 5]`

Whole line: `LWC1161: lwc:else directive cannot have a value`. `lwc:else` never asks a question: it shows when nothing above it is true. Delete `={isTop}` and the red goes at once.

## VS Code's added quote marks

When you type `lwc:if=`, your VS Code adds two quote marks after the `=`. Press **Backspace** once (Mac: the key labelled "delete"), right after the `=`, and both go. Then type `{isNew}` and `>`. Don't type the closing tags VS Code adds; if you do, see [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

1. Save the file, then **click inside the code**. The deploy command only shows when your cursor is in your code.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**.
4. Wait for the box at the bottom right: **SFDX: Deploy This Source to Org succeeded.**

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## Put it on the page

1. Open **Customer Desk** and choose the gear (top right), then **Edit Page**.
2. In the components list, under **Custom**, find `customerStatus`. Drag it under the First name box (`customerName`), onto the green line.
3. **Save**, then the back arrow at the top left.

## What you should see

On the **Customer Desk** tab, after a hard refresh (**Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac), in this order:

- Ryan Walker
- Walker Logistics, Austin
- Hello, Ryan!
- the Customer name box
- Full name: Ryan Walker
- Hello, Ryan Walker!
- the First name box
- **Top customer**

Only one of the three messages shows at a time. After each deploy, hard refresh: a plain reload may still show the old line.

## Step by step: typing it yourself

1. Create the component: command palette, `create lightning`, **SFDX: Create Lightning Web Component**. Choose `default`, name it `customerStatus`, choose `force-app/main/default/lwc`.
2. In `customerStatus.html`, on line 2, type `<template lwc:if=`. Backspace once to remove the two quote marks. Type `{isNew}` and `>`. Press Enter and type `<p>New customer`. Don't type the closing tags VS Code adds. Save.
3. Add the `lwc:elseif={isRegular}` part and its `<p>Regular</p>`, then the `lwc:else` part with `<p>Top customer</p>`, each after the closing tag above it. **Nothing goes after `lwc:else`.** You should see eleven lines and no red.
4. In `customerStatus.js`, add `orderCount = 12;` and the two getters. When you type a getter's `{`, VS Code adds a `}`: don't type another.
5. In `customerStatus.js-meta.xml`, change `<isExposed>false</isExposed>` to `true`, and add the `targets` lines from the block above.
6. Deploy, put `customerStatus` on Customer Desk, hard refresh.

## The small task: try it first

In `customerName`, show **"No first name yet."** when the First name box is empty. Use a getter called `noFirstName`, and `lwc:if` / `lwc:else`. When you have seen it work, **put both files back**. Video 13 opens with the answer.

### The answer

Only look after you've tried it.

In `customerName.js`, under the greeting getter:

```javascript
    get noFirstName() {
        return this.firstName === '';
    }
```

In `customerName.html`, replace line 3, `<p>{greeting}</p>`, with two inner templates:

```html
    <template lwc:if={noFirstName}>
        <p>No first name yet.</p>
    </template>
    <template lwc:else>
        <p>{greeting}</p>
    </template>
```

What you see after deploy and a hard refresh: the box starts empty, but `firstName` is still Ryan, so the page says **Hello, Ryan Walker!** To see the message, type Grace (Hello, Grace Walker!), then empty the box: "Full name: Walker" and **No first name yet.**

Then put both files back as video 11 left them.

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)
