# 020 · The component's tag

The code at the end of **video 20** of *LWC & Apex from Zero: Code Along*, "Your Component's Tag (c- and Kebab Case)". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#20 · LWC: Your Component's Tag (c- and Kebab Case)](https://youtu.be/BqpqKuTaVQo)

## What you built

Nothing new is kept. This folder holds the same project as the end of video 19 (`019-lwc-cream-card`): Ryan's cream card and every other component, exactly as you left them. Video 20 is about a **name**.

- A component is used inside another component as a **tag** named after its **folder**: `c-` in front, then the folder's name in kebab case.
- Kebab case means small letters, with a hyphen where each capital letter was. `customerCard` becomes `customer-card`, and the tag is `<c-customer-card>`.
- You tried one tag: `<c-customer-card>` inside `customerGreeting.html`. A second cream card showed under the Customer name box. Then you put the file back to its five lines, and one card showed again.

`customerGreeting.html` is back to its five lines (143 bytes, no newline at the end):

```html
<template>
    <p>Hello, {name}!</p>
    <lightning-input label="Customer name" onchange={handleNameChange}>
    </lightning-input>
</template>
```

The five components, `customerCard`, `customerGreeting`, `customerName`, `customerStatus` and `productList`, are as you left them in video 19. There is no `customerDesk` yet: video 21 makes it. Ignore the `__tests__` folders until video 82.

## From a folder name to a tag

The rule: put `c-` in front. Each capital letter becomes a hyphen and the same letter in small. Write the whole tag in small letters, as Salesforce's guide does.

- `c-` is the **namespace**, the family name every component of ours carries. A hyphen separates it from the component's name. That is the first hyphen.
- Each capital letter in the folder's name gives one more hyphen.

### The four conversions (the small task)

Try them on paper first. Nothing is typed or deployed.

1. `customerCard`
2. `helloWorld`
3. `customerDesk`
4. `contactTile`

### The answers

Only look after you've tried it.

1. `customerCard` becomes **`<c-customer-card>`**. This is Emma's fix.
2. `helloWorld` becomes **`<c-hello-world>`**.
3. `customerDesk` becomes **`<c-customer-desk>`**.
4. `contactTile` becomes **`<c-contact-tile>`**.

Two more, to check the rule:

- `customerGreeting` becomes `<c-customer-greeting>`. It is the tag video 21 will use.
- A name with two capitals, **not in our project**: `orderHistoryList` becomes `<c-order-history-list>`. Each capital gives its own hyphen. Salesforce's guide has the same rule for `myComponent`, which becomes `<c-my-component>`.

## The tag comes from the folder, not the class

The folder's name decides the tag. The name of the class inside the `.js` file does not. We checked: with the class in `customerCard.js` renamed from `CustomerCard` to `Card` and the folder left as `customerCard`, the tag `<c-customer-card>` still worked and the card still showed. So the folder, `customerCard`, is the name to turn into a tag.

A folder with no capital letter has no hyphen to add. Salesforce's guide has the example of a folder named `widget`, which gives `<c-widget>`. By the same rule, a folder named `customercard` would give `<c-customercard>`.

## The one tag we tried

The line to copy, as line 5 of `customerGreeting.html` (four spaces in front of it):

```html
    <c-customer-card></c-customer-card>
```

The file with it (six lines, no newline at the end):

```html
<template>
    <p>Hello, {name}!</p>
    <lightning-input label="Customer name" onchange={handleNameChange}>
    </lightning-input>
    <c-customer-card></c-customer-card>
</template>
```

You don't type the whole line. In your own VS Code, type only the opening tag, and VS Code adds the closing tag by itself (see Step by step below).

What you should see after the deploy and a hard refresh: **a second cream card** under the Customer name box, the same size and colour as the first. Everything below it moves down. (In our check the second card was 102 pixels high, the same as the first, and the page below it moved down by 104 pixels.)

### Put it back

You don't keep the tag. Video 21 builds a proper home for it.

1. Click at the very start of line 5, left of its four spaces.
2. Press **Shift+Down arrow**. The whole line is selected.
3. Press **Backspace** (on a Mac, the key is named **delete**).
4. The file is the five lines above again. Save, deploy, hard refresh: **one card**.

## Salesforce's words

From Component Namespaces (<https://developer.salesforce.com/docs/platform/lwc/guide/create-components-namespace.html>):

- "The default namespace is c."
- "To reference your own components, always code with the c namespace prefix."
- "Within an HTML template, to reference a component in the lightning namespace, use <lightning-component-name>. A hyphen character (-) separates the namespace from the component name."

From Component Folder (<https://developer.salesforce.com/docs/platform/lwc/guide/create-components-folder.html>):

- "The HTML standard requires that custom element names contain a hyphen."
- "Since all Lightning web components have a namespace that's separated from the folder name by a hyphen, component names meet the HTML standard." Its next sentence: "For example, the markup for the Lightning web component with the folder name widget in the default namespace c is <c-widget>."
- The folder's rules, from the same page, start with "Must begin with a lowercase letter" and end with "Can't contain a hyphen (dash)". Between them: "Must contain only alphanumeric or underscore characters", "Must be unique in the namespace", "Can't include whitespace", "Can't end with an underscore" and "Can't contain two consecutive underscores".
- "Camel case component folder names map to kebab-case in markup. In markup, to reference a component with the folder name myComponent, use <c-my-component>."
- "You can use underscores in component folder names, but they don't map to kebab case in markup."

## The HTML standard's words

From the HTML standard's rules for a valid custom element name (<https://html.spec.whatwg.org/multipage/custom-elements.html#valid-custom-element-name>), one rule says: "name contains a U+002D (-)". Its note says: "This is used for namespacing and to ensure forward compatibility (since no elements will be added to HTML, SVG, or MathML with hyphen-containing local names going forward)."

In plain words: every custom tag needs a hyphen, and HTML's own tags will never get one. So ours can't clash with them.

One more line, not in the video: the same list of rules also says a custom element's name has no capital letters: "name does not contain any ASCII upper alphas". See the same link.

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

## What you should see

On the **Customer Desk** tab, after a hard refresh (**Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac):

- with the tag added: **two cream cards**, the second under the Customer name box;
- with the tag put back: **one cream card**, as at the end of video 19.

If the page looks the same after a deploy, do the hard refresh. In our check, one hard refresh showed the second card within 15 seconds, while plain reloads kept the old page for minutes. See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

## Step by step: typing it yourself

1. Open `customerGreeting.html`. Click at the end of line 4 and press Enter. VS Code moves the new line in by four spaces for you.
2. Type `<c-customer-card>`. A list of our components opens when you type `<c-`. Keep typing: you don't need to pick from it. When you type `>`, **VS Code adds the closing tag itself**, `</c-customer-card>`. Never type the closing tag. Line 5 now reads `    <c-customer-card></c-customer-card>`.
3. Save: **Ctrl+S** on Windows, **Cmd+S** on a Mac.
4. Deploy from the command palette: `deploy this`, **SFDX: Deploy This Source to Org**.
5. Hard refresh the Customer Desk tab: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac. **Two cards.**
6. Delete line 5, as in "Put it back" above.
7. Save, deploy and hard refresh again.
8. **One card** again.

If something goes wrong, see [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)
