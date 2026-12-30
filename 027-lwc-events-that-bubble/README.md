# 027 · Events that bubble, and the wall they stop at

The code at the end of **video 27** of *LWC & Apex from Zero: Code Along*, "#27 · LWC: Events That Bubble, and the Wall They Stop At". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#27 · LWC: Events That Bubble, and the Wall They Stop At](https://youtu.be/GxPv0yyfITA)

This folder is the whole project at the end of video 27: video 26's project, with two changed files, `contactList.html` and `contactTile.js`. No new component and no meta file changed. There is **no expose step**: the desk already holds the list, so the desk is unchanged, and only the list and the tile change inside it.

## What you built

The list listens once, on a `div` around all its tiles, and the tile's event bubbles up to it.

**`contactList.html`** (nine lines). Line 2 `<div onselect={handleSelect}>` and line 7 `</div>` are new, and wrap the `for:each` template. The tile's tag has lost its own `onselect={handleSelect}`, and now splits after `key={contact.Id}`. The four lines inside the `div` moved four spaces right. The "Selected" line stays outside the `div`.

```html
<template>
    <div onselect={handleSelect}>
        <template for:each={contacts} for:item="contact">
            <c-contact-tile key={contact.Id}
                contact={contact}></c-contact-tile>
        </template>
    </div>
    <p lwc:if={selectedContact}>Selected: {selectedContact.Name}</p>
</template>
```

**`contactTile.js`** (twenty-three lines). In `handleClick`, the event's line gains a comma after `this.contact.Id`, and `bubbles: true });` sits on its own line.

```js
import { LightningElement, api } from 'lwc';

export default class ContactTile extends LightningElement {
    _contact;
    initials;

    @api
    get contact() {
        return this._contact;
    }
    set contact(value) {
        this._contact = value;
        this.initials = value
            ? value.Name.split(' ').map((word) => word.charAt(0)).join('')
            : '';
    }

    handleClick() {
        const event = new CustomEvent('select', { detail: this.contact.Id,
            bubbles: true });
        this.dispatchEvent(event);
    }
}
```

`contactList.js` (`handleSelect` still reads `event.detail`), `contactTile.html`, the desk and the meta files are not changed. The project never uses `composed`. The `__tests__` folders wait until video 82.

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

Each deploy sends only its own component, so there are two: the list from a `contactList` file, and the tile from a `contactTile` file. Do a **hard refresh** on the Customer Desk tab after each: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac.

To deploy: click inside the code, open the command palette (**Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac), type `deploy this`, choose **SFDX: Deploy This Source to Org** and wait for **SFDX: Deploy This Source to Org succeeded.**

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## What you should see

On the **Customer Desk** tab, after a hard refresh: six tiles, `RW Ryan Walker` to `ZK Zack King`, with no line under them until you click. A click on Paul's tile shows "Selected: Paul Green", Ryan's "Selected: Ryan Walker", Zack's "Selected: Zack King". The page looks as it did at the end of video 26: the list just listens in one place.

After the list's deploy alone, a click shows **no** line yet. That is expected: the tile's event doesn't bubble yet (TROUBLESHOOTING 1).

## Step by step: typing it yourself

Your VS Code may add things or suggest words: the notes say what to press. Compare with the files above at the end.

1. **The `div`.** In `contactList.html`, click right of the end of line 1, `<template>`, and press Enter. Your VS Code puts four spaces in front by itself, so type the line with no spaces of your own: `<div onselect={handleSelect}>`. `=` adds two quote marks, which one Backspace removes. `{` adds `}`, and the `}` you type steps over it. `>` adds nothing, but a list opens offering `</div>`: **press Escape** to close it. (Enter there would add `</div>` beside the cursor. If it did, delete that `</div>`: TROUBLESHOOTING 4.)
2. **The tile's tag.** Highlight `onselect={handleSelect}` on the tag's second line and type `contact={contact}` over it. (A list opens while you type `{contact`: keep typing, and don't press Enter.) Then remove the old ` contact={contact}` from the line above, so the tag splits after `key={contact.Id}`.
3. **Close the `div`.** On a new line after the `for:each` template's `</template>`, type `</div>`. In your VS Code `</` adds `div>`.
4. **Indent.** Highlight the four lines inside the `div` and press Tab, so the file shows what the `div` holds. The spaces change nothing on the page. Save.
5. **Deploy the list**, from a `contactList` file, then a hard refresh.
6. **The event.** In `contactTile.js`, click right after `this.contact.Id`, type a comma, press Enter and type `bubbles: true`. In your VS Code, Enter makes two lines: `bubbles: true` goes on the first, and `});` sits on the second, so your file has twenty-four lines where ours has twenty-three. The spaces and the line break don't change what it does. A list may stay open after `true`: press Escape, never Enter. Save.
7. **Deploy the tile**, from a `contactTile` file, then a hard refresh.

## Why it works

- `this.dispatchEvent(event)` sends the event from the tile's own tag, which sits in the list's HTML.
- With `bubbles: true` it rises from that tag through the tags around it, the `div` among them, so the `div`'s `onselect={handleSelect}` hears every tile's `select`. A seventh customer's too (we tried one as a throwaway check).
- Without `bubbles` (the default, `false`) only a listener on the tile's own tag hears it. A throwaway line in `handleSelect` showed that the list's handler then never runs.
- The tile's tag loses its own `onselect=`, or the handler runs twice for one click.
- The event stops at the list's wall, so a listener on `<c-contact-list>` in the desk's HTML hears nothing.
- `handleSelect` still reads `event.detail`, the clicked customer's Id, as text.

### The two options' four combinations

As our checks read them, on a click on Paul's tile, with throwaway listeners that are not in this code:

| Options | Who heard it | "Selected" line |
|---|---|---|
| neither | only the tile's own tag | no |
| `bubbles: true` alone (ours) | the tile's tag, then the `div` | yes |
| `bubbles: true` and `composed: true` | the tile's tag, the `div`, the desk's listener on `<c-contact-list onselect>`, the list's own element, then the page (`document`) and the window, each once | yes |
| `composed: true` alone | only the tile's own tag | no |

We claim nothing more about `composed`.

**Why not `composed`?** The project never uses it. Salesforce's guide warns about it together with `bubbles`: see its **Important** callout below.

## The small task: try it first

On paper. A made-up task tile sends an event named `done`:

`taskTile.js` (made up):

```js
        const event = new CustomEvent('done', { detail: this.task.Id,
            bubble: true });
```

`taskList.html` (made up):

```html
    <div ondone={handleDone}>
        <template for:each={tasks} for:item="task">
```

`planner.html` (made up):

```html
    <c-task-list ondone={handleDone}></c-task-list>
```

First, does the `div` around the tiles hear it? Second, if the event reaches the `div`, does the planner, the list's parent, hear it?

Hint: read each option's name, letter by letter, and find the wall.

### The answers

Only look after you've tried it.

1. **No.** `bubble` has no s, so the event never rises.
2. **No**, even with the s (`bubbles: true });`): without `composed`, it stops at the list's wall.

## The tests

The `__tests__` folders are the ones the create made, and they wait until video 82. If you run `npm test` anyway (inside this folder, after `npm install --ignore-scripts`), all 8 test files pass, 8 of 8 tests. We left every test as the create wrote it.

## Salesforce's and MDN's words

Word for word, as we read them on 2026-12-24 (Salesforce's pages use the typographic apostrophe, MDN's the straight one). These are their words, not ours. The "component's wall" is our own picture of Salesforce's "shadow boundary"; no Salesforce page says "wall".

### Salesforce, "Configure Event Propagation"

<https://developer.salesforce.com/docs/platform/lwc/guide/events-propagation.html> (*Lightning Web Components Developer Guide*)

- The opening: "Events bubble up through the DOM; that’s how children and parents communicate—props down, events up. When an event bubbles, it becomes part of your component’s API and every consumer along the event’s path must understand the event. It’s important to understand how bubbling works so you can choose the most restrictive bubbling configuration that works for your component." (Our own advice for the last sentence: give an event only the options its listener needs.)
- "Simply think of the event’s path as starting with your component and then moving to its parent, and then grandparent, and so on."
- "`Event.bubbles` A Boolean value indicating whether the event bubbles up through the DOM or not. Defaults to `false`."
- "`Event.composed` A Boolean value indicating whether the event can pass through the shadow boundary. Defaults to `false`."
- "The shadow boundary is the line between the regular DOM (also called the light DOM) and the shadow DOM."

**bubbles: false and composed: false**

- "The default configuration. The event doesn’t bubble up through the DOM and doesn’t cross the shadow boundary. The only way to listen to this event is to add an event listener directly on the component that dispatches the event."
- "This configuration is recommended because it’s the least disruptive and provides the best encapsulation for your component."

**bubbles: true and composed: false**

- "The event bubbles up through the DOM, but doesn’t cross the shadow boundary. As a result, both `c-child` and `div.wrapper` can react to the event."

The guide's example here listens on both the wrapper and the child's own tag (`<div class="wrapper" onbuttonclick={handleButtonClick}>` round `<c-child onbuttonclick={handleButtonClick}>`, the shape in TROUBLESHOOTING 2). Ours keeps only the `div`'s. Its flattened tree, which marks "Event bubbles up here" at `div.wrapper` and `c-child` only, is the closest to our build.

That section's use case "Create an internal event" is **another use case**: a component sends the event from an element in its own template. It maps onto ours if the list is the guide's `myComponent` and the tile's tag is the element in its template:

- "When the event reaches the shadow boundary, it stops."
- "Handlers in the containing component don’t execute because the event doesn’t cross the shadow boundary."

**bubbles: true and composed: true**

- "The event bubbles up through the DOM, crosses the shadow boundary, and continues bubbling up through the DOM to the document root."
- **Important:** "If an event uses this configuration, the event type becomes part of the component’s public API. It also forces the consuming component and all of its ancestors to include the event as part of their APIs."
- "Because this configuration bubbles your event all the way to the document root, it can cause name collisions. Name collisions can cause the wrong event listeners to fire."

**bubbles: false and composed: true**

- "Lightning web components don’t use this configuration."

### Salesforce, "Events Best Practices"

<https://developer.salesforce.com/docs/platform/lwc/guide/events-best-practices.html>, its "Event Propagation" entry, whole:

> "Use events configured with `bubbles: false` and `composed: false` because they're the least disruptive. These events don’t bubble up through the DOM and don’t cross the shadow boundary. Bubbling and composed events are not recommended because they bubble up the entire DOM tree, across shadow boundaries, and through parent components (unless stopped). If you configure an event with `bubbles: true` and `composed: true`, the event type becomes part of the component’s public API. It also forces the consuming component and all of its ancestors to include the event as part of their APIs. It's a big API contract to sign up for. If you do use this configuration, the event type should be globally unique."

### Salesforce, "Shadow DOM"

<https://developer.salesforce.com/docs/platform/lwc/guide/create-dom.html>: "CSS styles defined in a parent component don’t leak into a child." (The wall video 19 drew for CSS.)

### MDN

- "Event: bubbles property" (<https://developer.mozilla.org/en-US/docs/Web/API/Event/bubbles>): "The `bubbles` read-only property of the `Event` interface indicates whether the event bubbles up through the DOM tree or not."
- "Event: composed property" (<https://developer.mozilla.org/en-US/docs/Web/API/Event/composed>): "All UA-dispatched UI events are composed (click/touch/mouseover/copy/paste, etc.)."
- "Event: Event() constructor" (<https://developer.mozilla.org/en-US/docs/Web/API/Event/Event>): "An event created in this way is called a synthetic event, as opposed to an event fired by the browser, and can be dispatched by a script." For `bubbles`: "A boolean value indicating whether the event bubbles. The default is `false`."
- "CustomEvent: CustomEvent() constructor" (<https://developer.mozilla.org/en-US/docs/Web/API/CustomEvent/CustomEvent>): its `options` is "An object that, in addition of the properties defined in `Event()`, can have the following properties:", and it lists only `detail`.
- "Event bubbling", in Learn web development (<https://developer.mozilla.org/en-US/docs/Learn_web_development/Core/Scripting/Event_bubbling>): "You'll see that the parent fires a click event when the user clicks the button:" and "We describe this by saying that the event **bubbles up** from the innermost element that was clicked." From its "Event delegation" paragraph: "…we set the event listener on their parent and have events that happen on them bubble up to their parent rather than having to set the event listener on every child individually."

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)

Before this: video 26. After this: video 28.
