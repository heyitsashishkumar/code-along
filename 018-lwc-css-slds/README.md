# 018 · Spacing and text with classes

The code at the end of **video 18** of *LWC & Apex from Zero: Code Along*, "Spacing and Text with Classes (CSS Basics and SLDS)". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#18 · LWC: Spacing and Text with Classes (CSS Basics and SLDS)](https://youtu.be/wgRvqF87VxM)

## What you built

Ryan's two lines moved in from the card's edge, and the product lines got dots.

- A **class** is a label on a tag: `class="details"`. Give two tags the same label and they share the same look. A space between two labels puts both on one tag. (This is HTML's class. It is not the JavaScript `class` from video 8: same word, two jobs.)
- A **CSS rule** says how every tag with a label looks. `.details { … }` reads: the dot means a class, `details` is the label's name, then curly braces, a property, a colon, a value and a semicolon.
- **`customerCard.css`** is a new file. It is named like the component and sits in the component's folder, so the component uses it by itself. Its `.details` rule gives line 3 12 pixels of room on the left and right.
- **Salesforce's own classes** (SLDS classes) come ready-made. `slds-p-horizontal_small` gives line 4 the same 12 pixels, left and right. `slds-list_dotted` gives the list its dots.

**`customerCard.html`** (lines 3 and 4 changed):

```html
<template>
    <lightning-card title="Customer" icon-name="standard:contact">
        <h1 class="details">Ryan Walker</h1>
        <p class="slds-p-horizontal_small">Walker Logistics, Austin</p>
    </lightning-card>
</template>
```

**`customerCard.css`** (new, four lines):

```css
.details {
    padding-left: 12px;
    padding-right: 12px;
}
```

**`productList.html`** (line 2 changed):

```html
<template>
    <ul class="slds-list_dotted">
        <template iterator:it={labels}>
            <li key={it.value.id}>
                <template lwc:if={it.first}>Best seller: </template>
                {it.value.text}
            </li>
        </template>
    </ul>
</template>
```

`customerCard.js`, `customerCard.js-meta.xml`, `productList.js` and its meta file are unchanged from video 17 and video 16. The other components, `customerStatus`, `customerGreeting` and `customerName`, are as you left them. Ignore the `__tests__` folders until video 82.

The four spaces before each line inside the rule are for reading only: the page is the same without them.

### Padding or margin: one question

Ask: does the text move inside the card, or does the whole card move?

- **Padding** is room inside a box's edge. It pushes the words in. Ryan's two lines use padding.
- **Margin** is room outside a box's edge. It pushes the whole box away. The dotted list's room is a margin.

## Where Salesforce's classes are listed

Salesforce's site lists these classes under "Utilities". VS Code's hints call each one a "utility class". Search for those words.

- SLDS 2's Padding page: <https://www.lightningdesignsystem.com/2e1ef8501/p/93a8e1-padding>. Its CSS Classes tab gives the pattern `.slds-p-` … `-horizontal_` … and the sizes, `small` among them.
- SLDS 1's Padding page, which names `slds-p-horizontal_small`: <https://v1.lightningdesignsystem.com/utilities/padding/>.
- SLDS 1's Vertical List page, for `slds-list_dotted`: <https://v1.lightningdesignsystem.com/utilities/vertical-list/>. It is an older Salesforce class that still works.

Read `slds-p-horizontal_small` in parts: **slds** (Salesforce's), **p** (padding), **horizontal** (left and right), **small** (the size). Hyphens go between the words, and an underscore goes before the size. `slds-list_dotted` reads the same way: Salesforce's list, the dotted kind.

**The blue hint:** VS Code may suggest `slds-var-p-horizontal_small`, a version whose size changes with Salesforce's compact setting (SLDS 2's Padding page: 0.75rem comfy, 0.5rem compact). Both work. This video keeps `slds-p-horizontal_small`, as Salesforce's own `lightning-card` example does. Video 19 explains the hints.

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

1. Save the files, then open one and **click inside the code**. The deploy command only shows when your cursor is in your code.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**.
4. Wait for the box at the bottom right: **SFDX: Deploy This Source to Org succeeded.**

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## What you should see

On the **Customer Desk** tab, after a hard refresh (**Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac):

- Ryan's two lines, "Ryan Walker" and "Walker Logistics, Austin", sit **12 pixels further in** from the card's left edge, lined up with each other. The card is the same height.
- The product lines have **a small round dot** before each, and the list sits 24 pixels further in from the left.
- Nothing else on the page moves.

If you still see the old page, wait a few seconds and refresh again.

## Step by step: typing it yourself

Your VS Code adds `""` after an equals sign, and a closing `}` after `{`. Don't type those. Each step below leaves a file that matches this folder.

1. **Labels on lines 3 and 4.** In `customerCard.html`, click right after `<h1` on line 3. Type a space, then `class=`: VS Code adds the two quote marks. Type `details"` (the closing quote steps over the one VS Code added). Do the same right after `<p` on line 4. Save.
2. **The new file.** In the Explorer, point at the `customerCard` folder and click the first small icon, New File. Name it `customerCard.css` and press Enter. The file opens in the `customerCard` folder.
3. **The rule.** Type `.details {` with its dot. VS Code adds the closing `}`, so don't type it. Press Enter: the cursor lands on line 2, indented. Type `padding-left: 12px;`, press Enter, then type `padding-right: 12px;`. Don't type the last `}`. Lists of CSS names open as you type: keep typing, they insert nothing. Save.
4. **Deploy and refresh.** Deploy, then hard refresh. Both lines are 12 pixels further in.
5. **Salesforce's class.** On line 4 of `customerCard.html`, double-click `details` and type `slds-p-horizontal_small`. Mind the underscore before `small`. Save, deploy, hard refresh: line 4 lines up with line 3.
6. **The list.** In `productList.html`, click right after `<ul` on line 2. Type a space, then `class=`, then `slds-list_dotted"`. Save, deploy, hard refresh: a dot before each product.

Your VS Code may show marks while you type: red and yellow while a rule is open, red on a half-typed `slds-` name, blue hints after. They go or are only hints. See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

## The small task: try it first

Make Ryan's name a heading with Salesforce's text class.

1. In `customerCard.html`, line 3: `class="details slds-text-heading_small"` (a space between the two labels).
2. Save, deploy, hard refresh. What changes? Does Ryan's name keep its room, and why?
3. Delete your words, then deploy and hard refresh again.
4. You should end with line 3 back to `class="details"`, deployed: both lines 12 pixels in, dots on the list.

Hint: read the new name in parts, as video 17 read icon names; count line 3's labels.

### The answers

Only look after you've tried it.

1. **A small heading is still bigger than plain text.** Ryan's name grows from 13 to 16 pixels. Its weight stays the same.
2. **Yes, it keeps its room** (still 12 pixels on the left). The space separates two labels, and the `h1` carries both: our rule gives the room, Salesforce's class gives the size.

Then put it back: line 3 is `        <h1 class="details">Ryan Walker</h1>`. Deploy and hard refresh.

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)
