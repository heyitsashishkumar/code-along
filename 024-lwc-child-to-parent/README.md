# 024 · Child to parent: a tile speaks up

The code at the end of **video 24** of *LWC & Apex from Zero: Code Along*, "#24 · LWC: Child to Parent: a Tile Speaks Up (CustomEvent)". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#24 · LWC: Child to Parent: a Tile Speaks Up (CustomEvent)](https://youtu.be/XcQv7KJ_jaE)

This folder is the whole project at the end of video 24: video 23's project, with four changed files, two in `contactTile` and two in `contactList`. No new component and no meta file changed. The desk and every other component are as video 23 left them.

## What you built

A tile that tells the list when its name is clicked, and a list that hears it.

- `contactTile` builds one event named `select` when its name is clicked, with its customer's `Id` in the event's `detail`, and sends it.
- `contactList` listens on each tile's tag with `onselect={handleSelect}`, and `handleSelect` writes the `Id` to the browser console.
- **The list keeps nothing and the page shows nothing new.** The result shows in the browser console, never on the page (video 25's job).
- On the Customer Desk page, after a hard refresh, you see the same six tiles as in video 23. A click on Ryan's tile prints one line in the console, `1`. A click on the third tile prints `3`.

**`contactTile.html`** (three lines; line 2 gains ` onclick={handleClick}`):

```html
<template>
    <p onclick={handleClick}>{contact.Name}</p>
</template>
```

**`contactTile.js`** (ten lines; lines 5 to 9 are the ones you add after line 4):

```js
import { LightningElement, api } from 'lwc';

export default class ContactTile extends LightningElement {
    @api contact;

    handleClick() {
        const event = new CustomEvent('select', { detail: this.contact.Id });
        this.dispatchEvent(event);
    }
}
```

**`contactList.html`** (six lines; the tile's tag is split over lines 3 and 4, and line 4 is the new one):

```html
<template>
    <template for:each={contacts} for:item="contact">
        <c-contact-tile key={contact.Id} contact={contact}
            onselect={handleSelect}></c-contact-tile>
    </template>
</template>
```

**`contactList.js`** (sixteen lines; lines 12 to 15 are the new ones, after line 11's `];`):

```js
import { LightningElement } from 'lwc';

export default class ContactList extends LightningElement {
    contacts = [
        { Id: '1', Name: 'Ryan Walker' },
        { Id: '2', Name: 'Grace Walker' },
        { Id: '3', Name: 'Paul Green' },
        { Id: '4', Name: 'Nina Green' },
        { Id: '5', Name: 'Laura Hayes' },
        { Id: '6', Name: 'Zack King' }
    ];

    handleSelect(event) {
        console.log(event.detail);
    }
}
```

The files have no newline at the end, as VS Code saved them in the video.

`customerDesk` and every other component are as video 23 left them. **No expose step:** the desk is unchanged, and only the tile and the list change inside it.

A note on the tests: the `__tests__` folders wait until video 82. If you run `npm test` anyway, 7 of the 8 test files pass, including `contactList`'s. The one the create made for `contactTile` fails: it makes a tile with no `contact` handed to it, and the tile reads `contact.Name`, so it throws "Cannot read properties of undefined (reading 'Name')". We left it as the create wrote it. The new click handler has no test.

## Why it works

- The tile builds **one event** from the browser's `CustomEvent` blueprint with `new` (video 8's blueprint: the browser already has this one). It names the event `select` and puts the customer's `Id` in its `detail`: `{ detail: this.contact.Id }`.
- `this.dispatchEvent(event)` **sends** it from the tile. `this` is the copy the method runs for (video 9), so each tile sends its own customer's `Id`.
- **The list hears it because it listens on the tile's own tag.** Salesforce's Configure Event Propagation page: "The only way to listen to this event is to add an event listener directly on the component that dispatches the event."
- The list's tag listens with `on` plus the event's name: `onselect`. The event is named `select`, with no `on`, and the setting adds one.
- The handler gets the event, the browser's note about what happened (video 9), and reads `event.detail`, the `Id`.
- `console.log` writes it in the browser console, never on the page.
- **Send the Id, not the whole customer.** Salesforce's Events Best Practices page: "Don’t include the non-primitive from `@api` or `@wire` in `detail`." `this.contact` is the tile's `@api` field, so the tile sends `this.contact.Id`.
- **A bridge from plain JavaScript:** in plain JavaScript you may have used `addEventListener` for this same job. MDN: "The `addEventListener()` method of the `EventTarget` interface sets up a function that will be called whenever the specified event is delivered to the target." The list's `onselect={handleSelect}` does that job in the HTML.
- **Salesforce's own lwc-recipes example sends the same thing:** `new CustomEvent("selected", { detail: this.contact.Id })`, heard by the parent with `onselected={contactSelected}`. (Both pieces are on Create and Dispatch Events, "Pass Data in an Event". Their event is `selected`, ours `select`.)

## The problem first (watch only in the video)

The list owns all six customers, as video 23 showed, and a tile has no way to tell the list anything. Data goes down, from the list to each tile (video 22). A tile needs a way to send a message up, to the list, when its name is clicked.

## Emma's slip (watch only in the video)

Emma thinks of the browser's events as "on click" and "on change", so she takes the list's setting to be `on` plus "on select" and types `ononselect={handleSelect}` on the tile's tag: `on`, twice. The tile sends `select`, and the list listens for an event named `onselect`, which nobody sends.

**There is no line and no error.** VS Code marks nothing on the finished slip ("ⓧ 0 ⚠ 0"), the deploy succeeds (1 of 1, `contactList`, no warning), the page is unchanged (six tiles), and a click prints no line of ours in the console. Salesforce's Create and Dispatch Events page warns of this very shape: "If your event is called `onmessage`, the markup would be `<c-my-component ononmessage={handleMessage}>`. Notice the doubled word `onon`, which is confusing."

The fix: delete one `on`, so the line says `onselect={handleSelect}`. Save, deploy the list, hard refresh.

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

**Deploy the tile and the list, each from its own file.** "SFDX: Deploy This Source to Org" sends the component of the file that is open, so a deploy from a `contactTile` file leaves the org's list as it was. The click prints once both are in; the order doesn't matter (TROUBLESHOOTING 7).

1. Open a file of the component (for example `contactTile.js`) and click inside the code. The deploy command only shows when your cursor is in your code.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**. Wait for **SFDX: Deploy This Source to Org succeeded.**
4. Do the same from a `contactList` file.

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## What you should see

On the **Customer Desk** tab, after a hard refresh (**Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac): the page looks exactly as in video 23, six tiles in the array's order, **Ryan Walker, Grace Walker, Paul Green, Nina Green, Laura Hayes, Zack King**. Nothing new shows on the page. Then open the browser console (below) and click a tile's name: the console prints one line, the tile's `Id`. A click on Ryan's tile prints `1`, plain, with no quote marks, and a click on the third tile prints `3`. The link at the line's right says `aura_prod.js`: that is Salesforce's file, not yours (TROUBLESHOOTING 23).

The console also holds other lines from the platform when the page loads (seven on our Mac, three marked as warnings). Your console may show others, even yellow or red ones. They come from Salesforce's page and the browser, not from your code: yours is the new line at the bottom, after your click.

## How to open the browser console

In Chrome or Edge: **Ctrl+Shift+J on Windows; Cmd+Option+J on a Mac.** F12 works too, and on some laptops it needs Fn (Chrome's "Open Chrome DevTools" page lists "Fn + F12" for a Mac).

**Click on the page first, then press the keys.** Both browsers' pages say "while your cursor is focused on the browser viewport". On our Mac, Cmd+Option+J did nothing visible while the address bar was selected.

Ctrl+Shift+J and Cmd+Option+J open the Console itself. F12 opens "whatever panel you used last" (Chrome) or "The previously used tool, or the Welcome tool." (Edge).

**The first time, the browser may ask a question or show a welcome page.** In Edge on our Mac, F12 asked "Open Microsoft Edge Developer Tools?" every time until "Remember my decision" was ticked. **Choose "Open DevTools", not "No thanks".** "Open DevTools" showed its Welcome tab, and F12 may open another panel: either way, click the Console tab. Chrome's first open was not tried.

**Closing it:** on our Mac, in Edge, Cmd+Option+J pressed again closed it, and F12 opened and closed it with no question once "Remember my decision" was ticked (Windows not tried). If F12 does something else on your laptop, use Ctrl+Shift+J.

**Safari and Firefox are not covered:** we did not read their makers' pages, so none is quoted here.

## Step by step: typing it yourself

These steps are for the default VS Code you have installed. In the video's recording VS Code, the editor adds no closing brackets or quote marks and nothing indents for you; in yours it does, so a few steps differ.

1. **The tile's HTML.** Open `contactTile.html`. Click right after `<p`, before its `>` (the status bar reads "Ln 2, Col 7"). Type a space and `onclick=`: VS Code adds two quote marks, and **one Backspace (delete on a Mac) removes both**. Type `{handleClick`: VS Code adds the `}`, and a typed `}` steps over it. Save.
2. **The tile's JavaScript.** Open `contactTile.js`. Click right of line 4's end ("Ln 4, Col 18"), then press Enter twice: the cursor is on line 6, indented four spaces. Type `handleClick() {` (VS Code adds `)` and `}`), then press Enter: the `}` moves down to line 8, so **don't type it**. **Type each line with no spaces in front**: VS Code indents. At `new Cust`, VS Code's suggestions open with `CustomElementRegistry` first: **press Escape** and keep typing. `(` adds `)` and `'` adds `'`, and a typed closer steps over. At `this.` the suggestions open with `contact` first: press Escape again. **Press Enter after the const line only.** Save.
3. **Deploy the tile**, from a `contactTile` file: command palette, "SFDX: Deploy This Source to Org". Wait for "succeeded". The deploy sends the tile's component only.
4. **The list's HTML.** Open `contactList.html`. Click right after `contact={contact}` on line 3, before its `>` ("Ln 3, Col 59"). Press Enter: `></c-contact-tile>` moves to line 4, indented **eight** spaces (the video's line has twelve: your file differs from the block above only in that indent). Type `onselect=`, with one `on`: VS Code adds two quote marks, so Backspace once to remove both. Type `{handleSelect}`. Save.
5. **The list's JavaScript.** Open `contactList.js`. Click right of line 11's end, after `];` ("Ln 11, Col 7"). Press Enter twice. Type `handleSelect(event) {`, then press Enter (VS Code adds the `}`). Type `console.log(event.detail);`. At `console.` the suggestions open with `assert` first: press Escape. Save.
6. **Deploy the list**, from a `contactList` file.
7. **Hard refresh** the Customer Desk page, open the browser console (above) and click a tile.

Quote marks, the setting typed after the `>`, and suggestions that take the wrong row are in TROUBLESHOOTING 14 to 16.

## The small task: try it first

On paper. A made-up child, `colorBox`, should send `pick`. This is its `colorBox.js`, with its click handler:

```js
import { LightningElement, api } from 'lwc';

export default class ColorBox extends LightningElement {
    @api color;

    handleClick() {
        const event = new CustomEvent('pick', { detail: this.color });
    }
}
```

First, what is its click handler missing? Second, what should its tag say, in the parent's HTML? The parent's tag so far: `<c-color-box pick={handlePick}></c-color-box>`.

### The answers

Only look after you've tried it.

1. **It never sends the event.** It needs `this.dispatchEvent(event);` after the event line.
2. **`onpick={handlePick}`**, since listening needs the word `on`, plus the event's name.

The corrected tag: `<c-color-box onpick={handlePick}></c-color-box>`.

## Salesforce's, Chrome's, Edge's and MDN's words

Word for word, as we read them. Salesforce's pages use a typographic apostrophe (’); a straight one is used in the others.

- **"Communicate with Events"** (<https://developer.salesforce.com/docs/platform/lwc/guide/events.html>): "Use events to communicate up the component containment hierarchy." and "To create events, we strongly recommend using the `CustomEvent` interface."
- **"Create and Dispatch Events"** (<https://developer.salesforce.com/docs/platform/lwc/guide/events-create-dispatch.html>): "To create an event, use the `CustomEvent()` constructor. To dispatch an event, call the `EventTarget.dispatchEvent()` method." Also: "Don’t prefix your event name with the string `on`, because inline event handler names must start with the string `on`. If your event is called `onmessage`, the markup would be `<c-my-component ononmessage={handleMessage}>`. Notice the doubled word `onon`, which is confusing." Also: "To listen for events, use an HTML attribute with the syntax `oneventtype`." At `#pass-data-in-an-event`: "To pass data up to a receiving component, set a `detail` property in the `CustomEvent` constructor. Receiving components access the data in the `detail` property in the event listener’s handler function."
- **"Handle Events"** (<https://developer.salesforce.com/docs/platform/lwc/guide/events-handling.html#attach-an-event-listener-declaratively>): "Declare the listener in markup in the template of the owner component, in this example, `c-parent`."
- **"Configure Event Propagation"** (<https://developer.salesforce.com/docs/platform/lwc/guide/events-propagation.html#bubbles-false-and-composed-false>): "The only way to listen to this event is to add an event listener directly on the component that dispatches the event."
- **"Events Best Practices"** (<https://developer.salesforce.com/docs/platform/lwc/guide/events-best-practices.html>): "Don’t include the non-primitive from `@api` or `@wire` in `detail`."
- **Chrome, "Keyboard shortcuts"** (<https://developer.chrome.com/docs/devtools/shortcuts#open>): the rows "Open whatever panel you used last" (F12 or Control+Shift+I; Command+Option+I on a Mac) and "Open the Console panel" (Control+Shift+J; Command+Option+J on a Mac).
- **Chrome, "Open Chrome DevTools"** (<https://developer.chrome.com/docs/devtools/open#shortcuts>). Its `#reload-options`: "Hard Reload. Bypasses cache but doesn't empty it." "Shortcut: `Cmd`+`Shift`+`R` (macOS) or `Ctrl`+`Shift`+`R` (Windows/Linux)."
- **Edge, "Keyboard shortcuts"** (<https://learn.microsoft.com/en-us/microsoft-edge/devtools/shortcuts/#keyboard-shortcuts-for-opening-devtools>): the same rows ("Open the Console tool": Ctrl+Shift+J; Command+Option+J on macOS).
- **Edge, "Overview of DevTools"** (<https://learn.microsoft.com/en-us/microsoft-edge/devtools/overview#open-devtools>): "Press F12." opens "The previously used tool, or the Welcome tool."
- **MDN, "EventTarget: addEventListener() method"** (<https://developer.mozilla.org/en-US/docs/Web/API/EventTarget/addEventListener>), for the bridge line only: "The `addEventListener()` method of the `EventTarget` interface sets up a function that will be called whenever the specified event is delivered to the target."

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)

Before this: video 23. After this: video 25.
