# Troubleshooting · video 23

Find what you see below. Each entry says what you see, why, and what to do. Where it matters, it says which words come from **VS Code** (the editor's own marks and the Problems list), which come from **the deploy** (the box at the bottom right, and the Output), and which come from **the page** (the Customer Desk tab). Where an entry says "not read yet", we haven't recorded VS Code's words for it.

Three things hold for every entry. A failed deploy never changes the page: it keeps the last good version. In every case the browser's console held only the platform's usual lines, except where an entry says otherwise. And VS Code's Problems rows also show your file's full path, written here as `<the path to your project>`; the entries quote only the words after it.


1. [No tiles and no error: the right side names the array](#1-no-tiles-and-no-error-the-right-side-names-the-array)
2. [No tiles and no error: small letters in the data](#2-no-tiles-and-no-error-small-letters-in-the-data)
3. [The key left out](#3-the-key-left-out)
4. [`key={contact.id}`, a small i](#4-keycontactid-a-small-i)
5. [The key on the inner `template`](#5-the-key-on-the-inner-template)
6. [`for:item={contact}` in curly braces](#6-foritemcontact-in-curly-braces)
7. [`for:each="{contacts}"` in quote marks](#7-foreachcontacts-in-quote-marks)
8. [The red error box: "Cannot read properties of undefined (reading 'Id')"](#8-the-red-error-box-cannot-read-properties-of-undefined-reading-id)
9. [No tiles and no error: `contacts` missing from the list's JavaScript](#9-no-tiles-and-no-error-contacts-missing-from-the-lists-javascript)
10. [A comma or a quote mark missing in the array](#10-a-comma-or-a-quote-mark-missing-in-the-array)
11. [The list's tag closed with a slash](#11-the-lists-tag-closed-with-a-slash)
12. [Eight tiles: the desk still holds its two old tile tags](#12-eight-tiles-the-desk-still-holds-its-two-old-tile-tags)
13. [The desk's deploy fails: "No MODULE named markup://c:contactList found"](#13-the-desks-deploy-fails-no-module-named-markupccontactlist-found)
14. ["I deployed but the page looks the same"](#14-i-deployed-but-the-page-looks-the-same)
15. [An extra `]` in the list's JavaScript](#15-an-extra--in-the-lists-javascript)
16. [A tile changing its customer](#16-a-tile-changing-its-customer)
17. [Red folders and "ⓧ 1" after the create](#17-red-folders-and--1-after-the-create)

## 1. No tiles and no error: the right side names the array

**What you see:** line 3 of `contactList.html` is `<c-contact-tile key={contact.Id} contact={contacts}></c-contact-tile>` (Emma's slip in the video): `contacts`, with an `s`, on the right side.

- **VS Code:** shows no error or warning, while you type it or after you save ("ⓧ 0 ⚠ 0" and a clean tab).
- **The deploys:** the list's and the desk's both succeed, with no warning.
- **The page**, after a hard refresh: the desk's card and greeting, then nothing under the Customer name input: no tiles, no red box, no words anywhere. There are six tiles, but each is 0 px high and empty.

**Why:** each tile is handed the whole array, and an array has no `Name`, so each shows nothing.

**Fix:** the right side names the item: `contact={contact}`. Save, deploy the list, hard refresh.

## 2. No tiles and no error: small letters in the data

**What you see:** the six customers in `contactList.js` are written `{ id: '1', name: 'Ryan Walker' }`, with small letters.

- **VS Code:** not read yet.
- **The deploy** succeeds.
- **The page:** six blank tiles, 0 px high, the same page as entry 1: no red box and no console line.

**Why:** the tile reads `contact.Name`, and a name must match letter for letter.

**Fix:** `Id` and `Name`, with capitals, as the tile reads them and as Salesforce names a contact's fields. (`Id: 1`, a number without quotes, also works: six tiles, as in the end page. Render Lists: "The `key` must be a string or a number, it can't be an object.")

## 3. The key left out

**What you see:** `<c-contact-tile contact={contact}></c-contact-tile>` inside the `for:each` template, with no `key`.

- **VS Code:** not read yet.
- **The deploy** fails: `LWC1071: Missing key for element <c-contact-tile> inside of iterator. Elements within iterators must have a unique, computed key value. (3:9)`, the file `contactList.html`, line 3, column 9.
- **The page** is unchanged.

**Fix:** `key={contact.Id}` on the tile's tag. Render Lists: "Every item in a list must have a `key`."


## 4. `key={contact.id}`, a small i

**What you see:** the key is written `key={contact.id}`.

- **VS Code:** not read yet.
- **The deploy** succeeds, with no warning.
- **The page:** six tiles, and nothing warns anywhere. (Our reading, not a recorded word: the key reads an `id` that isn't there.)

**Fix:** `key={contact.Id}`, with the capital I the data uses.

## 5. The key on the inner `template`

**What you see:** `<template key={contact.Id}>` round the tile's tag, inside the `for:each` template.

- **VS Code:** not read yet.
- **The deploy** succeeds, with no error and no warning.
- **The page:** no tiles at all, only the desk's card and greeting, with no red box and no console line (the same page as entry 1). Video 14's words for a key on a template did not show here, at API 68.

**Fix:** the key goes on the tag that repeats, the tile's: `<c-contact-tile key={contact.Id} contact={contact}>`. Render Lists: "To assign a key to the first element in the nested template, use the `key={uniqueId}` directive."

## 6. `for:item={contact}` in curly braces

**What you see:** line 2 of `contactList.html` reads `for:item={contact}`.

- **VS Code:** not read yet.
- **The deploy** fails: `LWC1047: for:item directive is expected to be a string. (2:35)`, the file `contactList.html`, line 2, column 35.
- **The page** is unchanged.

**Fix:** `for:item="contact"`, in quote marks. Render Lists: "use `for:item="currentItem"` to access the current item".

## 7. `for:each="{contacts}"` in quote marks

**What you see:** line 2 reads `for:each="{contacts}"`, with quote marks round the braces.

- **VS Code:** not read yet. (Video 14 found a mark, LWC1034, for the same shape; not checked here.)
- **The deploy** succeeds.
- **The page** works: six tiles, and nothing warns.

**Fix**, for code as the docs write it: `for:each={contacts}`, curly braces with no quote marks. Your VS Code adds two quote marks after `for:each=`, and one Backspace removes both (video 14).

## 8. The red error box: "Cannot read properties of undefined (reading 'Id')"

**What you see:** `for:item="customer"` with `key={contact.Id}` and `contact={contact}`: the item is named one way and used another.

- **VS Code:** not read yet.
- **The deploy** succeeds.
- **The page**, after a hard refresh: Salesforce's box, "A Component Error has occurred!", with its Message and its Component Descriptor both reading `Cannot read properties of undefined (reading 'Id')`. The whole desk is gone (customerName, customerStatus and productList show from the top). The words are in the box only. The browser's console also shows three of the platform's own error lines (two `LightningModal` lines and one `Failed to load resource` 404), and none names our code.

**Fix:** one name in all three places: `for:item="contact"`, `key={contact.Id}` and `contact={contact}`.

## 9. No tiles and no error: `contacts` missing from the list's JavaScript

**What you see:** `contactList.js` is an empty class, with no field `contacts`.

- **VS Code:** not read yet.
- **The deploy** succeeds.
- **The page:** no tiles, only the desk's card and greeting, with no red box and no console line (the same page as entry 1).

**Fix:** the field `contacts`, with its six customers, in `contactList.js`. Save, deploy the list, hard refresh.

## 10. A comma or a quote mark missing in the array

**What you see:** a comma is missing after a customer, or a name's closing quote mark is missing, in `contactList.js`.

- **VS Code:** not read yet.
- **The deploy** fails, and names the file with the mistake, `contactList.js`:
  - with the comma after Ryan's line missing: `LWC1503: Parsing error: Unexpected token, expected "," (6:8)`, line 6, column 8 (the next line);
  - with Paul Green's closing quote mark missing: `LWC1503: Parsing error: Unterminated string constant. (7:25)`, line 7, column 25.
- **The page** is unchanged.

**Fix:** a comma after every customer but the last, and each name between two quote marks.

## 11. The list's tag closed with a slash

**What you see:** `<c-contact-list/>` in `customerDesk.html`.

- **VS Code:** not read yet.
- **The deploy** fails: `LWC1058: Invalid HTML syntax: non-void-html-element-start-tag-with-trailing-solidus. ... (4:5)`, the file `customerDesk.html`, line 4, column 5. These are video 21's trailing-solidus words, not video 22's closing-of-element words: this tag sits alone before `</template>`.
- **The page** is unchanged.

**Fix:** `<c-contact-list></c-contact-list>`, with its closing tag in full (video 21).

## 12. Eight tiles: the desk still holds its two old tile tags

**What you see:** `customerDesk.html` still has the two old tile tags (`contact={contact}` and `contact={grace}`) beside the list's tag, and `customerDesk.js` still has its two fields.

- **VS Code:** not read yet.
- **The deploy** succeeds.
- **The page:** eight tiles: Ryan Walker and Grace Walker, then the six (so Ryan Walker twice). The desk is 339 px high.

**Fix:** delete the two old tile tags in `customerDesk.html`, then the two fields in `customerDesk.js`. Deploy the desk, hard refresh.

### "I deleted the fields but left the old tags": the red box, "Cannot read properties of undefined (reading 'Name')"

**What you see:** the same HTML, with the four-line `customerDesk.js`.

- **VS Code:** not read yet.
- **The deploy** succeeds.
- **The page:** Salesforce's box, with its Message and its Component Descriptor reading `Cannot read properties of undefined (reading 'Name')`. The whole desk is gone, and the words are in the box only. The console also shows the platform's three error lines (as in entry 8), and none names our code.

**Why:** the old tags still hand their tiles `contact` and `grace`, which the desk no longer has.

**Fix:** delete the two old tile tags from `customerDesk.html`. Save, deploy the desk, hard refresh.

## 13. The desk's deploy fails: "No MODULE named markup://c:contactList found"

**What you see:** you deployed the desk while your org has no `contactList`.

- **VS Code** marks nothing for the list's tag ("ⓧ 0 ⚠ 0" and a clean tab).
- **The deploy** fails: `No MODULE named markup://c:contactList found : [markup://c:customerDesk]`, with no line or column. It names **`customerDesk.js`**: the desk's JavaScript, although the tag sits in its HTML (as in videos 20 to 22).
- **The page** is unchanged.

**Fix:** deploy the list first, from a `contactList` file, then the desk.

## 14. "I deployed but the page looks the same"

**A hard refresh first:** Ctrl+Shift+R (Windows) or Cmd+Shift+R (Mac). A plain reload isn't enough: 20 seconds after the desk's deploy (Emma's slip) it still showed the old page, with two tiles, while a hard refresh showed the new page every time within 15 seconds (15 deploys that changed the page).

A deploy of the list alone changes nothing on the page while the desk holds no list tag.

## 15. An extra `]` in the list's JavaScript

**What you see:** in your VS Code, `[` adds a `]` when you type it. After you type `];`, a stray `]` stays on line 12, with the class's `}` on line 13. The tab shows "2" and the status bar turns red. (Video 14 found the same.)

- **VS Code** is the only place it shows: the red status bar and the "2" on the tab.

**Fix:** press Down, then End (⌘→ on a Mac), then Backspace three times: that deletes the `]`, its four spaces and the line break. Save. The file is then the twelve lines above.

## 16. A tile changing its customer

**What you see:** `connectedCallback() { this.contact.Name = 'X'; }` in `contactTile.js` (never on camera).

- **VS Code:** not read yet.
- **The deploy** succeeds.
- **The page**, in our org: Salesforce's box, with its Message and its Component Descriptor reading `'set' on proxy: trap returned falsish for property 'Name'`. The whole desk is gone, and the words are in the box only. The console also shows the platform's three error lines (as in entry 8), and none names our code.

Salesforce's page ties its own words for this error to two settings: "This mutation error requires Lightning Web Security (LWS) and development mode. If you don't see the error, verify that LWS is enabled and debug mode is active." (Set Properties on Child Components, its Note.) Whether our org has them on was not recorded.

**The rule:** "A non-primitive value like an object or array that's passed to a component is read-only." (Data Flow.)

**Fix:** change the customer in the list's array, never in the tile.

## 17. Red folders and "ⓧ 1" after the create

**What you see:** after the create, **VS Code** turns the folders red and shows "ⓧ 1" in the status bar. In our check with the viewer's default VS Code they stayed red while every file equalled the blocks in the README.

**Why:** the mark comes from a file the Salesforce extension writes when a window opens, not from your code. **The deploy** and **the page** were not read with it there.

**Fix:** none, if your files match the blocks in the README.
