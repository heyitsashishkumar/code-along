# 010 · Getters

The code at the end of **video 10** of *LWC & Apex from Zero: Code Along*, "Getters, a Value Worked Out Every Time". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#10 · LWC: Getters, a Value Worked Out Every Time](https://youtu.be/gsZ1jBzS3oY)

## What you built

A new component, `customerName`, that shows a full name made from two fields, and a box that changes the first name. You build it twice, so you see why a getter exists.

- **First, a stored field.** `fullName = this.firstName + ' ' + this.lastName;` is worked out **once**, when the copy of the component is made. `+` joins text, and `this` is this copy, as in video 9. Type Grace in the box and the page still says **Full name: Ryan Walker**. The field went stale: it was worked out once, and nobody worked it out again.
- **Then, a getter.** Line 6 becomes `get fullName() { return this.firstName + ' ' + this.lastName; }`. The HTML doesn't change at all: it still reads `{fullName}`, like a field. But now the page asks, and the getter works the value out **each time it's asked**. Type Grace and the page follows, letter by letter, to **Full name: Grace Walker**.

Two new words:

- A **getter** is a method the page reads like a field, worked out each time it asks.
- **`get`**, written in front of a method's name, makes a getter: `get fullName()`.

`return` gives the value back, here to the page that asked.

**`customerName.html`**:

```html
<template>
    <p>Full name: {fullName}</p>
    <lightning-input label="First name" onchange={handleFirstNameChange}>
    </lightning-input>
</template>
```

**`customerName.js`**:

```js
import { LightningElement } from 'lwc';

export default class CustomerName extends LightningElement {
    firstName = 'Ryan';
    lastName = 'Walker';
    get fullName() {
        return this.firstName + ' ' + this.lastName;
    }

    handleFirstNameChange(event) {
        this.firstName = event.target.value;
    }
}
```

**`customerName.js-meta.xml`**:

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

`customerGreeting` is unchanged from [009](../009-lwc-react-to-typing/), and `customerCard` from [007](../007-lwc-on-a-real-page/) (ignore the `__tests__` folders until video 82).

No round brackets in the HTML: it's `{fullName}`, not `{fullName()}`. The round brackets belong to the getter's line in the JavaScript only.

## Step by step

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

### 1. Create the component

1. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
2. Type `create lightning` and choose **SFDX: Create Lightning Web Component**.
3. For the template, choose `default`.
4. Name it `customerName`.
5. For the output directory, choose `force-app/main/default/lwc`.

`customerName` appears under the other two components, with `customerName.html`, `customerName.js`, `customerName.js-meta.xml` and a `__tests__` folder.

### 2. The HTML

Open `customerName.html`. Line 2 is empty. Click on it and type:

```html
    <p>Full name: {fullName}</p>
    <lightning-input label="First name" onchange={handleFirstNameChange}>
    </lightning-input>
```

### 3. The JavaScript, with a stored field first

Open `customerName.js`. VS Code wrote lines 1 to 3. Between the class's braces, type:

```js
    firstName = 'Ryan';
    lastName = 'Walker';
    fullName = this.firstName + ' ' + this.lastName;

    handleFirstNameChange(event) {
        this.firstName = event.target.value;
    }
```

### 4. Expose it

Open `customerName.js-meta.xml`. Change `<isExposed>false</isExposed>` to `true`, then add, under it, the three lines:

```xml
    <targets>
        <target>lightning__AppPage</target>
    </targets>
```

### 5. Deploy

1. Save the three files, then click inside the code.
2. Open the command palette, type `deploy this` and choose **SFDX: Deploy This Source to Org**.
3. Wait for **SFDX: Deploy This Source to Org succeeded.**

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

### 6. Put it on the page

1. In the org, open the **Customer Desk** tab. Click the gear at the top right, then **Edit Page**.
2. Search `customer` in the components list. Under **Custom** you should see `customerCard`, `customerGreeting` and `customerName`.
3. Drag `customerName` onto the greeting's **Customer name** box. A green line shows under the box where it will land. Drop it there.
4. **Save**, then use the back arrow at the top left to return to the tab.
5. Do a hard refresh: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac.

You should see Ryan's card, **Hello, Ryan!** with its box, then **Full name: Ryan Walker** and a box labelled **First name**.

### 7. See the field go stale

Click the First name box and type Grace. The page stays **Full name: Ryan Walker** at every key. No error, no message. That's the stored field: worked out once.

### 8. Make it a getter

In `customerName.js`, click line 6, press **Home**, then **Shift+End** to select the line without its four spaces. Type the getter in its place:

```js
    get fullName() {
        return this.firstName + ' ' + this.lastName;
    }
```

While the getter is half typed, VS Code draws red under the class's `}` and a line through `event`. They go when you type the getter's `}`. The HTML doesn't change. Save, deploy, then do a hard refresh. Type Grace in the First name box: **G Walker**, **Gr Walker**, **Gra Walker**, **Grac Walker**, **Grace Walker**. After a hard refresh it's **Full name: Ryan Walker** again.

### What your VS Code adds by itself

Your VS Code may add things as you type. Delete them so your files match the ones above.

- Typing `<p>` adds `</p>`. If you then type `</p>` yourself, you get a stray `p></p>`. Don't type it.
- Typing `label=` or `onchange=` adds quotes. Delete the extras, so it reads `label="First name"` and `onchange={handleFirstNameChange}`.
- It doesn't add `</lightning-input>`. Type it on line 4.
- Typing `(` adds `)` and `{` adds `}`. When you type the getter's last `}` or the handler's, you may get a second one. Delete the extra.

## The small task: try it first

Add a second getter, `initials`: the first letter of the first name and the first letter of the last name, joined.

`charAt(0)` gives a text's first letter: `'Ryan'.charAt(0)` is `'R'`. JavaScript counts letters from zero, so place 0 is the first letter.

1. In `customerName.js`, under the getter: `get initials()`, returning the first letters of `firstName` and `lastName`, joined with `+`. A hint: `return this.firstName.charAt(0) + ____;`
2. In `customerName.html`, under line 2: `<p>Initials: {initials}</p>`
3. Save both, deploy, hard refresh. The page says **Initials: RW**. Type Grace in the First name box: **Initials: GW**.
4. Then put both files back as they are in this folder, deploy and hard refresh.

### The answer

Only look after you've tried it.

`customerName.js`:

```js
import { LightningElement } from 'lwc';

export default class CustomerName extends LightningElement {
    firstName = 'Ryan';
    lastName = 'Walker';
    get fullName() {
        return this.firstName + ' ' + this.lastName;
    }

    get initials() {
        return this.firstName.charAt(0) + this.lastName.charAt(0);
    }

    handleFirstNameChange(event) {
        this.firstName = event.target.value;
    }
}
```

`customerName.html`:

```html
<template>
    <p>Full name: {fullName}</p>
    <p>Initials: {initials}</p>
    <lightning-input label="First name" onchange={handleFirstNameChange}>
    </lightning-input>
</template>
```

**Initials: RW** at first. The first key you type already changes the first letter, so after typing G it's **GW**, and it stays **GW** through Grace. If you empty the box, the first name is empty, so it says **Initials: W**: that's right. No round brackets after `initials` in the HTML. See "Initials wrong?" in [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Then put both files back as in the code blocks near the top, so the folder ends as video 11 begins.

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)
