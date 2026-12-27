# Troubleshooting · video 24

Find what you see below. Each entry says what you see, why, and what to do. Where it matters, it says which words come from **VS Code** (the editor's own marks and the Problems list), which come from **the deploy** (the box at the bottom right, and the Output), which come from **the page** (the Customer Desk tab) and which come from **the browser console**. Where an entry says "not read", we haven't recorded the words for it.

Three things hold for every entry. A refused deploy never changes the page: the org keeps the last good version. The browser console's platform lines (seven when the page loads) are the same in every case. And VS Code's Problems rows also show your file's full path, written here as `<the path to your project>`; the entries quote only the words after it. **"Script error."** (entries 8 to 11) is the console's message at the click: the browser masks the real error, so the line never names the cause or our code.

1. [No line and no error: `ononselect={handleSelect}`, on twice](#1-no-line-and-no-error-ononselecthandleselect-on-twice)
2. [No line and no error: the event named `'onselect'`](#2-no-line-and-no-error-the-event-named-onselect)
3. [No line and no error: the event built but never sent](#3-no-line-and-no-error-the-event-built-but-never-sent)
4. [No line and no error: `dispatchEvent(event)` without `this.`](#4-no-line-and-no-error-dispatcheventevent-without-this)
5. [No line and no error: the tile's `onclick` left out](#5-no-line-and-no-error-the-tiles-onclick-left-out)
6. [No line and no error: the event named `'Select'` or `'select-tile'`](#6-no-line-and-no-error-the-event-named-select-or-select-tile)
7. [No line yet: the list deployed before the tile](#7-no-line-yet-the-list-deployed-before-the-tile)
8. ["Script error.": the handler's name with a small s](#8-script-error-the-handlers-name-with-a-small-s)
9. ["Script error.": the detail outside the curly braces](#9-script-error-the-detail-outside-the-curly-braces)
10. ["Script error.": `new customEvent` or `this.dispatchevent`, in small letters](#10-script-error-new-customevent-or-thisdispatchevent-in-small-letters)
11. ["Script error.": `console.lg`](#11-script-error-consolelg)
12. [The deploy refuses: `onClick={handleClick}`](#12-the-deploy-refuses-onclickhandleclick)
13. [The deploy refuses: `handleClick(event)` with `const event` inside](#13-the-deploy-refuses-handleclickevent-with-const-event-inside)
14. [Quote marks left in: `onclick="{handleClick}"` or `onselect="{handleSelect}"`](#14-quote-marks-left-in-onclickhandleclick-or-onselecthandleselect)
15. [The setting typed after the `>`](#15-the-setting-typed-after-the-)
16. [Suggestions while you type](#16-suggestions-while-you-type)
17. [An extra `}` at the end of the file](#17-an-extra--at-the-end-of-the-file)
18. [Send the Id, not the whole customer](#18-send-the-id-not-the-whole-customer)
19. [A line that says `null`](#19-a-line-that-says-null)
20. ["I deployed but the page looks the same"](#20-i-deployed-but-the-page-looks-the-same)
21. [The console shows nothing, or something else](#21-the-console-shows-nothing-or-something-else)
22. [Lines you didn't expect](#22-lines-you-didnt-expect)
23. [The link at the right says `aura_prod.js`](#23-the-link-at-the-right-says-aura_prodjs)

## 1. No line and no error: `ononselect={handleSelect}`, on twice

**What you see:** line 4 of `contactList.html` says `ononselect={handleSelect}`: `on`, twice (Emma's slip in the video). You click a tile and nothing shows.

- **VS Code:** marks nothing on the finished line ("ⓧ 0 ⚠ 0" after the closing brace and after the save). While a `{` is still open, VS Code shows red, as for any open brace.
- **The deploy:** succeeds (1 of 1, `contactList`, no warning).
- **The page:** six tiles, unchanged.
- **The browser console:** a click on Ryan's tile, on the third tile, or a double click prints no line of ours and no error.

**Why:** the tile sends `select`. `ononselect` listens for an event named `onselect`, which nobody sends. Salesforce's page warns of this very shape: "If your event is called `onmessage`, the markup would be `<c-my-component ononmessage={handleMessage}>`. Notice the doubled word `onon`, which is confusing." (Create and Dispatch Events).

**Fix:** `onselect`, one `on`. Save, deploy the list, hard refresh.

## 2. No line and no error: the event named `'onselect'`

**What you see:** the tile says `new CustomEvent('onselect', …)`, and the list says `onselect={handleSelect}`.

- **VS Code:** marks nothing.
- **The deploy:** succeeds.
- **The page:** unchanged.
- **The browser console:** shows nothing at the click.

**Why:** the list's `onselect` listens for `select`, and this tile sends `onselect`.

**Fix:** the event's own name has no `on`: `'select'`. Salesforce: "Don’t prefix your event name with the string `on`" (Create and Dispatch Events). Deploy the tile.

## 3. No line and no error: the event built but never sent

**What you see:** the tile has no `this.dispatchEvent(event);` line.

- **VS Code:** marks nothing.
- **The deploy:** succeeds.
- **The page:** unchanged.
- **The browser console:** nothing.

**Fix:** add `this.dispatchEvent(event);` after the event line.

## 4. No line and no error: `dispatchEvent(event)` without `this.`

**What you see:** the tile's line says `dispatchEvent(event);` with no `this.` in front.

- **VS Code:** marks nothing.
- **The deploy:** succeeds.
- **The page:** unchanged.
- **The browser console:** nothing, and no error.

**Fix:** `this.dispatchEvent(event);`. `this` is the tile's copy (video 9), so the tile sends it.

## 5. No line and no error: the tile's `onclick` left out

**What you see:** line 2 of `contactTile.html` is `<p>{contact.Name}</p>`, with no `onclick`.

- **VS Code:** marks nothing.
- **The deploy:** succeeds.
- **The page:** unchanged.
- **The browser console:** nothing.

**Fix:** `<p onclick={handleClick}>{contact.Name}</p>`. Deploy the tile.

## 6. No line and no error: the event named `'Select'` or `'select-tile'`

**What you see:** the tile names its event `'Select'` or `'select-tile'`, and the list says `onselect={handleSelect}`.

- **VS Code:** marks nothing.
- **The deploy:** both deploy.
- **The page:** unchanged.
- **The browser console:** nothing. The list's `onselect` hears neither.

**Why:** Salesforce's Create and Dispatch Events: "You can use any string as your event type. However, we recommend that you conform with the DOM event standard." Its list: "No uppercase letters", "No spaces", "Use underscores to separate words". MDN: "Event names are case-sensitive." So Salesforce recommends small letters and an underscore between words; `'select-tile'` goes against that, and the name must match the list's `on` setting letter for letter.

**Fix:** `'select'`.

## 7. No line yet: the list deployed before the tile

**What you see:** you deployed the list first (1 of 1), hard refreshed and clicked: nothing. Then you deployed the tile (1 of 1), hard refreshed, and clicked: `1`. The same happens when the list is deployed with the tile's old version still in the org: nothing prints.

**Why:** the click prints once both are in, and the order doesn't matter.

**Fix:** deploy both, each from its own file; hard refresh.

## 8. "Script error.": the handler's name with a small s

**What you see:** the list's tag says `onselect={handleselect}` (small s) and the method is `handleSelect`.

- **VS Code:** marks nothing.
- **The deploy:** succeeds.
- **The page:** unchanged.
- **The browser console:** at the click, one error line, "Script error." The browser masks the real error, so the line never names the cause or our code.

**Fix:** the same name, letter for letter, on the tag and in the JavaScript: `handleSelect`, capital S.

## 9. "Script error.": the detail outside the curly braces

**What you see:** the tile says `new CustomEvent('select', this.contact.Id)`.

- **VS Code:** marks nothing.
- **The deploy:** succeeds.
- **The page:** unchanged.
- **The browser console:** "Script error." at the click (masked, as in entry 8).

**Fix:** `{ detail: this.contact.Id }`. Salesforce: "To pass data up to a receiving component, set a `detail` property in the `CustomEvent` constructor." (Create and Dispatch Events).

## 10. "Script error.": `new customEvent` or `this.dispatchevent`, in small letters

**What you see:** the tile says `new customEvent(…)` or `this.dispatchevent(event)`.

- **VS Code:** marks nothing (no hint on `new customEvent` either).
- **The deploy:** both deploy.
- **The page:** unchanged.
- **The browser console:** "Script error." at the click, each (masked, as in entry 8).

**Fix:** `CustomEvent`, capital C and capital E; `dispatchEvent`, capital E.

## 11. "Script error.": `console.lg`

**What you see:** the list's handler says `console.lg(event.detail);`.

- **VS Code:** marks nothing.
- **The deploy:** succeeds.
- **The page:** unchanged.
- **The browser console:** "Script error." at the click (masked, as in entry 8).

**Fix:** `console.log`.

## 12. The deploy refuses: `onClick={handleClick}`

**What you see:** line 2 of `contactTile.html` says `onClick={handleClick}`, with a capital C.

- **VS Code:** a red wavy line under `onClick={handleClick}` and "1" on the tab. Its hover: "LWC1055: onClick={handleClick} is not valid attribute for p. All attributes name should be all lowercase." (source `lwc`).
- **The deploy:** refused with the same words, `LWC1055: onClick={handleClick} is not valid attribute for p. All attributes name should be all lowercase.`, at `[Line: 2, Col: 8]` in `contactTile.html` ("1 of 2 components", 1 error).
- **The page:** unchanged. A refused deploy never changes the page: the org keeps the good version.
- **The browser console:** still prints `1` at a click.

**Fix:** `onclick`, all small letters.

## 13. The deploy refuses: `handleClick(event)` with `const event` inside

**What you see:** the tile's method says `handleClick(event)` and its first line is `const event = …`.

- **VS Code:** a red wavy line under `event` on line 6 and "1" on the tab. Its hover: "LWC1007: … Identifier 'event' has already been declared. (6:16)  More Details: https://lwc.dev/guide/error_codes#lwc1007" (source `lwc(1007)`; the file's path in it is left out here).
- **The deploy:** refused: `LWC1503: Parsing error: Identifier 'event' has already been declared. (6:16)`, in `contactTile.js`, the file with the mistake.
- **The page and the browser console:** the org keeps the good version, so a click prints `1`.

**VS Code says LWC1007 and the deploy says LWC1503**: the same words, two numbers.

**Fix:** `handleClick()`, its brackets empty. The tile needs nothing from the click.

## 14. Quote marks left in: `onclick="{handleClick}"` or `onselect="{handleSelect}"`

**What you see:** in your default VS Code, `=` adds two quote marks, and you typed the braces between them: `onclick="{handleClick}"`.

- **VS Code:** after the save, a red wavy line and a count on the tab. Its hover: "LWC1034: Ambiguous attribute value onclick="{handleClick}". If you want to make it a valid identifier you should remove the surrounding quotes onclick={handleClick}. If you want to make it a string you should escape it onclick="\{handleClick}". More Details: https://lwc.dev/guide/error_codes#lwc1034" (source `lwc` 1034). For the list, the same words with `onselect` and `{handleSelect}`.
- **The deploy, the page and the browser console:** not read.

**Fix:** one Backspace right after the `=` removes both quote marks; then type the curly braces.

## 15. The setting typed after the `>`

**What you see (your default VS Code):** a click after `<p>` ("Ln 2, Col 8") gives `<p> onclick{handleClick}{contact.Name}</p>`. A click after the tile tag's `>` ("Ln 3, Col 60") and Enter put `onselect{handleSelect}` between `<c-contact-tile …>` and `</c-contact-tile>`, as the tile's content.

- **VS Code:** marks nothing either way, and shows an Emmet suggestion.
- **The deploy, the page and the browser console:** not read.

**Fix:** click right after `<p` ("Ln 2, Col 7"), or right after `contact={contact}` ("Ln 3, Col 59"), before the `>`.

## 16. Suggestions while you type

**What you see (your default VS Code):** at `new Cust` the suggestions' first row is `CustomElementRegistry`, then `CustomEvent`, `CustomStateSet`, `customElements`. Enter there would take the wrong first row. At `this.` the first row is `contact`, then `handleClick`, `ContactTile`, `CustomEvent`. At `console.` it is `assert`, then `clear`, `count` and more.

**Fix:** press Escape to close the suggestions and keep typing; the saved files then equal the blocks in the README. In the list's HTML, the Enter after `contact={contact}` indents line 4 by eight spaces, not the video's twelve: your file differs from the README's block only in that indent.

## 17. An extra `}` at the end of the file

**What you see:** you typed the method's closing brace too. This entry is **not read**: we did not record VS Code's, the deploy's or the page's words for it.

**Why:** in your VS Code, `{` adds its `}` and Enter moves it down a line, so the method's `}` is already there. Emma types it in the video because her recording VS Code adds none. A `}` typed after the dispatch line, or after the `console.log` line, is one too many: the file ends with three `}` where the README's block has two.

**Fix:** delete one `}`, so the file ends as the README's block.

## 18. Send the Id, not the whole customer

**What you see:** the tile says `detail: this.contact`, the whole customer, not `detail: this.contact.Id`. We never read what the console prints for it, so no result is quoted here.

**Why:** Salesforce's Events Best Practices: "Don’t include the non-primitive from `@api` or `@wire` in `detail`." `this.contact` is the tile's `@api` field.

**Fix:** the tile sends `detail: this.contact.Id`.

## 19. A line that says `null`

**What you see:** the tile says `new CustomEvent('select')`, with no detail. At the click, **the browser console** prints `null`.

**Why:** the event carries nothing. MDN, "CustomEvent: CustomEvent() constructor", on `detail`: "It defaults to `null`."

**Fix:** `{ detail: this.contact.Id }`.

## 20. "I deployed but the page looks the same"

**What you see:** after a deploy, the Customer Desk page looks exactly as before.

**Why:** in this video the page never changes: six tiles after every deploy. The result shows in the browser console.

**Fix:** a hard refresh after each deploy is still the habit: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac (Chrome's "Hard Reload. Bypasses cache but doesn't empty it."). In our deploys, a plain reload 20 seconds after each of three deploys was never stale (one sample each; after the fix it already ran the new code); video 23 saw one stale plain reload in 15 deploys, and a hard refresh was right every time.

## 21. The console shows nothing, or something else

**What you see:** you pressed the keys and no console opened, or it opened on another tab, or it shows lines you didn't expect (all in Edge on a Mac).

- **Click on the page first, then press the keys.** Chrome's and Edge's "Keyboard shortcuts" pages say "while your cursor is focused on the browser viewport".
- **The first F12 may ask a question first.** Edge asked "Open Microsoft Edge Developer Tools?" with "No thanks" and "Open DevTools", every time until "Remember my decision" was ticked. **Answer "Open DevTools", not "No thanks".** "Open DevTools" opened a Welcome tab, not the Console, and F12 may open another panel: click the Console tab.
- **Or open the Console straight away:** Ctrl+Shift+J (Windows), Cmd+Option+J (Mac). On our Mac, Cmd+Option+J did nothing visible the first time, right after that question, while the address bar was selected; once "Remember my decision" was ticked, it opened the Console.
- **Levels:** the levels menu reads "Default levels", and a plain `console.log` line shows there.
- **A hard refresh with the console open clears the earlier lines** ("By default the Console clears whenever you load a new page.", Chrome's "Console features reference").
- **Other lines:** seven lines are there when the page loads, three marked as warnings; yours may show others, even yellow or red ones. They come from Salesforce's page and the browser, not from your code: your line is the new one at the bottom, after your click.
- **The same keys close it:** on our Mac, Cmd+Option+J pressed again closed it, and F12 opened and closed it with no question once "Remember my decision" was ticked (Windows not tried). If F12 does something else on your laptop, it may need Fn (Chrome's page: "Fn + F12"), or use Ctrl+Shift+J. Chrome's first open was not tried.

## 22. Lines you didn't expect

**What you see in the browser console:**

- A double click prints two lines (`1`, `1`).
- A mouse drag across a tile's name ends in a click, so it prints `1`.
- A click anywhere in the tile's row, even far right of the name, prints its Id: the row is the tile's `<p>`.
- A click on the card above prints nothing.
- Selecting text in the Customer name input prints nothing: the browser's own `select` event reaches no handler of ours.

## 23. The link at the right says `aura_prod.js`

**What you see:** the console's line `1` has a link at its right that says `aura_prod.js`, not your file.

The link at the right says aura_prod.js, not your file. The line still came from your handleSelect.
