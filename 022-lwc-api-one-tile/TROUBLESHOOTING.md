# Troubleshooting · video 22

Find what you see below. Each entry says what you see, why, and what to do. Where it matters, it says which words come from **VS Code** (the editor's own marks and the Problems list), which come from **the deploy** (the box at the bottom right, and the Output), and which come from **the page** (the Customer Desk tab).

Two things hold for every entry. A failed deploy never changes the page: it keeps the last good version. And VS Code's Problems rows also show your file's full path, written here as `<the path to your project>`.

1. [The red box: "Cannot read properties of undefined (reading 'Name')"](#1-the-red-box-cannot-read-properties-of-undefined-reading-name)
2. [The same box with `@api` left out](#2-the-same-box-with-api-left-out)
3. [The right side names no field of the desk](#3-the-right-side-names-no-field-of-the-desk)
4. [`api` left out of the import's braces](#4-api-left-out-of-the-imports-braces)
5. [`@API` or `@Api`, and `contact @api;`](#5-api-or-api-and-contact-api)
6. [Tiles blank: check the capital N in Name](#6-tiles-blank-check-the-capital-n-in-name)
7. [The tiles say [object Object]](#7-the-tiles-say-object-object)
8. [Quotes round the right side](#8-quotes-round-the-right-side)
9. [The desk's deploy fails: "No MODULE named markup://c:contactTile found"](#9-the-desks-deploy-fails-no-module-named-markupccontacttile-found)
10. [`<c-contactTile>` in the desk](#10-c-contacttile-in-the-desk)
11. [The tile's tag closed with a slash](#11-the-tiles-tag-closed-with-a-slash)
12. ["I deployed but the page looks the same"](#12-i-deployed-but-the-page-looks-the-same)
13. ["Only one tile shows, and there's no error"](#13-only-one-tile-shows-and-theres-no-error)
14. [The tile's line 2 without its closing curly brace](#14-the-tiles-line-2-without-its-closing-curly-brace)

## 1. The red box: "Cannot read properties of undefined (reading 'Name')"

**What you see:** the second tag in `customerDesk.html` is `<c-contact-tile grace={grace}></c-contact-tile>` (Emma's slip in the video).

- **VS Code:** marks nothing.
- **The deploys:** the tile's and the desk's both succeed.
- **The page**, after a hard refresh: Salesforce's box, with the title "A Component Error has occurred!", the Message `Cannot read properties of undefined (reading 'Name')` and a Component Descriptor with the same words. The whole desk is gone (the card, the greeting and the tiles), and the rest of the page sits under a dark veil. The words name no file and no line.

**Why:** a tile tag's left side isn't `contact`, so the tile's `contact` gets no value, and `{contact.Name}` can't read `Name` from nothing.

**Fix:** the left side names the tile's public field: `contact={grace}`. Save, deploy the desk, hard refresh.

**The same box and the same words** come from entries 2 and 3, and from a desk whose second tile tag is still bare, `<c-contact-tile></c-contact-tile>`, beside a set one. Check that every tile tag has `contact={…}`.

If your org's tile is still the one with `Ryan Walker` typed in, the page shows two Ryan Walker tiles and no box: deploy the tile first.

## 2. The same box with `@api` left out

**What you see:** `contact;` in `contactTile.js`, with or without `api` in the import.

- **VS Code:** marks nothing (a lightbulb only).
- **The deploy:** succeeds.
- **The page:** the same box and the same words as entry 1, no tiles, the desk gone.

**Why:** a plain field belongs to the tile alone: the desk can't set it.

**Fix:** `@api contact;`, with `api` inside the import's braces: `import { LightningElement, api } from 'lwc';` (without it the deploy fails: entry 4). Deploy the tile, then hard refresh.

## 3. The right side names no field of the desk

**What you see:** `contact={contct}`, or any name the desk doesn't have.

- **VS Code:** marks nothing.
- **The deploy:** succeeds.
- **The page:** the same box and the same words as entry 1, the desk and the tiles gone.

**Fix:** the right side, in curly braces, names the desk's field exactly: `{contact}` or `{grace}`. Save, deploy the desk, hard refresh.

## 4. `api` left out of the import's braces

**What you see:** `import { LightningElement } from 'lwc';` with `@api contact;` in `contactTile.js`.

- **VS Code:** a red wavy line under `@api contact;` on line 4, the tab "contactTile.js 1", the status bar "ⓧ 1", and in the Problems list: `<the path to your project>/contactTile.js: LWC1102: Invalid 'api' decorator usage. Supported decorators (api, wire, track) should be imported from "lwc"` (source `lwc(1102)`, `[Ln 4, Col 5]`). Hover and it says the same, with "No quick fixes available".
- **The deploy:** fails: `LWC1535: Unexpected plugin compilation error: Plugin - lwc, Hook - transform, Cause - SyntaxError: …/contactTile.js: LWC1102: Invalid 'api' decorator usage. Supported decorators (api, wire, track) should be imported from "lwc" (3:2)`. It names the file `contactTile.js`, line 3, column 2: the class's line, not the `@api` line 4.
- **The page:** unchanged.

**Fix:** `import { LightningElement, api } from 'lwc';`.

## 5. `@API` or `@Api`, and `contact @api;`

**`@API contact;`** (or `@Api contact;`):

- **VS Code:** a red wavy line under the word, the tab "1", and `LWC1102: Invalid 'API' decorator usage. …` (or `'Api'`), source `lwc(1102)`, `[Ln 4, Col 5]`.
- **The deploy:** fails: `LWC1535 … LWC1102: Invalid 'API' decorator usage. Supported decorators (api, wire, track) should be imported from "lwc" (3:2)`, file `contactTile.js`.
- **The page:** unchanged.
- **Fix:** `@api`, in small letters.

**`contact @api;`** (the decorator after the field):

- **VS Code:** the tab "3", with three rows: `LWC1007: <the path to your project>/contactTile.js: Unexpected token (4:12)` (`lwc(1007)`, `[Ln 4, Col 13]`), `Decorators must precede the name and all keywords of property declarations.` (`ts(1436)`) and `Declaration expected.` (`ts(1146)`).
- **The deploy:** fails: `LWC1503: Parsing error: Unexpected token (4:12) (4:12)`, line 4, column 12, file `contactTile.js`.
- **The page:** unchanged.
- **Fix:** the decorator first: `@api contact;`.

## 6. Tiles blank: check the capital N in Name

**What you see:** two blank tiles and no error, anywhere. The desk looks as it did before you added tiles.

**The slip:** `{contact.name}`, with a small n.

- **VS Code:** marks nothing.
- **The deploy:** succeeds.
- **The page:** two tiles with nothing in them, 0 px high, and no words anywhere.

**Why:** the desk's object says `Name`, with a capital N, and a name must match letter for letter. Video 8's "Hello, !" was the same slip.

**Fix:** `{contact.Name}`.

## 7. The tiles say [object Object]

**What you see:** each tile says `[object Object]`, and there's no error.

**The slip:** `{contact}` alone, with no `.Name`.

- **VS Code:** marks nothing.
- **The deploy:** succeeds.
- **The page:** `[object Object]` in each tile.

**Why:** `{contact}` is the whole object. Salesforce's "Bind Data in a Template" says: "A property used in a template should contain a primitive value, except when used in a `for:each` or `iterator` directive."

**Fix:** `{contact.Name}`: the dot reads one value.

## 8. Quotes round the right side

**What you see:** a red wavy line in the desk's HTML, but the page works.

**The slip:** `contact="{contact}"`, with quotes.

- **VS Code:** a red wavy line under `contact="{contact}"`, the tab "1", and `LWC1034: Ambiguous attribute value contact="{contact}". If you want to make it a valid identifier you should remove the surrounding quotes contact={contact}. If you want to make it a string you should escape it contact="\{contact}".` (`lwc(1034)`, `[Ln 5, Col 21]`).
- **The deploy:** succeeds.
- **The page:** works: two tiles, no error. The quotes changed nothing there.

So VS Code marks it, while the deploy and the page do not.

**Fix:** remove the quotes, as VS Code says. In your VS Code, `=` adds two quote marks, and one Backspace removes both (video 13).

## 9. The desk's deploy fails: "No MODULE named markup://c:contactTile found"

**What you see:** you deployed the desk while the org has no `contactTile` yet.

- **VS Code:** marks nothing.
- **The deploy:** fails: `No MODULE named markup://c:contactTile found : [markup://c:customerDesk]`. No line or column, and the file named is `customerDesk.js` (the desk's JavaScript, though its tags sit in its HTML: as in videos 20 and 21).
- **The page:** unchanged.

**Fix:** deploy the tile first, from a `contactTile` file, then deploy the desk again from a `customerDesk` file.

## 10. `<c-contactTile>` in the desk

**What you see:** the tag in `customerDesk.html` is written `<c-contactTile>`.

- **VS Code:** marks nothing.
- **The deploy:** fails: `Compilation Failure /c/contacttile/contactTile.js:0,0 : LWC1010: Failed to resolve entry for module "contactTile".` No line or column. The file the deploy names is `customerDesk.js`, while its words name `contactTile.js`.
- **The page:** unchanged.

**Fix:** `<c-contact-tile></c-contact-tile>`: a hyphen before each capital, then the small letter (video 20).

## 11. The tile's tag closed with a slash

**What you see:** `<c-contact-tile contact={contact}/>` on line 4.

- **VS Code:** the tab "1", and `LWC1058: Invalid HTML syntax: closing-of-element-with-open-child-elements. For more information, please visit http…` (source `lwc`, `[Ln 6, Col 1]`).
- **The deploy:** fails: `LWC1058: Invalid HTML syntax: closing-of-element-with-open-child-elements. … (6:1)`: line 6, column 1, file `customerDesk.html`. With the slash on line 5 you get the same words.
- **The page:** unchanged.

**Why:** these are not video 21's `trailing-solidus` words: the tag after the slashed one is taken as its child, so a closing tag is missing.

**Fix:** each tag with its closing tag in full (video 21). In your VS Code, with the cursor after `/>`, press Backspace twice, then type `>`, and VS Code adds `</c-contact-tile>`.

## 12. "I deployed but the page looks the same"

**A hard refresh first:** Ctrl+Shift+R (Windows), Cmd+Shift+R (Mac). A plain reload isn't enough: 20 seconds after a deploy it still showed the old page for 2 of 5 deploys (the desk with two bare tags, and Emma's slip), while a hard refresh showed the new page every time within 15 seconds.

A deploy of the tile alone changes nothing while the desk holds no tile tag.

## 13. "Only one tile shows, and there's no error"

**What you see:** one tile, "Ryan Walker". The second tile is missing, and there's no error and no words in the console.

**Why:** the second tile's tag went inside the first one's. In your VS Code, Escape and then Enter without End puts the cursor at "Ln 5, Col 9", between the first tile's two tags, so the file has seven lines:

```html
<template>
    <c-customer-card></c-customer-card>
    <c-customer-greeting></c-customer-greeting>
    <c-contact-tile contact={contact}>
        <c-contact-tile contact={grace}></c-contact-tile>
    </c-contact-tile>
</template>
```

- **VS Code:** marks nothing.
- **The deploy:** succeeds, with no warning.
- **The page:** one tile, "Ryan Walker", and no error. The nested Grace tile is dropped.

**Fix:** put each tag on its own line, the first tile's closing tag right after its opening tag. Press **End** (on a Mac, ⌘→) before Enter. (Video 21's entry 13 is the same slip in the desk: the greeting's tag inside the card's.)

## 14. The tile's line 2 without its closing curly brace

**What you see:** `<p>{contact.Name</p>` in `contactTile.html`.

- **VS Code:** in your VS Code, `{` typed after `<p>` adds no `}`. While the `{` has no partner, the line shows a red wavy mark on the `{` and the tab says "1".
- **The deploy** and **the page** for this slip were never tried, so nothing is said about them.

**Fix:** type the `}` after `Name`: `<p>{contact.Name}</p>`. Save, and the red goes.
