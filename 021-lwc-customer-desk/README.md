# 021 · The customer desk

The code at the end of **video 21** of *LWC & Apex from Zero: Code Along*, "#21 · LWC: Parent and Children: the Customer Desk Box". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#21 · LWC: Parent and Children: the Customer Desk Box](https://youtu.be/H614GXk_hCI)

This folder is the whole project at the end of video 21: video 20's project (`020-lwc-component-tag`), plus one new component, `customerDesk`. Every other component is as video 20 left it.

## What you built

A **parent component**: `customerDesk`, whose HTML holds the tags of two **child components**, the cream card and the greeting. Because the desk holds them, one drag in App Builder puts the whole pair on the page.

- A **parent component** is a component whose HTML holds other components' tags: `customerDesk`.
- A **child component** is a component whose tag sits inside another's HTML: the card and the greeting.
- You exposed the desk (`isExposed` true and the `lightning__AppPage` target), dragged it onto the Customer Desk page and removed the loose card and the loose greeting. The page shows the desk (Ryan's cream card, then "Hello, Ryan!" and its Customer name input), then customerName, customerStatus and productList, loose as before.

The desk's three files as the video leaves them.

**`customerDesk.html`** (four lines, no newline at the end; lines 2 and 3 are the ones you type):

```html
<template>
    <c-customer-card></c-customer-card>
    <c-customer-greeting></c-customer-greeting>
</template>
```

**`customerDesk.js`**, as VS Code writes it when you create the component, unchanged (three lines, no newline at the end):

```js
import { LightningElement } from 'lwc';

export default class CustomerDesk extends LightningElement {}
```

**`customerDesk.js-meta.xml`** (eight lines, no newline at the end; line 4 is changed and lines 5 to 7 are typed):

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

This is the same file as `customerCard.js-meta.xml`.

The `__tests__` folder holds the test the create made; it waits until video 82. `customerCard`, `customerGreeting`, `customerName`, `customerStatus` and `productList` are unchanged. The desk holds exactly one card and one greeting.

A note on the tests: the `__tests__` folders wait until video 82. If you run `npm test` anyway, all 6 test files pass, including the `customerDesk` one the create made. We left them as the create wrote them.

## Why one drag places the pair

A parent component holds its children. The desk's HTML holds `<c-customer-card></c-customer-card>` and `<c-customer-greeting></c-customer-greeting>`, so when the desk is on a page, both are on it, in that order, with nothing between them. One drag puts the whole group on a page.

Salesforce's words are below. The desk holds no `lightning-card` or other tag of its own: each piece brings its own look. (The card holds a `lightning-card`, so it is both a parent and a child.)

## The self-closing tag error (the video's own name)

**"Self-closing tag error" is this video's own name for the mistake, not Salesforce's and not the HTML standard's.** It is the mistake of closing our component's tag with a slash: `<c-customer-card/>`. Our tag needs its own closing tag, `<c-customer-card></c-customer-card>`. (Plain HTML's `br` tag has no closing tag and may end in a slash. A component's tag is not like that.)

**Emma's slip:** she types `<c-customer-card/>` on line 2 and `<c-customer-greeting/>` on line 3.

- **VS Code**, as you type: red wavy lines under both tags and under `</template>`. The Problems list has three rows: `LWC1058: Invalid HTML syntax: non-void-html-element-start-tag-with-trailing-solidus. …` at `[Ln 2, Col 5]` and at `[Ln 3, Col 5]`, and `LWC1058: Invalid HTML syntax: closing-of-element-with-open-child-elements. …` at `[Ln 4, Col 1]`.
- **The deploy** fails with one error only, file `lwc/customerDesk/customerDesk.html`, line 2 column 5: `LWC1058: Invalid HTML syntax: non-void-html-element-start-tag-with-trailing-solidus. For more information, please visit https://html.spec.whatwg.org/multipage/parsing.html#parse-error-non-void-html-element-start-tag-with-trailing-solidus (2:5)`. Line 3 gets no error of its own there, because the first one stops it.

**The fix:** each closing tag in full, `<c-customer-card></c-customer-card>` and `<c-customer-greeting></c-customer-greeting>`. In your own VS Code: with the cursor after `/>`, press Backspace twice, then type `>` again, and VS Code adds the closing tag itself. More in TROUBLESHOOTING 2.

## The example (watch only in the video: try it and put it back)

Nothing here is kept. Add a second greeting to the desk, see what the page does, and delete it.

1. In `customerDesk.html`, add a second `<c-customer-greeting></c-customer-greeting>` as line 4, under the first. The file is five lines.
2. Save and deploy.
3. Hard refresh the Customer Desk tab. (A plain reload 20 seconds after the deploy still showed one greeting.)
4. **Two greetings**, both saying "Hello, Ryan!", 2 px apart.
5. Type Grace in the lower Customer name input: the lower greeting follows, "Hello, Grace!", and **the top one keeps Ryan**. Each tag in the desk makes its own copy, with its own name. This is video 8's rule: each spot gets its own copy, from its own blueprint.
6. Hard refresh: **both greetings are back to Ryan**. Each copy starts as Ryan again, and nothing is stored.
7. Put it back: delete line 4 (click at the start of line 4, press Shift+Down arrow, then Backspace, on a Mac **delete**), save, deploy and hard refresh. One greeting again, and the file is the four lines above.

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

1. Save the file, then **click inside the code**. The deploy command only shows when your cursor is in your code.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**.
4. Wait for the box at the bottom right: **SFDX: Deploy This Source to Org succeeded.**

Deploy from a `customerDesk` file (for example the meta file's editor). Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## What you should see

On the **Customer Desk** tab, after a hard refresh (**Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac): the desk first (Ryan's cream card, then "Hello, Ryan!" and its Customer name input, 0 px between them), then customerName, customerStatus and productList, loose as before. No loose card and no loose greeting.

**Until the hard refresh, the tab still shows the old page**, and that holds after App Builder's Save and the back arrow too. See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

## Step by step: typing it yourself

**1. Create the desk.** Open the command palette and type `create lightning`. Choose **SFDX: Create Lightning Web Component**. At "Select template type" choose `default`. At the name prompt type `customerDesk`. At "Select output directory" choose `force-app/main/default/lwc`.

**2. The desk's HTML.** In `customerDesk.html`, line 2 already holds four spaces ("Ln 2, Col 5").

- Type `<c-customer-card>`. When you type `>`, VS Code adds `</c-customer-card>`. (If yours doesn't, type it yourself.)
- Press **Escape**: it closes the small one-row list that shows `</c-customer-card>`. (Enter would only close the list and add no line.)
- Press **End**: the cursor moves from between the card's two tags, "Ln 2, Col 22", to the end of the line, past the closing tag, "Ln 2, Col 40". Then press **Enter**: line 3 starts at "Ln 3, Col 5", indented four spaces.
- Type `<c-customer-greeting>` the same way. Type this in the HTML file only.
- **The End key.** Microsoft's keyboard shortcut sheets for Windows and for macOS list, under "Basic editing", "Home / End Go to beginning/end of line": <https://code.visualstudio.com/shortcuts/keyboard-shortcuts-windows.pdf> and <https://code.visualstudio.com/shortcuts/keyboard-shortcuts-macos.pdf>. On a Mac laptop, ⌘→ does the same (we tested it in VS Code).
- **Enter without End** puts the greeting inside the card, and nothing warns you: see TROUBLESHOOTING 13.

**3. Expose the desk.** Open `customerDesk.js-meta.xml`.

- On line 4, change `false` to `true`.
- Press End (⌘→ on a Mac), then Enter: a new line at "Ln 5, Col 5". (Enter right after `true` would split line 4: "Ln 4, Col 20".)
- Type `<targets>`, then Enter. VS Code indents only four spaces ("Ln 6, Col 5").
- Press **Tab**: it indents the line inside targets ("Ln 6, Col 9"). Type `<target>lightning__AppPage</target>`, then Enter (it keeps the eight spaces, "Ln 7, Col 9").
- Press **Shift+Tab**: it moves the line back out ("Ln 7, Col 5"). Type `</targets>`.
- **Type every closing tag**: the XML file adds none.
- Typed in this order, the saved file equals the block above. Without Shift+Tab, `</targets>` sits four spaces deeper.

**4. Save both files, then deploy** from the meta file's editor: **SFDX: Deploy This Source to Org succeeded.**

**5. Put the desk on the page** (App Builder's steps are text only, as in video 7).

1. Open the Customer Desk page and click the gear (⚙, top right), then **Edit Page**.
2. In the left panel, find `customerDesk` under **Custom (6)**, second in the list. (With Standard (101) open, scroll the left panel down to Custom.) If it isn't there, see TROUBLESHOOTING 1.
3. Drag it onto the loose greeting's Customer name input. A green line shows under it.
4. Click the loose card (the top one), then its trash icon.
5. Click the loose greeting (now at the top) and remove it the same way, by its own trash icon.
6. Click **Save** ("Changes saved."; no Activation prompt came up for us), then the back arrow (←, top left).
7. **Hard refresh** (Ctrl+Shift+R, Cmd+Shift+R on a Mac). Until you do, the tab still shows the old page.

If something goes wrong, see [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

## The small task: try it first

On paper, with a made-up file, `orderDesk.html` (it is not part of our project):

```html
<template>
    <c-customer-name></c-customer-name>
    <c-customer-status/>
</template>
```

First, which is the parent, and which are its children? Second, which line has a self-closing tag error?

Hint: chapter 2's box, and Emma's slash.

### The answers

Only look after you've tried it.

1. `orderDesk` is the parent; `customerName` and `customerStatus` are its children.
2. Line 3, the line with customer status: `<c-customer-status/>` ends in a slash. It needs its closing tag: `<c-customer-status></c-customer-status>`.

## VS Code's key sheets

Microsoft's keyboard shortcut sheets, quoted:

- The Problems list: "Ctrl+Shift+M Show Problems panel" (Windows sheet, under "Navigation") and "⇧⌘M Show Problems panel" (macOS sheet, under "Navigation").
- The End key: "Home / End Go to beginning/end of line", under "Basic editing", as above.

## Salesforce's words

Word for word, as we read them (Salesforce's pages and the HTML standard, checked 2026-12-22):

- **Compose Components** (<https://developer.salesforce.com/docs/platform/lwc/guide/create-components-compose.html>), under "Parent and child": "In the documentation, we sometimes talk about parent and child components. A parent component contains a child component, like this:" and "The parent-child relationship is defined in parentComponent.html."
- **Component HTML File** (<https://developer.salesforce.com/docs/platform/lwc/guide/create-components-html-file.html>): "The HTML spec mandates that tags for custom elements (components) aren't self-closing. In other words, custom elements must include separate closing tags."
- **Create and Configure Lightning Record or Home Pages** (Salesforce Help), on moving a piece: "Reorder components by dragging them around the canvas."
- **The HTML standard**, its note under the parse error (<https://html.spec.whatwg.org/multipage/parsing.html#parse-error-non-void-html-element-start-tag-with-trailing-solidus>): "(Self-closing tags don't exist in HTML.)" Its list of void elements is at <https://html.spec.whatwg.org/multipage/syntax.html#void-elements>.

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)

Before this: video 20. After this: video 22.
