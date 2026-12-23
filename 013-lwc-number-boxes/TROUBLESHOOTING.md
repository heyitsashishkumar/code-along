# Troubleshooting · video 13

Find what you see below. Each section says what you see, why, and what to do. Where it matters, it says which words come from **VS Code** (the editor's own marks and the Problems list) and which come from **the deploy** (the box at the bottom right, and the Output). In every message below, `<the path to your project>` stands for the folder path your own screen shows.

## Zero, or an empty box, says "Regular"

**What you see:** type 0, or empty the box, and the page says **Regular**, not "New customer". Three says "Regular" too, and twelve says "Top customer".

**Why:** `Number()` is missing on line 12. Without it the handler keeps the box's text, `'0'`, and `'0' === 0` is false (text against a number). Three shows "Regular" only by luck: `'3' < 10` is true, because less than turns text into a number by itself.

**Fix:** line 12 reads:

```js
        this.orderCount = Number(event.target.value);
```

Save, deploy, hard refresh.

## Red under line 12: LWC1007, "Invalid left-hand side in assignment expression"

**What you see:** `Number` is around `this.orderCount`:

```js
        Number(this.orderCount) = event.target.value;
```

**From VS Code**, at once, before any save: the red starts at line 12, column 9, the tab and status bar show 1 error, and the Problems list says "LWC1007: <the path to your project>/customerStatus.js: Invalid left-hand side in assignment expression. (12:8)" with `lwc(1007)` and `[Ln 12, Col 9]`. The Problems line cuts the end of the words; hover over the red to read them all.

**If you deploy it anyway**, **the deploy** fails with "LWC1503: Parsing error: Invalid left-hand side in assignment expression. (12:8)" (the org's text repeats "(12:8)"). The page keeps the last good version.

**Why:** the left of the equals sign is where the value is kept. `Number` goes on the right, around what comes in.

**Fix:** click line 12, press Home, then Shift+End (this selects the text and leaves the indent), and type:

```js
this.orderCount = Number(event.target.value);
```

The red goes as soon as the line is right.

## The box starts empty

**What you see:** the page loads, the box is empty, and "Top customer" shows under it.

**Why:** `value={orderCount}` is missing, or it is written `value={ordercount}` with a small c. Both deploy with no message.

**Fix:** line 5 of the HTML is `        value={orderCount}`, with a capital C. Save, deploy, hard refresh.

## Typing changes the box, but not the message, and no error

**What you see:** the box takes your digits, but the message never changes. VS Code marks nothing, the deploy says succeeded, and the page shows no message.

**Why:** any of these. Check each, letter for letter, capitals too:

- The handler's name and the name after `onchange=` don't match (`handleOrdersChange` or `handleorderchange` both fail silently).
- `number(` with a small n. It is `Number`, a capital N.
- `this.` left out: `orderCount = Number(event.target.value);`.
- `this.ordercount` with a small c.
- `Number(event.target)` with no `.value`: the box empties as you type.

**Fix:**

```html
        onchange={handleOrderChange}>
```

```js
        this.orderCount = Number(event.target.value);
```

Save both, deploy, hard refresh.

## VS Code added quote marks after `value=` or `onchange=`

**What you see:** `value="{orderCount}"` or `onchange="{handleOrderChange}"`. VS Code marks it: "LWC1034: Ambiguous attribute value value="{orderCount}". If you want to make it a valid identifier you shou…" at `[Ln 5, Col 9]`. It deploys and works anyway.

**Fix:** press Backspace once, right after the `=`: both quote marks go. Delete them so your file matches this folder's.

## Five problems after `onchange=`

**What you see:** the tab shows 5, and the last line of the file is red. The `>` ended up inside VS Code's quotes:

```html
        onchange="{handleOrderChange}>"
```

**From VS Code:** "Expression expected." at `[Ln 6, Col 38]` and `[Ln 6, Col 39]`; "LWC1058: Invalid HTML syntax: unexpected-character-in-attribute-name …" at `[Ln 7, Col 5]`; "LWC1058: … unexpected-solidus-in-tag …" at `[Ln 7, Col 7]`; "LWC1058: … closing-of-element-with-open-child-elements …" at `[Ln 17, Col 1]`.

**From the deploy:** it fails, "LWC1058: Invalid HTML syntax: unexpected-character-in-attribute-name. For more information, please visit https://html.spec.whatwg.org/multipage/parsing.html#parse-error-unexpected-character-in-attribute-name (7:5)".

**Fix:** delete both quote marks and keep the `>` after the `}`:

```html
        onchange={handleOrderChange}>
```

## `type=""number"`

**What you see:** two marks, the tab shows 2. VS Code had already added the quote marks, and you typed them again. **From VS Code:** "LWC1058: … missing-whitespace-between-attributes …" at `[Ln 3, Col 16]` and "… unexpected-character-in-attribute-name …" at `[Ln 3, Col 22]`.

**Fix:** delete one quote mark, so line 3 reads `        type="number"`.

## `lightning-input>` on the page, or `</lightning-input>` shown as text

**What you see:** the page shows the text `lightning-input>`, or `</lightning-input>`, between the box and the message. VS Code marks nothing and the deploy succeeds.

**Why:** VS Code writes the whole closing tag as soon as you type `</`. The rest you typed by hand stayed, giving `</lightning-input>lightning-input>`. A second closing tag shows the same way.

**Fix:** keep one `</lightning-input>` on line 7 and delete the extra text. If you delete the closing tag altogether, **VS Code** marks "LWC1058: … closing-of-element-with-open-child-elements …" at `[Ln 16, Col 1]` and the deploy fails with the same words, `(16:1)`.

## Red at the end of the JavaScript

**What you see:** one `}` too many, usually because you typed a `}` after Enter and VS Code had already added one. The tab shows 2.

**From VS Code:** "LWC1007: <the path to your project>/customerStatus.js: Unexpected token …" and "Declaration or statement expected." at `[Ln 15, Col 1]`.

**From the deploy:** "LWC1503: Parsing error: Unexpected token (15:0)".

**Fix:** delete the extra `}`. The file ends at line 14.

## `')' expected.` on line 12

**What you see:** a `)` is missing after `value`: `Number(event.target.value;`.

**From VS Code:** "LWC1007: <the path to your project>/customerStatus.js: Unexpected token, …" and "')' expected." at `[Ln 12, Col 52]`.

**From the deploy:** "LWC1503: Parsing error: Unexpected token, expected "," (12:51)" (the org repeats "(12:51)").

**Fix:** add `)` before the `;`.

## What can I type in the box?

With `type="number"`:

- Digits, a minus sign and a decimal point work: -3 shows "Regular", 2.5 shows "Regular".
- Letters such as a, c, g and x are ignored, with no message.
- `e` empties the field: the box shows 0 and the message "New customer".
- `k`, `m`, `b` and `t` multiply: 12k becomes 12000.
- The up and down arrow keys step by one.

If you leave `type="number"` out, the box becomes a plain text box. It deploys, but typing "abc" shows **NaN** in the box and "Top customer" under it.

## I emptied the box and a 0 appeared

That's right. `Number('')` is 0, and `value={orderCount}` puts the field's 0 back in the box. The message says "New customer". Only a box that already held 0 stays empty.

## `lwc:elseif={orderCount < 10}`: LWC1058

**What you see:** you wrote the comparison in the HTML. **VS Code** marks it: "LWC1058: Invalid HTML syntax: unexpected-character-in-attribute-name. For more information, please visit https://…" at `[Ln 11, Col 38]` (on line 8's `lwc:if={orderCount < 10}`, `[Ln 8, Col 34]`). With no spaces, `{orderCount<10}`, it says "unexpected-character-in-unquoted-attribute-value" at `[Ln 11, Col 37]`.

**From the deploy:** it fails with the same words at `(11:38)` (or `(8:34)`). The page keeps the last good version.

**Why:** a less-than sign inside an unquoted attribute is invalid HTML. In quotes, `lwc:elseif="{orderCount < 10}"` deploys and works, though VS Code marks it with LWC1034.

**Fix:** keep the comparison in a getter. The HTML says `lwc:elseif={isRegular}`.

## Still the old page, or no Orders box

**What you see:** the deploy says succeeded, but the open tab shows the old page, with no Orders box.

**Fix:** right after a deploy the open tab shows the old page, and a plain reload may too. Check that you saved and deployed, then do a hard refresh: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac.

## A refresh brings back 12

That's right. The field starts at 12 each time, and the box doesn't save what you type.

## The small task's answers

They are in [README.md](README.md), under "The small task": with `Number`, typing 3 shows "Next order: 4"; without it, "Next order: 31".

## Still stuck?

Ask under the video, on YouTube: say which step, what you see, and whether you're on Windows or a Mac.
