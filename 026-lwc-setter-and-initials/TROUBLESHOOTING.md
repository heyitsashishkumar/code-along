# Troubleshooting · video 26

Find what you see below. Each entry says what you see, why, and what to do. Where it matters, it says which words come from **VS Code** (the editor's own marks and the Problems list), which come from **the deploy** (the box at the bottom right, and the Output), and which come from **the page** (the Customer Desk tab). Where an entry says "not read" or "not run", we haven't recorded the words for it.

Three things hold for every entry. A refused deploy never changes the page: the org keeps the last good version. The browser console held only the platform's usual lines in every case. And VS Code's Problems rows also show your file's full path, written here as `<the path to your project>`; the entries quote only the words after it.


1. [A red box after the deploy, the whole desk gone: the setter doesn't keep the value](#1-a-red-box-after-the-deploy-the-whole-desk-gone-the-setter-doesnt-keep-the-value)
2. [A red box with "Maximum call stack size exceeded": `this.contact = value;` in the setter](#2-a-red-box-with-maximum-call-stack-size-exceeded-thiscontact--value-in-the-setter)
3. [The deploy fails: `@api` on both the getter and the setter](#3-the-deploy-fails-api-on-both-the-getter-and-the-setter)
4. [Initials with a comma, R,W: `join()` with nothing in its brackets](#4-initials-with-a-comma-rw-join-with-nothing-in-its-brackets)
5. [The whole name twice: `split('')`](#5-the-whole-name-twice-split)
6. [The names run together, RyanWalker: no `charAt(0)`](#6-the-names-run-together-ryanwalker-no-charat0)
7. [Six empty tiles and no box: the getter gives back nothing](#7-six-empty-tiles-and-no-box-the-getter-gives-back-nothing)
8. [Red marks, or a stray word, in your VS Code after typing](#8-red-marks-or-a-stray-word-in-your-vs-code-after-typing)
9. [A red box with "_contact is not defined": `this.` left out](#9-a-red-box-with-_contact-is-not-defined-this-left-out)
10. [A red box with "t.charat is not a function": `charat` with a small a](#10-a-red-box-with-tcharat-is-not-a-function-charat-with-a-small-a)
11. [Six empty tiles and no box: the list's `contact=` reaches no setter](#11-six-empty-tiles-and-no-box-the-lists-contact-reaches-no-setter)
12. [The deploy fails: `@api contact;` left in as well as the pair](#12-the-deploy-fails-api-contact-left-in-as-well-as-the-pair)
13. [The question mark line's two slips](#13-the-question-mark-lines-two-slips)
14. [The question in the HTML: `{contact ? contact.Name : ''}`](#14-the-question-in-the-html-contact--contactname--)
15. ["I deployed but the page looks the same", or names with no initials](#15-i-deployed-but-the-page-looks-the-same-or-names-with-no-initials)

## 1. A red box after the deploy, the whole desk gone: the setter doesn't keep the value

**What you see:** the setter has the initials line but no line that keeps the value (Emma's slip in the video):

```js
    set contact(value) {
        this.initials =
            value.Name.split(' ').map((word) => word.charAt(0)).join('');
    }
```

- **VS Code:** shows nothing on these lines, while you type them or after you save ("ⓧ 0 ⚠ 0" and a clean tab). The `{initials} ` in the HTML shows nothing either.
- **The deploy:** succeeds, with no warning.
- **The page**, after a hard refresh and before any click: a red box titled "A Component Error has occurred!" with the Message "Cannot read properties of undefined (reading 'Name')". The desk, the greeting and the tiles are gone, so there is nothing to click.

**Why:** the setter never keeps the customer, so the getter gives back nothing, and `{contact.Name}` reads the name of nothing.

**Fix:** add `this._contact = value;` as the setter's first line. Save, deploy the tile, hard refresh.

## 2. A red box with "Maximum call stack size exceeded": `this.contact = value;` in the setter

**What you see:** the setter's first line is `this.contact = value;`, with no underscore.

- **VS Code:** shows nothing.
- **The deploy:** succeeds.
- **The page:** a red box whose Message is "Maximum call stack size exceeded". No desk, nothing to click.

**Why:** writing `contact`, from any line, runs its setter, so the setter hands the value to itself again and again. MDN's "InternalError: too much recursion" says: "This causes the function to call itself, again and again, making it infinitely recursive."

**Fix:** `this._contact = value;`, with the underscore. Save, deploy the tile, hard refresh.

## 3. The deploy fails: `@api` on both the getter and the setter

**What you see:** `@api` sits above `get contact() {` and again above `set contact(value) {`.

- **VS Code:** a wavy red line under the second `@api`, the tab shows "1", and the hover reads "LWC1112: @api get contact and @api set contact detected in class declaration. Only one of the two needs to be decorated with @api.".
- **The deploy:** refused, with `LWC1503: "contact" has already been declared as a public property.` in `lwc/contactTile/contactTile.js` at line 11, column 5. The org keeps the last good version.
- **The page:** unchanged.

**Why:** `@api` goes on just one of the pair. (`@api` on the setter alone also deploys and gives the same page. Salesforce's guide annotates the getter, for consistency, so we do too.)

**Fix:** `@api` on the getter only, on the line above `get contact() {`.

## 4. Initials with a comma, R,W: `join()` with nothing in its brackets

**What you see:** the setter ends with `.join()`, nothing between the brackets.

- **VS Code:** shows nothing.
- **The deploy:** succeeds.
- **The page:** `R,W Ryan Walker`, `G,W Grace Walker`, `P,G Paul Green`, `N,G Nina Green`, `L,H Laura Hayes`, `Z,K Zack King`. No error.

**Why:** with nothing in its brackets, `join` puts a comma between the letters. MDN's "Array.prototype.join()" says: "If omitted, the array elements are separated with a comma (",")."

**Fix:** `join('')`, two quote marks with nothing between them. Save, deploy the tile, hard refresh.

## 5. The whole name twice: `split('')`

**What you see:** the setter reads `split('')`, with nothing between the quote marks.

- **VS Code:** shows nothing.
- **The deploy:** succeeds.
- **The page:** `Ryan Walker Ryan Walker`, and the same for each customer. No error.

**Why:** `split('')` cuts the text at every character, so the first letters spell the whole name again. MDN's "String.prototype.split()" says: "If `separator` is an empty string (`""`), `str` is converted to an array of each of its UTF-16 "characters"…"

**Fix:** `split(' ')`, a space between the quote marks.

## 6. The names run together, RyanWalker: no `charAt(0)`

**What you see:** the job reads `map((word) => word)`, without `.charAt(0)`.

- **VS Code:** shows nothing.
- **The deploy:** succeeds.
- **The page:** `RyanWalker Ryan Walker`, `GraceWalker Grace Walker`, and so on. No error.

**Why:** the job gives each whole word back, and `join('')` glues the words together.

**Fix:** `map((word) => word.charAt(0))`.

## 7. Six empty tiles and no box: the getter gives back nothing

**What you see:** either the getter has no `return` (`this._contact;` alone), or it reads `_Contact`, with a capital C, while the setter keeps `_contact`, with a small c.

- **VS Code:** shows nothing.
- **The deploy:** succeeds.
- **The page:** six tiles with nothing in them, no red box, nothing to click. (With no `return`, the desk is 181 px high.)

**Why:** the getter gives back undefined, so `lwc:if={contact}` hides each line.

**Fix:** `return this._contact;`, spelled exactly as the field is.

## 8. Red marks, or a stray word, in your VS Code after typing

**What you see (all from your VS Code's suggestions and closers):**

- `@apiget contact() {` on one line: Enter took the suggestion after `@api`. Type `@api`, then press **Escape, then Enter**.
- `NewValue`, and a new `import` line at the top: the setter's brackets were typed without `value`, and a suggestion was taken at the `;`. **Type `(value)` whole.**
- Two `}` lines under the getter: you typed a closing brace under the one VS Code added. Delete one. (We did not run this one, so no VS Code words are given.)
- **The setter inside the getter, with red marks and a "3" on the tab:** your click landed on the end of line 9, not line 10. Undo with Ctrl+Z (Cmd+Z on a Mac) until the setter is gone, then click right of the end of line 10.

**Fix:** compare your file with this folder's `contactTile.js`.

## 9. A red box with "_contact is not defined": `this.` left out

**What you see:** the setter's line reads `_contact = value;`, without `this.`.

- **VS Code:** shows nothing.
- **The deploy:** succeeds.
- **The page:** a red box with the Message "_contact is not defined", at the hand-in (on load). Nothing to click.

**Fix:** `this._contact = value;`.

## 10. A red box with "t.charat is not a function": `charat` with a small a

**What you see:** the job reads `word.charat(0)`.

- **VS Code:** shows nothing.
- **The deploy:** succeeds.
- **The page:** a red box with the Message "t.charat is not a function", on load, before any click. No tile. (The `t` is not a name in our code: the Message says only that `charat` is not a function.)

**Fix:** `charAt`, with a capital A.

## 11. Six empty tiles and no box: the list's `contact=` reaches no setter

**What you see:** the setter is named `set contacts(value)`, with an s, beside `get contact()`, or `@api` is on neither of the pair.

- **VS Code:** shows nothing. (`@api` on neither: not read in VS Code, so no VS Code words are given.)
- **The deploy:** succeeds.
- **The page:** six empty tiles, no red box, nothing to click. (With `@api` on neither, the desk is 181 px high.)

**Why:** nothing hands the customer to a setter, so nothing keeps it.

**Fix:** `set contact(value)`, no s, and `@api` above `get contact()`.

## 12. The deploy fails: `@api contact;` left in as well as the pair

**What you see:** line 4 is still `@api contact;`, and the getter and setter are below it.

- **VS Code:** a wavy red line under the getter's `@api`, the tab shows "1", and the hover reads "LWC1096: Duplicate @api property "contact".".
- **The deploy:** refused, with `LWC1503: "contact" has already been declared as a public property.` in `contactTile.js` at line 8, column 5. The old page stays.

**Fix:** delete line 4, `@api contact;` (line 5 already holds `_contact;`).

## 13. The question mark line's two slips

**(p) The no part missing:** the `?` line ends with `…join('');`, with no `: ''` line after it.

- **VS Code:** a wavy red line at the `;`, the tab shows "2", the hover "LWC1007: … Unexpected token, expected ":" (14:74)" and a second "':' expected.".
- **The deploy:** refused, with `LWC1503: Parsing error: Unexpected token, expected ":" (14:74)` in `contactTile.js` at line 14, column 74. The old page stays.
- **Fix:** remove the `;`, press Enter and type `: '';`.

**(q) The question mark lines without `this.initials =` in front:**

- **VS Code:** shows nothing.
- **The deploy:** succeeds.
- **The page:** each tile reads " Ryan Walker", a space and no initials. No error.
- **Fix:** `this.initials = value` on the line above the `?`.

## 14. The question in the HTML: `{contact ? contact.Name : ''}`

**What you see:** the HTML holds `{contact ? contact.Name : ''}` instead of `{initials} {contact.Name}`.

This is **the one place VS Code and the deploy disagree.**

- **VS Code:** a red wavy line under the whole expression, the tab shows "1", and the hover reads "Invalid expression {contact ? contact.Name : ''} - LWC1060: Template expression doesn't allow ConditionalExpression".
- **The deploy:** succeeds at API 68.
- **The page:** shows the names (and no initials).

**Why:** the series keeps the question in JavaScript (video 11: the HTML just names it): the setter's `? :` and `lwc:if={contact}`.

**Fix:** put the HTML back to `<p lwc:if={contact} onclick={handleClick}>{initials} {contact.Name}</p>`.

## 15. "I deployed but the page looks the same", or names with no initials

**What you see:** the page looks like video 25's, or each tile shows its name but no initials.

**Fix:** a hard refresh first: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac. A plain reload about 20 seconds after a deploy was stale once in eight tries. If it still looks wrong, save both files and deploy the tile again: one deploy sends both. The new JavaScript with the old HTML shows the names only. The new HTML with the old JavaScript shows a space before each name and no initials.
