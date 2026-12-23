# 016 · The first and the last

The code at the end of **video 16** of *LWC & Apex from Zero: Code Along*, "iterator: the First and the Last". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#16 · LWC: iterator: the First and the Last](https://youtu.be/m9gmmpn_yRE)

## What you built

The same three lines as video 15, with **Best seller** on the first line only.

- **`iterator:it={labels}`** goes through the list like `for:each`, and gives each line its place. It replaces both `for:each` and `for:item`.
- Each line carries a **sticker** named `it`. We choose the name, in small letters ("We name each sticker `it`, like a nickname").
- The sticker holds four things:
  - `it.value`: the item itself (one of the three `{ id, text }` objects from `labels`).
  - `it.index`: its place, counted from zero.
  - `it.first`: `true` on the first line, `false` on the others.
  - `it.last`: `true` on the last line, `false` on the others.
- So the text is `{it.value.text}`, read left to right: the sticker, the item, its text. With `for:item` it was `{label.text}`; the item is one step further in now.
- **`lwc:if={it.first}`** on an inner `<template>` asks the sticker a true-or-false question. Only the first line shows "Best seller: ".
- **The key is `key={it.value.id}`**, the item's id. Never `key={it.index}`: a place changes when the list changes; an id stays with its product (like video 14's roll number).

**`productList.html`** (ten lines; lines 3 to 7 changed or new):

```html
<template>
    <ul>
        <template iterator:it={labels}>
            <li key={it.value.id}>
                <template lwc:if={it.first}>Best seller: </template>
                {it.value.text}
            </li>
        </template>
    </ul>
</template>
```

Line 5 has **one space after the colon**, before `</template>`. That space shows on the page; the line breaks between the tags add none.

`productList.js` is as video 15 left it (twenty-one lines, with the `labels` getter), and `productList.js-meta.xml` as video 14 left it (eight lines). `customerCard`, `customerGreeting`, `customerName` and `customerStatus` are unchanged since video 13. Ignore the `__tests__` folders until video 82.

## What you should see

On the **Customer Desk** tab, after a hard refresh (**Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac), under "Top customer", three lines:

- **Best seller: Steel racks - $12,000**
- **Packing tape - $150**
- **Bubble wrap - $300**

No bullets and no indent. "Best seller: " is plain text, in the same font, size and colour as the rest of its line.

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

1. Save the file, then open one in `productList` and **click inside the code**. The deploy command only shows when your cursor is in your code.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**.
4. Wait for the box at the bottom right: **SFDX: Deploy This Source to Org succeeded.** It can take a while. Don't count seconds; wait for that box.

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## Step by step: typing it yourself

You start from video 15's `productList.html`, seven lines. Windows keys first, Mac keys in brackets.

Your VS Code may help as you type. After `=` it adds two quote marks, `""`. After a `>` it adds the closing tag for you. So: **one Backspace** after `=` removes both quote marks, and you **never type `</li>` or `</template>`**: VS Code has already added it.

**Line 3**

1. Select from `for:each` to the last quote mark. Drag with the mouse, or click just before `for:each`, then press **Shift+End**, then **Shift+Left** once. (Mac: click before `for:each`, then **Shift+Cmd+Right**, then **Shift+Left**.)
2. Type `iterator:it=`. VS Code adds `""`.
3. Press **Backspace** once: both quote marks go.
4. Type `{labels}`. (VS Code adds the closing `}` as you type `{`; typing `}` steps over it.)

Line 3 now reads `<template iterator:it={labels}>`. `for:item` is gone.

**Lines 4 to 6**

1. Select line 4's text, without its indent. Drag, or press **End**, then **Shift+Home**. (Mac: **Cmd+Right**, then **Shift+Cmd+Left**.)
2. Press **Backspace** first. Typing `<` over a selection would wrap it in `<` and `>` and leave a stray `>` at the end of your line.
3. Type `<li key=`. VS Code adds `""`. Press **Backspace** once.
4. Type `{it.value.id}>`. VS Code adds `</li>` after it.
5. Press **Enter**. `</li>` moves down to line 6, and your cursor is on line 5.
6. Type `{it.value.text}`.
7. Save: **Ctrl+S** (Mac: **Cmd+S**).

**Line 5, the Best seller**

1. Click on line 4 and press **End**, then **Enter**. A new line opens, indented for you.
2. Type `<template lwc:if=`. VS Code adds `""`. Press **Backspace** once.
3. Type `{it.first}>`. VS Code adds `</template>` after it.
4. Type `Best seller: ` (with the space after the colon) before `</template>`.
5. Save, deploy, hard refresh.

Line 5 now reads `<template lwc:if={it.first}>Best seller: </template>`.

## The small task: try it first

Put **"New: "** on the **last** line, with `it.last`.

1. Select line 5's text, copy it (**Ctrl+C**; Mac **Cmd+C**), press **End**, then **Enter**, then paste (**Ctrl+V**; Mac **Cmd+V**).
2. On the new line, change `first` to `last` and `Best seller` to `New`.
3. Save, deploy, hard refresh. Which line says New?
4. Then think: if Bubble wrap sold out (in `productList.js`, `inStock: false`), which line would say New? Try it, deploy and look.
5. Then put it all back, delete the new line, deploy and hard refresh: the page matches this folder.

### The answers

Only look after you've tried it.

1. **The last line:** "New: Bubble wrap - $300". "Best seller" stays on the first line: "Best seller: Steel racks - $12,000", "Packing tape - $150", "New: Bubble wrap - $300".
2. **Packing tape.** With Bubble wrap sold out, Packing tape is the last line, so `it.last` is true for it: "Best seller: Steel racks - $12,000", "New: Packing tape - $150". `it.last` follows the **place**, not the product.

The new line, for step 2 above:

```html
<template lwc:if={it.last}>New: </template>
```

## The playlist

[LWC & Apex from Zero: Build One Real App, Step by Step](https://www.youtube.com/playlist?list=PLNraRDli8UQ8)
