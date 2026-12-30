# Troubleshooting · video 27

Find what you see below. Each entry says what you see and what to do. It says which words come from **VS Code** (the editor's own marks and hovers), which from **the deploy** (as the command line printed them in our checks; VS Code's Output was not read), which from **the page** (the Customer Desk tab), which from **the browser console** (only for our throwaway lines and `Script error.`), and where an entry rests on **Node**. Where an entry says "not read" or "not deployed", we haven't recorded it.

Every slip but entry 11 was deployed in our checks, and the page read after a hard refresh. A refused deploy keeps the good version on the page. VS Code's hovers also show your file's full path, written here as `…`; your project is at `<the path to your project>`.

1. [A click shows no Selected line, and nothing is red: the event doesn't bubble](#1-a-click-shows-no-selected-line-and-nothing-is-red-the-event-doesnt-bubble)
2. [The line shows after the list's deploy alone: the tile's tag still has `onselect={handleSelect}`](#2-the-line-shows-after-the-lists-deploy-alone-the-tiles-tag-still-has-onselecthandleselect)
3. [No line: `bubble: true`, with no s](#3-no-line-bubble-true-with-no-s)
4. [No line after both deploys: the closing `</div>` sits right after the opening line](#4-no-line-after-both-deploys-the-closing-div-sits-right-after-the-opening-line)
5. [The deploy is refused after you add bubbles: the comma is missing, or `=` stands for `:`](#5-the-deploy-is-refused-after-you-add-bubbles-the-comma-is-missing-or--stands-for-)
6. [No line, and `Script error.`: `bubbles: True`, with a capital T](#6-no-line-and-script-error-bubbles-true-with-a-capital-t)
7. [It works, but `bubbles` is in quote marks: `bubbles: 'true'`](#7-it-works-but-bubbles-is-in-quote-marks-bubbles-true)
8. [No line: `onclick={handleSelect}` on the `div`](#8-no-line-onclickhandleselect-on-the-div)
9. [No line: `composed: true` with no `bubbles`](#9-no-line-composed-true-with-no-bubbles)
10. [No line: the listener is on the `for:each` template tag](#10-no-line-the-listener-is-on-the-foreach-template-tag)
11. [The tile's tag is kept on one line inside the `div`](#11-the-tiles-tag-is-kept-on-one-line-inside-the-div)
12. ["I deployed but the page looks the same"](#12-i-deployed-but-the-page-looks-the-same)
13. [A listener in the desk's file, on `<c-contact-list onselect={…}>`, hears nothing](#13-a-listener-in-the-desks-file-on-c-contact-list-onselect-hears-nothing)

## 1. A click shows no Selected line, and nothing is red: the event doesn't bubble

**What you see:** a click on any tile shows no "Selected:" line, and nothing is red (Emma's slip in the video).

- **VS Code:** nothing once the `div` is closed ("ⓧ 0 ⚠ 0"). While it is open, a red "1" shows, and it goes at `</div>`.
- **The deploy:** succeeds, 1 of 1.
- **The page:** after a hard refresh, six tiles with their initials. A click shows no line and nothing red.
- **The browser console:** nothing at the click. A throwaway line in `handleSelect` showed that the handler never runs.

**Fix:** `bubbles: true` beside `detail` in the tile's event, after a comma. Deploy the tile from a `contactTile` file, then hard refresh.

## 2. The line shows after the list's deploy alone: the tile's tag still has `onselect={handleSelect}`

**What you see:** the line shows after you deploy just the list, before the tile has `bubbles`.

- **VS Code:** nothing.
- **The deploy:** succeeds.
- **The page:** with no `bubbles` yet the line shows, since the tag's own listener hears the event (the handler runs once a click). Once the tile has `bubbles: true`, both listeners hear one click and the handler runs twice, with the same line.
- **The browser console:** our throwaway line counted the runs.

**Fix:** take `onselect={handleSelect}` off the tile's tag, so only the `div` listens.

## 3. No line: `bubble: true`, with no s

**What you see:** no "Selected:" line, as in entry 1.

- **VS Code:** nothing.
- **The deploy:** succeeds, 1 of 1.
- **The page:** no line, nothing red.
- **The browser console:** nothing.
- **Node:** an option with an unknown name is ignored, so `bubbles` stays `false`.

**Fix:** `bubbles`, with an s.

## 4. No line after both deploys: the closing `</div>` sits right after the opening line

**What you see:** both files deployed, and still no line. In your VS Code this happens if Enter is pressed while the list offering `</div>` is open: VS Code then adds `</div>` beside the cursor.

- **VS Code:** nothing marked.
- **The deploy:** succeeds with no message, even with a second `    </div>` after the template's end as well.
- **The page:** no line after a click, nothing red.

**Fix:** delete the `</div>` beside `<div onselect={handleSelect}>`, so the one `</div>` sits on its own line after the `for:each` template's `</template>`. (A `div` closed round the "Selected" line as well works too: the line shows inside the `div`.)

## 5. The deploy is refused after you add bubbles: the comma is missing, or `=` stands for `:`

**The missing comma** after `this.contact.Id`:

- **VS Code:** a wavy red under the start of `bubbles: true` on line 20, the tab shows "2". The hover says `',' expected.` (`ts(1005)`) and `LWC1007: …: Unexpected token, expected "," (20:12)` (`lwc(1007)`).
- **The deploy:** refused: `[Line: 20, Col: 12] LWC1503: Parsing error: Unexpected token, expected "," (20:12)`, in `lwc/contactTile/contactTile.js`.

**`bubbles = true`:**

- **VS Code:** a wavy red under `= true`, the tab shows "2". The hover says `LWC1007: …: Invalid shorthand property initializer. (20:20)`.
- **The deploy:** refused: `[Line: 20, Col: 20] LWC1503: Parsing error: Invalid shorthand property initializer. (20:20)`, the same file.

**The page:** after a hard refresh, still the version before the deploy. A refused deploy keeps the good version.

**Fix:** a comma after `this.contact.Id`, and a colon after `bubbles`.

## 6. No line, and `Script error.`: `bubbles: True`, with a capital T

- **VS Code:** nothing (no mark for `True`).
- **The deploy:** succeeds.
- **The page:** six tiles. A click shows no line and nothing red.
- **The browser console:** one line, level error: `Script error.`
- **Node:** `ReferenceError: True is not defined`.

**Fix:** `true`, all small letters.

## 7. It works, but `bubbles` is in quote marks: `bubbles: 'true'`

- **VS Code:** nothing.
- **The deploy:** succeeds, 1 of 1.
- **The page:** it works and the line shows. **But `bubbles: 'false'` also rises** (the line shows): a text with letters counts as yes, as in video 25's yes group.

**Fix:** the word `true` with no quote marks, so that `false` means false.

## 8. No line: `onclick={handleSelect}` on the `div`

- **VS Code:** nothing.
- **The deploy:** succeeds.
- **The page:** the handler runs once a click, but `event.detail` holds `1`, a number (the click count), not a customer's Id. So no line shows and nothing is red.
- **The browser console:** only the throwaway line our check added.

**Why:** the browser's own click does reach the `div` (MDN, "Event: composed property": "All UA-dispatched UI events are composed (click/touch/mouseover/copy/paste, etc.)."; "Element: click event": its `detail` is "the number of times the `target` was clicked").

**Fix:** `onselect`, the event's own name with the word on.

## 9. No line: `composed: true` with no `bubbles`

- **VS Code:** nothing.
- **The deploy:** succeeds.
- **The page:** only the tile's own tag hears the event (not the `div`, not the desk), so there is no line.

Salesforce's guide gives this combination one sentence: "Lightning web components don’t use this configuration."

**Fix:** `bubbles: true`, and no `composed`.

## 10. No line: the listener is on the `for:each` template tag

- **VS Code:** a yellow wavy line over lines 3 to 6, the tab shows "1", the status "⚠ 1". The hover says `LWC1145: Invalid attributes detected on template. The following attributes are not supported on template tags in LWC: onselect.` (its link left out).
- **The deploy:** succeeds, with no compiler message.
- **The page:** no line after a click (the `div` has no listener), nothing red.
- **The browser console:** nothing.

**Fix:** `onselect={handleSelect}` on the `div`, never on a `template` tag.

## 11. The tile's tag is kept on one line inside the `div`

**What you see:**

```html
            <c-contact-tile key={contact.Id} contact={contact}></c-contact-tile>
```

That is 80 characters, over the 77 the series keeps every line to. Split it after `key={contact.Id}`, as the video does:

```html
            <c-contact-tile key={contact.Id}
                contact={contact}></c-contact-tile>
```

The one-line form was **not deployed** in our checks, so this entry says nothing about what it does.

## 12. "I deployed but the page looks the same"

- **The page:** a plain reload about 20 seconds after a deploy was still the old page in 2 of 5 of our reads, while a hard refresh was new each time.
- **VS Code:** each deploy sends only its own component ("Deploying 1 component").

**Fix:** a hard refresh, **Ctrl+Shift+R** (Windows) or **Cmd+Shift+R** (Mac). Deploy the list from a `contactList` file and the tile from a `contactTile` file. The list alone gives entry 1's page. The tile alone, with the list as video 26 left it, still shows the line (the tile's tag still listens).

## 13. A listener in the desk's file, on `<c-contact-list onselect={…}>`, hears nothing

- **VS Code:** not read.
- **The deploy:** succeeds.
- **The page:** with `bubbles: true` alone the desk's listener never hears the tile's event: it stops at the list's wall.

**Fix:** listen inside the list's HTML, on the `div` round the tiles. (Crossing the wall needs `composed: true` as well, which the guide warns about: its words are in the [README](README.md).)
