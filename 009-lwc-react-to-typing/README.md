# 009 · React to typing

The code at the end of **video 9** of *LWC & Apex from Zero: Code Along*, "React to Typing (Events, Handlers and this)". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#9 · LWC: React to Typing (Events, Handlers and this)](https://youtu.be/1xo-PIDs2sw)

## What you built

A box under the greeting. When someone types in it, the greeting follows every key.

- A **method** is a job inside the class. `handleNameChange` is one.
- A **handler** is a method the browser calls for you. You name it in the HTML: `onchange={handleNameChange}`. Curly braces, and no round brackets: just the method's name.
- The **event** is what the browser hands your handler at each key. `event.target.value` is the box's text.
- **`this`** is this copy of the component. Inside a method, a field is `this.name`. Without `this.`, the field never changes.

**`customerGreeting.html`**:

```html
<template>
    <p>Hello, {name}!</p>
    <lightning-input label="Customer name" onchange={handleNameChange}>
    </lightning-input>
</template>
```

**`customerGreeting.js`**:

```js
import { LightningElement } from 'lwc';

export default class CustomerGreeting extends LightningElement {
    name = 'Ryan';

    handleNameChange(event) {
        this.name = event.target.value;
    }
}
```

`customerGreeting.js-meta.xml` is unchanged from [008](../008-lwc-show-data/) (`isExposed` true, the target `lightning__AppPage`). `customerCard` is unchanged from [007](../007-lwc-on-a-real-page/) (ignore the `__tests__` folders until video 82).

No `this.` inside the HTML's curly braces: it's `{name}`, not `{this.name}`. Only the JavaScript needs `this`.

The page is already placed from video 8, so there is no App Builder step today.

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

1. Save both files, then open one in `customerGreeting` and **click inside the code**. The deploy command only shows when your cursor is in your code.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**.
4. Wait for the box at the bottom right: **SFDX: Deploy This Source to Org succeeded.**

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## What you should see

On the **Customer Desk** tab, under Ryan's card: **Hello, Ryan!** and, under it, a box labelled **Customer name**. Click the box and type: the greeting follows each key (`Hello, R!`, `Hello, Ry!`, `Hello, Rya!`, `Hello, Ryan!`). Empty the box and it says `Hello, !`. That's right: the field holds the box's text, and the box is empty.

No box, or the old greeting? Do a hard refresh: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac. After a hard refresh the box is empty and the greeting is `Hello, Ryan!` again.

Your VS Code may add quotes after an equals sign, or a second `}` when you type one. Delete the extras so your files match the ones above.

## The small task: try it first

Copy the same pattern for `city`: a field, a method, a box.

1. In `customerGreeting.js`: a field `city = 'Austin';`, and a method `handleCityChange(event)` that puts the box's text in the city field.
2. In `customerGreeting.html`: `<p>Hello, {name} from {city}!</p>`, and a second box, `<lightning-input label="City" onchange={____}>`, with its closing tag.
3. Save both, deploy, hard refresh. The page says **Hello, Ryan from Austin!** Type Boston in the City box: **Hello, Ryan from Boston!**
4. Then put both files back as in this folder, deploy and hard refresh: **Hello, Ryan!** and one box.

### The answer

Only look after you've tried it.

`customerGreeting.js`:

```js
import { LightningElement } from 'lwc';

export default class CustomerGreeting extends LightningElement {
    name = 'Ryan';
    city = 'Austin';

    handleNameChange(event) {
        this.name = event.target.value;
    }

    handleCityChange(event) {
        this.city = event.target.value;
    }
}
```

`customerGreeting.html`:

```html
<template>
    <p>Hello, {name} from {city}!</p>
    <lightning-input label="Customer name" onchange={handleNameChange}>
    </lightning-input>
    <lightning-input label="City" onchange={handleCityChange}>
    </lightning-input>
</template>
```

The two boxes sit one under the other, the Customer name box first. Forgot `this.` before `city`? See "Forgot `this.` before `city`" in [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)
