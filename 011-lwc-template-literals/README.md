# 011 · Template literals

The code at the end of **video 11** of *LWC & Apex from Zero: Code Along*, "Template Literals, and Why the Maths Stays in a Getter". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#11 · LWC: Template Literals, and Why the Maths Stays in a Getter](https://youtu.be/FLZYu9wC3kc)

## What you built

A second line under "Full name", built with a **template literal**: `Hello, Ryan Walker!`. Type in the First name box and it follows every key, like the full name does.

- A **template literal** is text between **backticks**. Each `${ }` inside it puts a value in: a dollar sign, then curly braces.
- The backtick key is top left, under Esc. On some keyboards it sits beside the left Shift.
- The join stays in a **getter**, `greeting`. The HTML only names it: `{greeting}`.

**`customerName.html`** (line 3 is new):

```html
<template>
    <p>Full name: {fullName}</p>
    <p>{greeting}</p>
    <lightning-input label="First name" onchange={handleFirstNameChange}>
    </lightning-input>
</template>
```

**`customerName.js`** (lines 9 to 11 are new):

```js
import { LightningElement } from 'lwc';

export default class CustomerName extends LightningElement {
    firstName = 'Ryan';
    lastName = 'Walker';
    get fullName() {
        return this.firstName + ' ' + this.lastName;
    }
    get greeting() {
        return `Hello, ${this.firstName} ${this.lastName}!`;
    }

    handleFirstNameChange(event) {
        this.firstName = event.target.value;
    }
}
```

`customerName.js-meta.xml` is unchanged from video 10 (`apiVersion` 68.0, `isExposed` true, the target `lightning__AppPage`). `customerCard` and `customerGreeting` are unchanged. Ignore the `__tests__` folders until video 82.

Inside `${ }` you still need `this.`: `${this.firstName}`. Only the HTML's curly braces go without it.

The component is already on the page from video 8, so there is no App Builder step today.

## The corner: two ways to write the same line

Plain JavaScript, not run in the org. These two lines give the same text, `Hello, Ryan!`:

```js
'Hello, ' + this.firstName + '!'
`Hello, ${this.firstName}!`
```

- Say `${ }` as "dollar, curly braces".
- A `$` on its own is plain text. `` `$${this.price}` `` with a price of 150 gives `$150`: the first `$` is just a dollar sign, and `${this.price}` puts the 150 in.

## Why the join stays in a getter

Could the HTML do the join itself, like this?

```html
    <p>Hello, {firstName + ' ' + lastName}!</p>
```

What happened in our org (the meta file says API version 68):

- VS Code draws it red. Its words are "Invalid expression {firstName + ' ' + lastName} - LWC1060: Template expression doesn't allow BinaryExpression".
- The deploy succeeds, and after a hard refresh the page shows "Hello, Ryan Walker!".

Salesforce's own words: the LWC Developer Guide's page "Template Expressions" says "Beginning in Spring '26, a component that renders a user interface can use complex JavaScript expressions directly in its HTML template file", and "Set the apiVersion of your component to 66.0 or later to enable complex template expressions for that component." In a project below API version 66 the deploy fails. At API 65 the error ends: "The current component API version (65) is insufficient and must be increased to at least 66 for this type of expression."

VS Code's red on this line is out of date, but we don't keep the line. The guide's other page, "Bind Data in a Template", still says "Use Getters Instead of Expressions". A getter has no red and works in any project. The join stays in the JavaScript, and the HTML just names it.

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

1. Save both files, then open one in `customerName` and **click inside the code**. The deploy command only shows when your cursor is in your code. A deploy from the JavaScript tab takes the changed HTML too.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**.
4. Wait for the box at the bottom right: **SFDX: Deploy This Source to Org succeeded.**

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## What you should see

On the **Customer Desk** tab, after a hard refresh (**Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac), under Ryan's card and greeting: **Full name: Ryan Walker**, **Hello, Ryan Walker!** and an empty **First name** box.

Click the box and type Grace. Both lines follow each key: **Full name: G Walker** and **Hello, G Walker!**, then `Gr`, `Gra`, `Grac`, and at the end **Full name: Grace Walker** and **Hello, Grace Walker!**. The "Hello, Ryan!" above, from `customerGreeting`, stays as it is.

Empty the box and the second line says `Hello, Walker!`. That's right: the double space shows as one.

After a hard refresh both lines say Ryan again.

## Typing it step by step

Your VS Code may add closing marks as you type. Type over them, or delete the extras, so your files match the ones above.

1. In `customerName.html`, after line 2, type `<p>{greeting}</p>` on a new line (four spaces first). Typing `<p>` adds `</p>`, and typing `{` adds `}`. Typing the whole line leaves a stray `p></p>` at the end: delete it.
2. In `customerName.js`, put the cursor at the end of line 8 (`}`), press Enter and type `get greeting() {`, then Enter. The closing `}` moves down. Line 10 gets the indent.
3. On line 10, type `return `, then a backtick. VS Code adds a second backtick. Type `Hello, ${`: VS Code adds the `}`. Keep typing `this.firstName} ${this.lastName}!`;`. It steps over every mark VS Code added, so the line ends exactly `return `Hello, ${this.firstName} ${this.lastName}!`;` with no doubling.
4. Press Enter, and type nothing for the closing `}`: VS Code already put it there. If you type another one you get two `}`.
5. Save both files, deploy and hard refresh.

It's normal for VS Code to show red under the class's last `}` while the getter is half typed. It goes when line 11's `}` is there.

## The small task: try it first

Add a second getter and show it.

1. In `customerName.js`, under the `greeting` getter, add `get lastFirst()` that returns `` `${this.lastName}, ${this.firstName}` ``.
2. In `customerName.html`, under `<p>{greeting}</p>`, add `<p>{lastFirst}</p>`.
3. Save both, deploy, hard refresh. The page says **Walker, Ryan**. Type Grace: **Walker, G**, then **Walker, Gr**, and at the end **Walker, Grace**.
4. Empty the box: the new line says **Walker,** with a stray comma. That's right for now, and video 12 answers it with another message.
5. Then put both files back as in this folder, deploy and hard refresh.

### The answer

Only look after you've tried it.

In `customerName.js`, under the `greeting` getter:

```js
    get lastFirst() {
        return `${this.lastName}, ${this.firstName}`;
    }
```

In `customerName.html`, under line 3:

```html
    <p>{lastFirst}</p>
```

Then delete both again, so your files end as the code above.

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)
