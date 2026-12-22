# 013 · Number boxes

The code at the end of **video 13** of *LWC & Apex from Zero: Code Along*, "Let the Staff Type It: Number Boxes and Number()". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#13 · LWC: Let the Staff Type It: Number Boxes and Number()](https://youtu.be/lGWd6ZDB0ms)

## What you built

A number box above the three messages. The staff type how many orders a customer has, and the message follows every key.

- `lightning-input type="number"` is the number box. `label="Orders"` names it.
- `value={orderCount}` fills the box from the field: it opens at 12.
- `onchange={handleOrderChange}` names the handler, as in video 9.
- `Number()` turns the typed text into a number: `this.orderCount = Number(event.target.value);`

**`customerStatus.html`** (seventeen lines; lines 2 to 7 are new):

```html
<template>
    <lightning-input
        type="number"
        label="Orders"
        value={orderCount}
        onchange={handleOrderChange}>
    </lightning-input>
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

**`customerStatus.js`** (fourteen lines; lines 11 to 13 are new):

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
}
```

`customerStatus.js-meta.xml` is unchanged from video 12 (`isExposed` true, the target `lightning__AppPage`). The other components, `customerCard`, `customerGreeting` and `customerName`, are as video 11 left them. Ignore the `__tests__` folders until video 82.

A long tag can run over several lines. The box's tag is six lines, one part a line, so it fits beside the Explorer.

## The idea in plain words

**A box always hands you text, even a number box.** Quotes mean text, so what you get from `event.target.value` is `'3'`, not `3`.

`Number()` turns text into a number: `Number('3')` is 3, `Number('0')` is 0, and `Number('')` is 0 too. An empty box counts as zero orders.

**Why it matters: three showed "Regular" by luck, zero did not.** Without `Number()`:

- `'0' === 0` is **false**: triple equals is strict, text against a number never matches. So zero fell through `isNew` and showed "Regular" instead of "New customer". An emptied box (`''`) did the same.
- `'0' < 10` is **true**: less than is not strict, it turns text into a number by itself. So three looked right (`'3' < 10`), and zero still got "Regular".
- Twelve showed "Top customer" either way (`'12' < 10` is false).

**Where `Number()` goes: around what comes in, on the right of the equals sign.** An assignment is one equals sign: it puts a value somewhere. The left-hand side is the place that keeps it, `this.orderCount`; the right is what you put there.

```js
this.orderCount = Number(event.target.value);
```

**Why the comparison lives in a getter, not in the HTML.** `lwc:elseif={orderCount < 10}` written in the HTML is invalid HTML (LWC1058, see [TROUBLESHOOTING.md](TROUBLESHOOTING.md)). The HTML just names a getter (`isRegular`); the getter compares.

## Emma's mistake

Emma first wraps the wrong side:

```js
        Number(this.orderCount) = event.target.value;
```

VS Code marks it red as soon as you type it, before any save or deploy. Read it in three parts, as in video 6:

1. **The code:** `LWC1007`.
2. **The words:** "Invalid left-hand side in assignment expression".
3. **Where:** line 12, column 9 (`[Ln 12, Col 9]`).

The left of the equals sign is where the value is kept, and `Number(...)` is not a place to keep anything. Put `Number` around `event.target.value` on the right. If you deploy it anyway, the deploy fails with "LWC1503: Parsing error: Invalid left-hand side in assignment expression. (12:8)". More in [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

1. Save both files, then open one in `customerStatus` and **click inside the code**. The deploy command only shows when your cursor is in your code.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**.
4. Wait for the box at the bottom right: **SFDX: Deploy This Source to Org succeeded.** It can take a few seconds, sometimes ten.

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## What you should see

On the **Customer Desk** tab, after a hard refresh (**Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac): the bold label **Orders**, a box showing **12**, then **Top customer** right under it.

Click the box and type:

- **3**: "Regular", at once, with no click away.
- **0**: "New customer".
- **Empty the box** (Backspace): "New customer". If you empty it from another number, the box shows a **0** again. That's right: `Number('')` is 0, and `value={orderCount}` puts the field's 0 back in the box. Only a box that already held 0 stays empty.
- **12**: "Top customer".

A refresh brings back 12: the field starts at 12 each time, and the box doesn't save what you type.

Right after a deploy the open tab can still show the old page. Save, deploy, then a hard refresh.

## Step by step: typing it yourself

Your VS Code may add `""` after `=`, `)` after `(`, `}` after `{`, and a second `}` if you type one after Enter. Delete the extras so your files match the ones above. Backspace right after an `=` removes both added quote marks.

**The HTML**, in `customerStatus.html`:

1. Click at the end of line 1 (`<template>`) and press Enter.
2. Type `<lightning-input`, then Enter, and one part a line: `type="number"`, Enter, `label="Orders"`, Enter, `value={orderCount}`, Enter, `onchange={handleOrderChange}>`. VS Code adds a pair of quote marks after `type=` and `label=`: type just `number` and `Orders` inside them (typing the quote marks too gives `type=""number"`). After `value=` and `onchange=`, press Backspace once, right after the `=`, and both quote marks go. A typed `{` gets a `}` added: typing the `}` yourself steps over it.
3. Press Enter and type `</`. VS Code writes the whole closing tag, `</lightning-input>`, as soon as you type `</`: stop there, or you end with `</lightning-input>lightning-input>`.
4. VS Code marks the tag red until it is closed. That is normal.

**The JavaScript**, in `customerStatus.js`:

1. Click at the end of line 10 (`}` of `isRegular`) and press Enter.
2. Type `handleOrderChange(event) {`. VS Code adds the closing `}`. Press Enter.
3. Type this line without spaces in front (VS Code indents it for you):

   ```js
   this.orderCount = Number(event.target.value);
   ```

4. Save both, deploy, hard refresh.

## The small task: try it first

Under the message, show the number of the next order.

1. In `customerStatus.js`, after line 13 (the handler's `}`): a getter `nextOrder`, returning `this.orderCount + 1`.
2. In `customerStatus.html`, after line 16 (the else part's `</template>`): `<p>Next order: {nextOrder}</p>`.
3. Save both, deploy, hard refresh: **Next order: 13**. Type 3: what does it show? And without `Number`, what would 3 show, and why?
4. Then put both files back, deploy and hard refresh.

Hint: video 10's plus joins text. `'5' + 1` is `'51'`.

### The answers

Only look after you've tried it.

In `customerStatus.js`, after line 13:

```js
    get nextOrder() {
        return this.orderCount + 1;
    }
```

In `customerStatus.html`, after line 16:

```html
    <p>Next order: {nextOrder}</p>
```

After a hard refresh, "Next order: 13" shows under "Top customer".

1. **With `Number`, typing 3 shows "Regular" and "Next order: 4".** `Number('3')` is 3, and 3 + 1 is 4.
2. **Without `Number`, typing 3 shows "Next order: 31".** The box's text, `'3'`, is joined to 1: `'3' + 1` is `'31'`, as in video 10, where plus joins text. (Typing 0 without `Number` shows "Next order: 01".) "Regular" still shows for 3, by luck.

Then put both files back: delete the getter and the `<p>` line, so the files match this folder, deploy and hard refresh.

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)
