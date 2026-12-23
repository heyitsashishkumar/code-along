# Troubleshooting · video 14

Find what you see below. Each section says what you see, why, and what to do. Where it matters, it says which words come from **VS Code** (the editor's own marks and the Problems list: **Ctrl+Shift+M** on Windows, **Shift+Cmd+M** on a Mac) and which come from **the deploy** (the box at the bottom right, and the Output). A deploy that fails leaves the page as the last good version.

## Red under `for:item`: "for:item directive is expected to be a string."

**What you see:** you wrote `for:item={product}`, with curly braces.

- **VS Code:** a wavy line under `for:item={product}`, before any save. Problems: `LWC1047: for:item directive is expected to be a string.` `[Ln 3, Col 39]`. Click on it and press **Ctrl+K Ctrl+I** (Windows) or **Cmd+K Cmd+I** (Mac): the hover adds "Bind the current iteration item to an identifier."
- **The deploy:** `LWC1047: for:item directive is expected to be a string. (3:39)`.

**Why:** `for:item` takes a new name, in quotes. Curly braces are for a value that already exists.

**Fix:** `for:item="product"`. The red goes at once.

## Red under the `li`: "Missing key for element <li> inside of iterator"

**What you see:** the `li` has no key.

- **VS Code:** a wavy line under `<li>`, as soon as you type its `>`. Problems: `LWC1071: Missing key for element <li> inside of iterator. Elements within iterators must have a unique, computed key ...` `[Ln 4, Col 13]`. The panel cuts the words after "computed key". The whole words: "Elements within iterators must have a unique, computed key value."
- **The deploy:** `LWC1071: Missing key for element <li> inside of iterator. Elements within iterators must have a unique, computed key value. (4:13)`. Failed.

**Fix:** add `key={product.id}` to the `li` tag: `<li key={product.id}>`. The red goes at once.

## Red under `</ul>` or `<ul>` while you type

**What you see:** while you are typing a line, a wavy line under `</ul>` or `<ul>`, and a red number on the tab.

- **VS Code:** `LWC1058: Invalid HTML syntax: ...` under `</ul>`, or `LWC1078: <ul> has no matching closing tag.` under `<ul>`.

**Why:** the tag you are typing is still open. This is normal.

**Fix:** finish the tag, and look again.

## Placed on the page, but nothing shows under "Top customer"

**Why:** inside the loop you wrote `{products.name} {products.price}`. That reads the whole list, so each of the three lines is empty, and nothing shows. (`{products.name} {product.price}` shows only the prices: "$12,000", "$450", "$150".) The deploy succeeds.

**Fix:** `{product.name} {product.price}`: `product`, with no `s`, the name you gave `for:item`.

## "A Component Error has occurred!"

**What you see:** the deploy succeeds, but a box on the page says **A Component Error has occurred!**, and its Message and Component Descriptor both say `Cannot read properties of undefined (reading 'id')`.

**Why:** `for:item` names one word and the lines use another, for example `for:item="item"` with `{product.name}` and `key={product.id}`.

**Fix:** use the same name in `for:item` and in every line.

## The key is on the inner `template`, and it is still red

**What you see:** `<template for:each={products} for:item="product" key={product.id}>`, and the `li` has no key.

- **VS Code:** `LWC1071: Missing key for element <li> inside of iterator. ...` `[Ln 4, Col 13]`, and a yellow warning: `LWC1145: Invalid attributes detected on template. The following attributes are not supported on template tags in LWC:...` `[Ln 3, Col 9]`.
- **The deploy:** only `LWC1071` fails, at `(4:13)`.

**Fix:** the key goes on the tag that repeats, the `li`. Take it off the `template`.

## Quote marks kept after `for:each` or `key`

**What you see:** `for:each="{products}"` or `key="{product.id}"`. They still deploy and the page shows the lines, but:

- **VS Code:** a mark on `for:each`: `LWC1034: Ambiguous attribute value for:each="{products}". If you want to make it a valid identifier you sho...` `[Ln 3, Col 19]`.

**Fix:** Backspace the quote marks (your VS Code adds them after `=`). Only `for:item` keeps its quotes.

## `LWC1064`: "Key attribute value should be an expression"

**What you see:** `key="1"`, or any key in plain quotes.

- **VS Code:** `LWC1064: Key attribute value should be an expression` `[Ln 4, Col 17]`.
- **The deploy:** `LWC1064: Key attribute value should be an expression (4:17)`. Failed.

**Why:** `key="1"` would be the same for every line. The key comes from each item, in curly braces.

**Fix:** `key={product.id}`.

## Two products with the same id

**What you see:** nothing. The deploy succeeds and the page shows every line, with no message anywhere.

**Why:** nothing warns you. But the page uses the id to tell the lines apart when the list changes.

**Fix:** keep every id different: 1, 2, 3, and 4 for a fourth.

## "Did you mean to use a ':'?" (`id = 1`)

**What you see:** you wrote `{ id = 1, ... }`.

- **VS Code:** `Did you mean to use a ':'? An '=' can only follow a property name when the containing object literal is part of a d...` `[Ln 5, Col 14]`. (VS Code's LWC check adds a second row, LWC1007, which names your file with its full path.)
- **The deploy:** `LWC1503: Parsing error: Invalid shorthand property initializer. (5:13) (5:13)` (the org repeats the place). Failed.

**Fix:** inside curly braces it's a colon: `id: 1`.

## "',' expected."

**What you see:** a comma is missing after a product's closing brace.

- **VS Code:** `',' expected.` `[Ln 6, Col 9]`, after the first product. (VS Code's LWC check adds a second row, LWC1007, which names your file with its full path.)
- **The deploy:** `LWC1503: Parsing error: Unexpected token, expected "," (6:8) (6:8)`. Failed.

In the small task, a missing comma on line 7 shows at `[Ln 8, Col 9]` and `(8:8) (8:8)`.

**Fix:** a comma after each product except the last.

## The price shows 12000, with no dollar sign or comma

**Why:** the price was typed as a number: `price: 12000`. It deploys, and the page shows "Steel racks 12000".

**Fix:** the price is text, in quotes: `price: '$12,000'`.

## `LWC1080`: "Root template has unknown or disallowed attributes"

**What you see:** the deploy fails with `LWC1080: Root template has unknown or disallowed attributes: for:each,for:item (1:1)`.

**Why:** `for:each` and `for:item` went on the outer `template`, the first line.

**Fix:** they go on the inner `template`, line 3.

## `LWC1044`: "for:each and for:item directives should be associated together"

**What you see:** the deploy fails with `LWC1044: for:each and for:item directives should be associated together. (3:9)`.

**Why:** `for:item` is missing.

**Fix:** add `for:item="product"` next to `for:each`.

## `productList` is not under Custom in Edit Page

**Fix:** check the meta file: `isExposed` true, the `lightning__AppPage` target (two underscores), saved and deployed, as in video 7. Searching "product" in the component list finds it under Custom.

## Nothing under "Top customer" after the drop

**Fix:** open Edit Page again and drop `productList` on the canvas just under "Top customer", at the green line. Then Save.

## Still the old page?

**Fix:** did you save, and did the deploy say succeeded? Then reload the page. A hard refresh always works: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac.

## VS Code added a bracket, a quote or a closing tag?

Your VS Code finishes things as you type.

- **In the JavaScript:** one Enter between line 3's braces is enough. `[` adds `]`, and after you type `];` a second `]` stays alone on line 9, red: delete it. `{` and `'` add their closing ones, and typing the closing one steps over it.
- **In the HTML:** `>` adds `</ul>`, `</template>` and `</li>`. Don't type them. Typed anyway, `</li>` leaves `</li>li></li>`: delete everything after the first `</li>`. After `for:each=` and `key=`, one Backspace removes both quote marks. After `for:item=`, type `product` between them.
