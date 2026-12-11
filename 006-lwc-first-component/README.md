# 006 · Your first component

The code at the end of **video 6** of *LWC & Apex from Zero: Code Along*, "Your First Component: Three Files and What Every Line Means". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#6 · LWC: Your First Component: Three Files and What Every Line Means](https://youtu.be/m0gM1ke_CKM)

## What you built

**`customerCard`**, the first piece of Miller Supply's Customer Desk. A component is a folder with three files (ignore the `__tests__` folder until video 82):

**`force-app/main/default/lwc/customerCard/customerCard.html`** is what it shows:

```html
<template>
    <h1>Ryan Walker</h1>
    <p>Walker Logistics, Austin</p>
</template>
```

**`customerCard.js`** is what it does. Nothing yet: VS Code wrote it for us.

```js
import { LightningElement } from 'lwc';

export default class CustomerCard extends LightningElement {}
```

**`customerCard.js-meta.xml`** says where it can go. Not on a page yet: video 7 changes `isExposed`.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<LightningComponentBundle xmlns="http://soap.sforce.com/2006/04/metadata">
    <apiVersion>68.0</apiVersion>
    <isExposed>false</isExposed>
</LightningComponentBundle>
```

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

1. Open `customerCard.html` and **click inside the code**. The deploy command only shows when your cursor is in your code.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**. Nothing in the list? Click in your code and try again.
4. Wait. It takes about 10 seconds.

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## What you should see

- A box at the bottom right: **SFDX: Deploy This Source to Org succeeded.** It hides by itself.
- A deploy doesn't open the Output panel. To read it, open the command palette, run `Output: Show Output Channels...` and choose **Salesforce Metadata**. It shows `=== Deployed Source (3) ===` and three lines starting with `Created LightningComponentBundle`, one per file. Your paths will look different. Deploy again and they say `Changed`.
- `customerCard` is now in your org. It is on no page yet.

## Red `lwc` and `force-app` folders?

Salesforce's add-ons write a helper file, `lwc/jsconfig.json`. It has one harmless problem. Nothing breaks and it is never deployed. See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

## The small task: try it first

1. In `customerCard.html`, change both `template` tags to `section`. Save and deploy.
2. It fails. Write down three things: the code, the words, and where.
3. Put `template` back and deploy again. It says succeeded.

### The answers

Only look after you've tried it.

- code = `LWC1079`
- words = `Expected root tag to be template, found section`
- where = `(1:1)`: line 1, character 1, where your `<section>` starts

The root tag, the one around everything, must be `template`. A `div` or `section` inside it is fine.
