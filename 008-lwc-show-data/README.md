# 008 · Show data from JavaScript

The code at the end of **video 8** of *LWC & Apex from Zero: Code Along*, "Show Data from JavaScript (Classes, Objects, Fields, Curly Braces)". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#8 · LWC: Show Data from JavaScript (Classes, Objects, Fields, Curly Braces)](https://youtu.be/PIxszvp5R0M)

## What you built

A new component, **`customerGreeting`**, that shows a value from its JavaScript on the page.

- A **class** is a blueprint. `CustomerGreeting` is the blueprint in `customerGreeting.js`. The page uses one **object** made from it.
- A **field** is a name and a value inside the class's braces: `name = 'Ryan';`. No `let` or `const` before it.
- **Curly braces** in the HTML, `{name}`, show the field with exactly that name.

**`customerGreeting.html`**:

```html
<template>
    <p>Hello, {name}!</p>
</template>
```

**`customerGreeting.js`**:

```js
import { LightningElement } from 'lwc';

export default class CustomerGreeting extends LightningElement {
    name = 'Ryan';
}
```

**`customerGreeting.js-meta.xml`** (exposed, as in video 7):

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

Two underscores in `lightning__AppPage`. In the video the field says `name = 'friend';` first, then Emma changes it to `'Ryan'`. This folder holds the end: `'Ryan'`. `customerCard` is unchanged from [007](../007-lwc-on-a-real-page/) (ignore the `__tests__` folders until video 82).

**Putting the component on the page is not in this folder.** You do it by clicking in App Builder, so it lives in your org, not in the project. The steps are below.

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

1. Open a file in `customerGreeting` and **click inside the code**. The deploy command only shows when your cursor is in your code.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**.
4. Wait for the box at the bottom right: **SFDX: Deploy This Source to Org succeeded.**

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## Put it on the Customer Desk page

1. In your browser, open the **Customer Desk** tab in the Sales app.
2. Click the gear at the top right, then **Edit Page**. App Builder opens on the page you're on.
3. In the Components list on the left, open **Custom**. It lists `customerCard` and `customerGreeting`. Don't see `customerGreeting`? Read "customerGreeting is not in Custom" in [TROUBLESHOOTING.md](TROUBLESHOOTING.md).
4. Drag `customerGreeting` onto the **lower half of Ryan's card**, not below it. A green line shows under the card. Below the card, nothing drops.
5. Click **Save**. The page is already in Sales, so that's enough.
6. Click the back arrow at the top left. It takes you back to the tab.

A pop-up at the bottom right, "Stay ahead of incidents"? Click **Dismiss**, not Get Started.

## What you should see

Under Ryan's card on the Customer Desk tab: **Hello, Ryan!**

Your code changed but the tab shows the old text? Do a hard refresh: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac.

## The small task: try it first

1. In `customerGreeting.js`, under `name`, add a second field, `city`, with the value `'Austin'`.
2. In `customerGreeting.html`, use `{city}` too, so the page says **Hello, Ryan from Austin!**
3. Save both files, deploy, and hard refresh.
4. Then put both files back, deploy, and hard refresh: **Hello, Ryan!**

### The answer

Only look after you've tried it.

`customerGreeting.js`:

```js
import { LightningElement } from 'lwc';

export default class CustomerGreeting extends LightningElement {
    name = 'Ryan';
    city = 'Austin';
}
```

`customerGreeting.html`:

```html
<template>
    <p>Hello, {name} from {city}!</p>
</template>
```

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)
