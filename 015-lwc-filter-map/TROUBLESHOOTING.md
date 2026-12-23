# Troubleshooting · video 15

Find what you see below. Each section says what you see, why, and what to do. Words in quotes are copied from what Emma's VS Code or the deploy showed. Where VS Code's own words were not recorded, the section says only that VS Code underlines the line in red.

## Red under line 18, "Missing semicolon"?

**What you see:** you typed the `labels` getter with `(p) => {` and the object's lines inside. Everything is closed, but one red line stays under line 18's template literal. VS Code's Problems list (click the red count in the status bar) shows two rows:

- "LWC1007: <the path to your project>/productList.js: Missing semicolon. (18:16)" [Ln 18, Col 17], with "More Details: https://lwc.dev/guide/error_codes#lwc1007"
- "';' expected." ts(1005) [Ln 18, Col 17]

The Problems list pushes the code up so line 18 is out of view. That's normal.

If you deploy anyway, it fails: "LWC1503: Parsing error: Missing semicolon. (18:16) (18:16)". With the whole getter on one line, the same words end "(16:63) (16:63)". The page keeps the last good version.

**Why:** nothing is missing. After an arrow, curly braces mean the function's own lines. So JavaScript sees no object here, and gets lost at the colon after `text`. The place is where JavaScript finally couldn't go on, not where the mistake started. The cause is the `{` on line 16.

**Fix:** an arrow that gives back an object needs round brackets around the curly braces. Type `(` before line 16's `{` and `)` after line 19's `}`:

```js
        return this.inStockProducts.map((p) => ({
            id: p.id,
            text: `${p.name} - ${p.price}`
        }));
```

The red goes at once. These braces are an object now, not the function's lines, so no `return`.

## Nothing under Top customer?

**What you see:** the deploy says **succeeded**, but after a hard refresh nothing shows under **Top customer**.

**Why:** check these.

1. **An arrow with curly braces needs `return`.** `(p) => { p.inStock; }` gives back nothing, so the filter keeps nothing. Write `(p) => { return p.inStock; }`, or drop both, braces and `return`: `(p) => p.inStock`. Braces and `return` go together, or neither.
2. **`inStock` spelled two ways.** `p.instock` (lowercase s) is not the field, so nothing is kept.
3. **The `labels` getter has no `return`.** It deploys, and the page is empty.
4. **A typo in the HTML's name.** `for:each={label}` instead of `for:each={labels}` deploys, and the page is empty.

**Fix:** match the names letter for letter, capitals too, and keep the `return` that goes with curly braces. Save, deploy, hard refresh.

## The deploy failed, "Unexpected token (12:43)"?

**What you see:** you wrote `(p) => return p.inStock` on line 12: `return` without its curly braces. VS Code underlines it in red (its own words were not recorded). The deploy fails:

```text
LWC1503: Parsing error: Unexpected token (12:43) (12:43)
```

**Fix:** keep both or neither: `(p) => { return p.inStock; }` or `(p) => p.inStock`.

## The deploy failed, `Unexpected token, expected "{"` (12:49)?

**What you see:** line 12 has both the word `function` and an arrow: `function (p) => { return p.inStock; }`. VS Code underlines it in red (its own words were not recorded). The deploy fails:

```text
LWC1503: Parsing error: Unexpected token, expected "{" (12:49) (12:49)
```

**Fix:** keep one or the other, the word `function` or the arrow, not both.

## A Component Error box, "Cannot read properties of undefined (reading 'map')"?

**What you see:** the deploy says **succeeded**, but the page shows a box, **A Component Error has occurred!**, with the Message and Descriptor "Cannot read properties of undefined (reading 'map')".

**Why:** `get inStockProducts()` has no `return`, so it gives back nothing, and the `labels` getter has nothing to map.

**Fix:** put `return` back: `return this.products.filter((p) => p.inStock);`.

## A Component Error box, "products is not defined"?

**What you see:** the same **A Component Error has occurred!** box, and its words are "products is not defined".

**Why:** `products.filter` has no `this.` in front. Without `this.`, `products` is not your field. In the JavaScript a field is `this.products`.

The same slip in the `labels` getter, `inStockProducts.map` with no `this.`, gives "inStockProducts is not defined".

**Fix:** `this.products.filter(...)` and `this.inStockProducts.map(...)`.

## A Component Error box, "Cannot read properties of undefined (reading 'id')"?

**What you see:** the deploy says **succeeded**, and the page shows **A Component Error has occurred!** with "Cannot read properties of undefined (reading 'id')". Two causes:

1. **An object with no round brackets.** `(p) => { id: p.id }` makes the braces the function's lines, not an object, so the function gives back nothing. Write `(p) => ({ id: p.id, text: ... })`.
2. **The HTML is half changed.** Line 3 says `for:item="label"` but line 4 still reads `{product.name} {product.price}` and `key={product.id}`. There is no `product` any more. Line 4 must be `<li key={label.id}>{label.text}</li>`.

## The lines say [object Object]?

**What you see:** three lines, and each one says `[object Object]`.

**Why:** the HTML has `{label}`. `label` is the whole object, `{ id, text }`, not its text.

**Fix:** write `{label.text}`.

## The lines say ${p.name} - ${p.price}?

**What you see:** the page shows three lines, and each reads `${p.name} - ${p.price}` as plain text.

**Why:** the template literal is in quote marks, not backticks. Only backticks make `${ }` work.

**Fix:** replace both quote marks on line 18 with backticks.

## Plastic crates still shows?

**What you see:** four lines, with "Plastic crates - $450" among them.

**Why:** `inStock: 'false'` in quotes is text, not `false`. Write `inStock: false`, with no quotes.

## The deploy failed, "LWC1071: Missing key for element <li>"?

**What you see:** the deploy fails with:

```text
LWC1071: Missing key for element <li> inside of iterator. Elements within iterators must have a unique, computed key value. (4:13)
```

**Why:** line 4's `<li` has no key. `(4:13)` is line 4, column 13.

**Fix:** `<li key={label.id}>{label.text}</li>`.

## Red after the getter, and two closing braces?

**What you see:** after you type `get inStockProducts() {` and press Enter, VS Code has already written the getter's closing `}` and moved it down to line 13. If you type a `}` yourself, there are two, and VS Code marks the file in red (its own words for this were not recorded).

**Fix:** delete one of the two `}`.

The same for `get labels() {`: line 20's `}` and line 19's `}))` are already there. Type only line 19's `;`.

## VS Code added a bracket, a brace or a backtick?

Your VS Code may add things as you type. Leave what it added, and don't type what is already there:

- After `get inStockProducts() {`, press Enter **once**. Line 13's `}` is already there.
- Typing `(` adds `)`, and typing the closing `)` steps over it.
- Line 19 already reads `}))`, so only `;` is typed.
- A backtick adds a closing backtick. Type `${p.name} - ${p.price}`, then the closing backtick steps over.
- `key=` adds `""`. One Backspace removes both, then type `{label.id}`.
- `>` adds `</li>`. Don't type `</li>` yourself.

## `(p) = > p.inStock`, with a space in the arrow?

**What you see:** the arrow is typed `= >` with a space. The deploy fails:

```text
LWC1503: Parsing error: Unexpected token (12:42) (12:42)
```

**Fix:** `=>` has no space between the two marks.

## `p => p.inStock`, with no round brackets around `p`?

**What you see:** nothing wrong. `p => p.inStock` works too, and gives the same three lines. The video writes `(p) =>`; either is fine.

## My change doesn't show after a reload

**What you see:** you deployed, then reloaded the Customer Desk tab, and it still shows the old page.

**Fix:** do a hard refresh, which skips the saved copy of the code:
- Windows: **Ctrl+Shift+R**
- Mac: **Cmd+Shift+R**

## Still stuck?

Comment under the video with:
- the exact error, copied word for word (or a screenshot);
- the video number (15);
- whether you use Windows or a Mac.

Never post your password or your username.
