# 019 · A cream card

The code at the end of **video 19** of *LWC & Apex from Zero: Code Along*, "A Cream Card (Scoped CSS and Styling Hooks)". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#19 · LWC: A Cream Card (Scoped CSS and Styling Hooks)](https://youtu.be/sQZ0TK1FSx4)

## What you built

Ryan's card, cream instead of white, header and body.

- A component's CSS styles **only its own HTML**. `customerCard.css` reaches the tags you typed in `customerCard.html`. It can't reach the tags inside `lightning-card`, Salesforce's ready-made part. That's why a rule for `.slds-card` changes nothing: `slds-card` is a class on a tag *inside* Salesforce's card.
- Salesforce gives the card its own way in: a **styling hook**, a setting the card reads. Its name is `--slds-c-card-color-background`: two dashes (a hook), `slds` (Salesforce's), `c` (component), `card`, `color`, `background`.
- You set it on **`:host`**, which means "this component's own outer box".

**`customerCard.css`** (eight lines, lines 5 to 8 are new):

```css
.details {
    padding-left: 12px;
    padding-right: 12px;
}

:host {
    --slds-c-card-color-background: #FFF8E1;
}
```

`customerCard.html`, `customerCard.js` and `customerCard.js-meta.xml` are unchanged from video 18 (the class names and sizes you added there). The other components, `customerGreeting`, `customerName`, `customerStatus` and `productList`, are as you left them. Ignore the `__tests__` folders until video 82.

The card's own hook is the way in, in plain words: a rule from our CSS can't recolour the card's inside, but the card reads this one setting, so we hand it our colour.

## Reading a hex colour

`#FFF8E1` is a **hex colour**: a hash, then three pairs of characters.

Think of three lamps, red, green and blue, shining on one wall.

- Each pair is one lamp's knob. `00` is off. `FF` is full.
- Each character counts `0 1 2 3 4 5 6 7 8 9`, then `A B C D E F`. F is the top.
- `#FFFFFF` is all three knobs full: **white**, the card's own white today.
- `#FFF8E1` is red `FF` (full), green `F8` (a touch down), blue `E1` (a little more down): a warm **cream**.

So the rule: a hex colour is `#`, then two characters each for red, green and blue. `00` is off, `FF` is full.

## Where the card's hooks are listed

- SLDS 1's card page: <https://v1.lightningdesignsystem.com/components/cards/>. Its Styling Hooks list names `--slds-c-card-color-background`.
- The `lightning-card` reference page: <https://developer.salesforce.com/docs/platform/lightning-component-reference/guide/lightning-card.html>. It says: "Component styling hooks are supported for SLDS 1 only."

### Salesforce's newer look (SLDS 2)

Our playground uses Salesforce's newer look, **Salesforce Cosmos (SLDS 2)**. You can see it in Setup, under Themes and Branding: "Salesforce Cosmos" has an "SLDS 2" tag and the only Active tick. The card's hook works there (we checked on 2026-12-18). But Salesforce's pages say these hooks are officially supported only on the older look, for now:

- The LWC guide's styling hooks page (<https://developer.salesforce.com/docs/platform/lwc/guide/create-components-css-custom-properties.html>): "Currently, SLDS 2 doesn't support component-level styling hooks, which have the prefix --slds-c." and "We're working on component-level styling hook support for SLDS 2."
- SLDS 2's own page (<https://www.lightningdesignsystem.com/2e1ef8501/p/0213f9-component-level-styling-hooks>) calls them "available as a developer preview".

If your card stays white with every word right, Setup's own banner (Themes and Branding) says: "If you encounter issues, try an SLDS 1 theme."

## The yellow warning on `.slds-card`

If you write a rule for `.slds-card`, VS Code's SLDS Validator draws a yellow wavy line under `.slds-card`. In the Problems list (Ctrl+Shift+M on Windows, Shift+Cmd+M on a Mac) it reads:

> Instead of overriding styles of the SLDS class ".slds-card". replace "slds-card" with a custom class and update your markup. `SLDS(OVERRIDE)` [Ln 6, Col 1]

In plain words: don't restyle Salesforce's own class; use your own. Here there's nothing to replace: the class sits on a tag inside Salesforce's card, and our HTML has no such tag. So the hook is the way in. The deploy still says "SFDX: Deploy This Source to Org succeeded.", and the card stays white.

Salesforce says the same in the LWC guide's styling hooks page: "CSS overrides are not supported because SLDS classes and base component internals can change in future releases."

## Two sentences from the LWC guide

From the guide's CSS page (<https://developer.salesforce.com/docs/platform/lwc/guide/create-components-css.html>):

- "styles defined in a component's stylesheet are scoped to the component. This rule allows you to reuse a component in different contexts without losing its style. It also prevents a component's styles from overriding styles in other parts of a page."
- "To target all elements in a component with your custom styles, use the :host selector." (from the styling hooks page above)

## VS Code's three blue hints

Blue wavy lines are hints from the SLDS Validator, not errors. The status bar keeps "0" errors, and the deploy works. Open them all with Ctrl+Shift+M (Windows) or Shift+Cmd+M (Mac).

1. `customerCard.css`, line 2, `12px`: `Consider replacing "12px" with an updated design token` `SLDS(DESIGN_TOKEN)`. It lists names such as `"spacingSmall": Constant spacing token for size Small`, Salesforce's own name for a size.
2. `customerCard.css`, line 3, `12px`: the same words and the same names.
3. `customerCard.html`, line 4, `slds-p-horizontal_small`: `Consider replacing "slds-p-horizontal_small" with an updated utility class` `SLDS(DENSITY)`, suggesting `"slds-var-p-horizontal_small"`. The `slds-var-` class gives less room when a user picks the compact view; the plain one keeps the same room always.

They are only suggestions. **We keep our values:** our `12px` and our class give the same room for everyone, which is what we wanted in video 18. Nothing here stops your deploy.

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

On the **Customer Desk** tab, after a hard refresh (**Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac): **the whole of Ryan's card is cream**, header and body. The title and Ryan's lines keep their colours and their 12 pixels of room. Nothing else on the page changes. (A plain reload showed the change within a couple of seconds for us; if you still see the old page, wait a few seconds and refresh again.)

## Step by step: typing it yourself

1. Open `customerCard.css`. It has video 18's four lines. Click after line 4's `}` and press Enter twice, so you are on line 6, with line 5 empty.
2. Type `:host {`. VS Code adds the closing `}` for you, so don't type it. Press Enter: the cursor lands on line 7, indented.
3. Copy this line exactly (four spaces, two dashes, **color** with no `u`, and the `#`):

   ```css
       --slds-c-card-color-background: #FFF8E1;
   ```

4. Save, deploy, hard refresh.

Your VS Code may help as you type. A list of colour names opens after the colon; a list of one row ("Emmet Abbreviation", `#fff8e1`) can open after the hex; a one-row list with the hook's own name can open after its colon. Press Escape, or just keep typing. See [TROUBLESHOOTING.md](TROUBLESHOOTING.md). A small colour square before the hex is normal.

## The small task: try it first

1. In `customerCard.css`, line 7, swap the red and blue pairs: `#FFF8E1` becomes `#E1F8FF`. Before you deploy, what colour will the card be, and why? Then save, deploy and hard refresh.
2. Then try `#FFFFFF`, deploy as before. What does the card look like, and why?
3. Then put `#FFF8E1` back, deploy and hard refresh. You should end with line 7's `#FFF8E1`, deployed: Ryan's card cream.

Hint: read each pair as a lamp's knob, as we read cream. `00` is off, `FF` is full.

### The answers

Only look after you've tried it.

1. **Light blue**, `#E1F8FF`. Blue's pair is now full, `FF`, and red's is a little less (`E1`), with green still `F8`. The card turns light blue.
2. **White**, `#FFFFFF`. All three pairs full make white, the card's own white. So the card looks the way it did before you started.
3. Put the cream back: line 7 is `    --slds-c-card-color-background: #FFF8E1;`. Deploy and hard refresh: Ryan's card is cream.

If line 7 ends up reading `#FFE1F8FF`, see [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)
