# Troubleshooting · video 12

Find what you see below. Each section says what you see, why, and what to do. Where it matters, it says which words come from **VS Code** (the editor's own marks and the Problems list, Ctrl+Shift+M on Windows, Shift+Cmd+M on a Mac) and which come from **the deploy** (the box at the bottom right, and the Output). In error paths, `<the path to your project>` stands for the folder your project is in.

## Red under `lwc:else={isTop}`

**What you see:** you gave `lwc:else` a question:

```html
    <template lwc:else={isTop}>
```

- **VS Code:** red at once, when the line is typed: a wavy line under the line, and under the closing `</template>` below it. In the Problems list: `LWC1161: lwc:else directive cannot have a value` `[Ln 8, Col 5]`.
- **The deploy, if you deploy anyway:** it fails with `LWC1161: lwc:else directive cannot have a value (8:5)`. The page keeps the last good version.

**Why:** `lwc:else` never asks a question. It shows when nothing above it is true.

**Fix:** select `={isTop}` and delete it, so the line is `    <template lwc:else>`. The red goes at once, before any save.

## VS Code added two quote marks after `lwc:if=`

**What you see:** you type `lwc:if=` and `""` appears after the `=`, with the cursor between the quotes. The file turns red.

**Why:** your VS Code adds a pair of quotes after every `=` in a tag. LWC wants `lwc:if={isNew}` with no quotes.

**Fix:** press **Backspace** (Mac: "delete") once, right after the `=`. Both quotes go. Then type `{isNew}` and `>`.

**If you typed on:** the `>` lands inside the quotes and the tag breaks:

```html
    <template lwc:if="{isNew}>"
```

Delete the quotes and retype `{isNew}>`.

**If both quotes stay around `{isNew}`:** `lwc:if="{isNew}"`.

- **VS Code:** `LWC1034: Ambiguous attribute value lwc:if="{isNew}". If you want to make it a valid identifier you should re...` (the Problems list cuts the line), and the later parts `lwc:elseif` and `lwc:else` are marked `LWC1165`.
- **The deploy:** it still succeeds, and the page works. Delete the quotes anyway.

## A stray `p></p>` or `template>`

**What you see:** after you type a tag and its closing tag, the line ends `<p>New customer</p>p></p>`, or a closing line reads `</template>template>`. VS Code shows a yellow warning on the first, and red on the root's closing tag for the second.

**Why:** VS Code had already added the closing tag when you typed the opening one (`<p>` adds `</p>`, `>` adds `</template>`).

**Fix:** delete the extra `p></p>` or `template>`. Don't type a closing tag VS Code has already added.

## `lwc:if` on the outer template

**What you see:**

```html
<template lwc:if={isNew}>
    <p>New customer</p>
</template>
```

with `lwc:if` on the very first line.

- **VS Code:** red under the whole file's lines. In the Problems list: `LWC1080: Root template has unknown or disallowed attributes: lwc:if` `[Ln 1, Col 1]`.
- **The deploy:** it fails with `LWC1080: Root template has unknown or disallowed attributes: lwc:if (1:1)`. The page keeps the last good version.

**Fix:** the outer `<template>` takes no directives. Put `lwc:if` on an inner `<template>`, or straight on a tag inside, such as `<p lwc:if={isNew}>`.

## `LWC1165: 'lwc:elseif' directive must be used immediately after...`

**What you see:** VS Code, in the Problems list:

`LWC1165: 'lwc:elseif' directive must be used immediately after an element with 'lwc:if' or 'lwc:elseif'. No such element found.`

and sometimes the same for `'lwc:else'`.

**Why:** a part with `lwc:elseif` or `lwc:else` must come right after the `lwc:if` part, or after another `lwc:elseif` part. These slips cause it:

- A `<p>` (or anything else) between two parts. VS Code marks both `lwc:elseif` `[Ln 6, Col 5]` and `lwc:else` `[Ln 9, Col 5]` in our check.
- An `lwc:elseif` part after the `lwc:else` part. `lwc:else` comes last.
- A part moved above the `lwc:if` part, with its `lwc:elseif` word unchanged.

The deploy says the same words and the place, for example `(6:5)` or `(8:5)`.

**Fix:** put the parts in order: `lwc:if`, then any `lwc:elseif`, then `lwc:else`, with nothing between.

## `lwc:else if` with a space

**What you see:**

```html
    <template lwc:else if={isRegular}>
```

- **VS Code:** `LWC1145: Invalid attributes detected on template. The following attributes are not supported on template tags in LWC:...` `[Ln 8, Col 5]`.
- **The deploy:** it fails with `LWC1165: 'lwc:else' directive must be used immediately after an element with 'lwc:if' or 'lwc:elseif'. No such element found. (8:5)`.

**Fix:** it is one word, `lwc:elseif`, with no space.

## A comparison in the HTML

**What you see:**

```html
    <template lwc:if={orderCount === 0}>
```

- **VS Code:** two lines in the Problems list. `LWC1058: Invalid HTML syntax: unexpected-equals-sign-before-attribute-name. For more information, please visit h...` `[Ln 2, Col 34]`, and `LWC1058: Invalid HTML syntax: unexpected-character-in-unquoted-attribute-value. ...` `[Ln 2, Col 36]`.
- **The deploy:** it fails with `LWC1058: Invalid HTML syntax: unexpected-equals-sign-before-attribute-name. For more information, please visit https://html.spec.whatwg.org/multipage/parsing.html#parse-error-unexpected-equals-sign-before-attribute-name (2:34)`.

**Fix:** the HTML never compares. Ask the question in a getter (`get isNew() { return this.orderCount === 0; }`) and name it: `lwc:if={isNew}`.

## Round brackets: `{isNew()}`

**What you see:**

```html
    <template lwc:if={isNew()}>
```

- **VS Code:** `Invalid expression {isNew()} - LWC1060: Template expression doesn't allow CallExpression` `[Ln 2, Col 15]`, and `LWC1165` lines on the `lwc:elseif` `[Ln 5, Col 5]` and `lwc:else` `[Ln 8, Col 5]` parts.
- **The deploy:** it fails with `LWC1535: Unexpected plugin compilation error: Plugin - lwc, Hook - transform, Cause - Invalid expression {isNew()} - LWC1208: Template expression doesn't allow CallExpression unless the expression is surrounded by quotes: "{isNew()}" (2:15)`.

**Fix:** no round brackets in the HTML. A getter is read like a field: `lwc:if={isNew}`.

## Zero orders, and the page says "Regular"

**Why:** the parts are asked from top to bottom, and the first true one wins. With 0 orders `isNew` and `isRegular` are both true, so if the Regular part comes first, it shows. This is the swap Emma tried on camera.

**Fix:** the `lwc:if={isNew}` part must come first, then `lwc:elseif={isRegular}`, then `lwc:else`. Deploy and hard refresh.

## Still the old message after changing `orderCount`

**Fix:** check that you saved and deployed (the box says "SFDX: Deploy This Source to Org succeeded."), then do a hard refresh: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac. In our check, a plain reload sometimes still showed the old line, and the open tab never changed by itself right after a deploy.

## Red under the class's last `}` while typing a getter

**What you see:** after you type `get isNew() {`, the class's closing `}` turns red. In the Problems list, among others: `LWC1007: <the path to your project>/force-app/main/default/lwc/customerStatus/customerStatus.js: Unexpected token (6:1)` and `'}' expected.` `ts(1005)`.

**Why:** the getter is half typed, and the file isn't complete yet.

**Fix:** none needed. The red goes when you type the getter's own `}`.

## Red at the end of the JavaScript

**What you see:** a red `}` at the end of `customerStatus.js`, with more errors than you expect.

**Why:** one `}` too many. When you type `{`, VS Code adds a `}`; a `}` you type on a new line after the body doubles it.

**Fix:** delete one `}`.

## Nothing changes after the small task

**What you see:** you added the small task's two files and, after a hard refresh with the box empty, the page says **Hello, Ryan Walker!**, not "No first name yet."

**Why:** the box starts empty, but `firstName` is still `'Ryan'` in the JavaScript. The message shows only when `firstName` is empty.

**Fix:** type Grace in the box, then empty it. Now the page says "Full name: Walker" and "No first name yet."
