# 017 · Base components: a card, an icon and a Reset button

The code at the end of **video 17** of *LWC & Apex from Zero: Code Along*, "Cards, Icons and a Button (Salesforce's Ready-Made Parts)". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#17 · LWC: Cards, Icons and a Button (Salesforce's Ready-Made Parts)](https://youtu.be/_Qo8WitTd0c)

## What you built

Two of Salesforce's ready-made parts, called **base components**. Their tags start with `lightning-`. You have used one already: `lightning-input`, the box in videos 9, 10 and 13.

- **`customerCard`** now sits inside a `lightning-card`. The card has a header with a round contact icon and the title "Customer". Ryan's two lines go between the card's tags, so they sit inside it.
- **`customerStatus`** has a `lightning-button`. Its label is "Reset", and a click sets `orderCount` to 0.

**`customerCard.html`**:

```html
<template>
    <lightning-card title="Customer" icon-name="standard:contact">
        <h1>Ryan Walker</h1>
        <p>Walker Logistics, Austin</p>
    </lightning-card>
</template>
```

**`customerStatus.html`** (lines 8 and 9 are new):

```html
<template>
    <lightning-input
        type="number"
        label="Orders"
        value={orderCount}
        onchange={handleOrderChange}>
    </lightning-input>
    <lightning-button label="Reset" onclick={handleReset}>
    </lightning-button>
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

**`customerStatus.js`** (lines 14 to 16 are new):

```js
import { LightningElement } from 'lwc';

export default class CustomerStatus extends LightningElement {
    orderCount = 12;
    get isNew() {
        return this.orderCount === 0;
    }
    get isRegular() {
        return this.orderCount < 10;
    }
    handleOrderChange(event) {
        this.orderCount = Number(event.target.value);
    }
    handleReset() {
        this.orderCount = 0;
    }
}
```

`customerCard.js` and the meta files are unchanged. The other components (`customerGreeting`, `customerName` and `productList`) are as you left them in the videos before. Ignore the `__tests__` folders until video 82. There is no CSS file yet: Ryan's lines touch the card's edge, and video 18 gives them room.

### Three rules from this video

- **`title` and `icon-name` are settings** on the card. In the HTML a setting's name is small letters with hyphens: `icon-name`, never `iconName` (VS Code and the deploy both say LWC1055).
- **An icon's name is a category, a colon and an icon**: `standard:contact`, `utility:down`.
- **`onclick={handleReset}`**: curly braces and just the method's name, with no round brackets. HTML's way, `onclick="handleReset()"`, does not work in LWC.

## Where icon names come from

Salesforce's component reference for `lightning-card` has an `icon-name` line. It says:

> The Lightning Design System name of the icon. Specify the name in the format 'utility:down' where 'utility' is the category, and 'down' is the specific icon to be displayed. The icon is displayed in the header before the title.

- The reference page: <https://developer.salesforce.com/docs/platform/lightning-component-reference/guide/lightning-card.html> (its Specifications tab has the `icon-name` line).
- The Lightning Design System site lists the icons: <https://www.lightningdesignsystem.com/>. Look for its icons pages.

The reference page's own examples use `standard:contact` and `standard:opportunity`.

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

1. Save the files, then open `customerStatus.js` (or any file you changed) and **click inside the code**. The deploy command only shows when your cursor is in your code. One deploy from one tab takes the whole component's files.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**.
4. Wait for the box at the bottom right: **SFDX: Deploy This Source to Org succeeded.**

Do it once for `customerCard` and once for `customerStatus`. Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## What you should see

On the **Customer Desk** tab, after a hard refresh (**Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac):

- Ryan's two lines are **inside a card**: a round purple tile with a contact icon, and "Customer" beside it. The rest of the page moves down. Ryan's two lines are now grey and flush with the card's left edge. That is right for now: video 18 gives them room.
- Under the **Orders** box, a **Reset** pill, then "Top customer".
- Click **Reset**: the box shows **0**, and the line says **New customer**. Type 5 in the box first and the line says "Regular"; Reset still gives 0 and "New customer". Click it twice: still 0.
- A hard refresh brings back **12** and "Top customer".

Still the old page? See "Still the old page after the deploy?" in [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

## The step-by-step typing

The video's your-turn cards point here. Each step is for **your own VS Code, with its default settings**. It adds things for you as you type: quote marks after `=`, closing tags after some `>`, and a closing bracket after `(` or `{`. The steps below take that into account, so each file you save matches the blocks above, letter for letter. If your VS Code behaves differently, just type the lines as they are in the blocks and delete anything extra.

### The card (`customerCard.html`)

Start from video 7's four lines. Open `customerCard.html`.

1. Click to the right of line 1 (`<template>`), press **End**, then **Enter**.
2. Type four spaces, then `<lightning-card title=`. VS Code adds a pair of quote marks after the `=`.
3. **Do not type the opening quote.** Type `Customer"`. Your closing quote steps over the one VS Code added.
4. Type ` icon-name=` (a space first), then `standard:contact"`, again without the opening quote.
5. Type `>`. VS Code adds `</lightning-card>` right after it, on line 2. **Press Shift+End, then Delete**, to remove it. (The closing tag goes on line 5.)
6. Click in line 3, hold **Shift** and press **Down** once, so lines 3 and 4 are selected. Press **Tab**: both move in four spaces.
7. Click to the right of line 4 (`<p>Walker Logistics, Austin</p>`), press **End**, then **Enter**.
8. Type `</`. VS Code writes `</lightning-card>` at once. Press **Shift+Tab** to move it back four spaces.
9. Save. Six lines.

### The button (`customerStatus.html`)

Open `customerStatus.html`. Seventeen lines.

1. Click to the right of line 7 (`    </lightning-input>`), press **End**, then **Enter**. The four spaces come free.
2. Type `<lightning-button label=`, then `Reset"` (no opening quote).
3. Type ` onclick=`. VS Code adds a pair of quote marks. Press **Backspace once**: it removes both.
4. Type `{handleReset}`. (The `{` adds a `}`, and the `}` you type steps over it.)
5. Type `>`. A small list shows `</lightning-button>`. **Press Escape** to close it.
6. Press **Enter**. The caret lands on line 9, indented eight spaces.
7. Type `</`. VS Code writes `</lightning-button>`. Press **Shift+Tab** to move it back four spaces.
8. Save. Nineteen lines.

Skipping Escape matters: without it, the first Enter only accepts the list's suggestion, and a second Enter leaves `</lightning-button>` one line too low.

### The JavaScript (`customerStatus.js`)

Open `customerStatus.js`. Fourteen lines.

1. Click to the right of line 13 (`    }`, the end of `handleOrderChange`), press **End**, then **Enter**. The four spaces come free.
2. Type `handleReset(`. VS Code adds the `)`. Type `)` and it steps over.
3. Type ` {` (a space, then the brace). VS Code adds a `}`.
4. Press **Enter once**. The caret is on line 15, indented eight spaces, and the `}` has moved to line 16 at four. **Do not type your own closing `}`.** It would make two.
5. Type `this.orderCount = 0;`
6. Save. Seventeen lines.

Your VS Code may show a red 1 in the status bar the whole time, even when your code is fine. See "ⓧ 1 in the status bar" in [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

## The small task: try it first

Add a second button, **Ten**, beside Reset. A click on Ten puts 10 in the Orders box.

1. In `customerStatus.html`, after the Reset button's two lines, add a `lightning-button` with the label "Ten" and `onclick={handleTen}`, and its closing tag.
2. In `customerStatus.js`, add a method `handleTen()` that sets `orderCount` to 10. Put it above the class's last `}`.
3. Save, deploy, hard refresh. Click Ten.
4. Then answer:
   1. Click Ten. Which message shows under the buttons, and what does the box show?
   2. Click Reset, then Ten. What does the box show after each click?
5. Then put both files back as in this folder, deploy and hard refresh.

You can type the Ten lines the same way as Reset's: from the end of line 9, `<lightning-button label=` `Ten"` ` onclick=` Backspace `{handleTen}` `>` Escape Enter `</` Shift+Tab. In the JavaScript, `handleTen(` `)` ` {` and one Enter, then `this.orderCount = 10;`.

### The answers

Only look after you've tried it.

1. **"Top customer"**, and the box shows **10**. `isRegular` asks `orderCount < 10`, and ten is not less than ten, so "Regular" does not win. Neither does "New customer", so the last template, "Top customer", shows.
2. **0, then 10.** Reset sets the field to 0, and `value={orderCount}` puts it in the box. Ten sets it to 10, and the box follows again.

The two buttons sit side by side on the same row. After your try, put both files back as in this folder.

Nothing happens on a click, or a red line or an error appears? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md). A `handleTen` pasted below the class's last `}` is "LWC1503: Parsing error: Missing semicolon?" there.

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)
