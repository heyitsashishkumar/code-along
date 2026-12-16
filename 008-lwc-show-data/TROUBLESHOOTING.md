# Troubleshooting · video 8

Find what you see below. Each section says what you see, why, and what to do.

## The deploy says succeeded, but the page says "Hello, !"

**What you see:** you changed the field and deployed. The box says **SFDX: Deploy This Source to Org succeeded.** In the browser, after a hard refresh, the page says `Hello, !` with nothing after the comma. There is no red anywhere, in VS Code or on the page.

**Why:** this is Emma's mistake in the video. She changed the field's **name**, not its value:

```js
    Ryan = 'friend';
```

The HTML still asks for `{name}`. The class no longer has a field called `name`, so the curly braces find nothing and show an empty blank. That's not an error, so nothing is flagged. VS Code shows 0 errors, 0 warnings.

**Fix:** the name goes on the left, the value on the right, inside the quotes. In `customerGreeting.js`, line 4:

```js
    name = 'Ryan';
```

Save, deploy, then do a hard refresh. It says `Hello, Ryan!`. The HTML never changed.

## `{Name}` with a capital N: "Hello, !" and no error

**What you see:** the HTML says `<p>Hello, {Name}!</p>` and the field is `name = 'Ryan';`. It deploys, and after a hard refresh the page says `Hello, !`. No error. VS Code's Problems says "No problems have been detected in the workspace."

**Why:** names are case-sensitive. The curly braces show the field with exactly that name, letter for letter, capitals too. `Name` is not `name`, so nothing matches and the blank stays empty.

**Fix:** make the name in the braces and the field's name the same, letter for letter: `{name}` in the HTML, `name = 'Ryan';` in the JavaScript. Save, deploy, hard refresh.

## `let` or `const` before a field

**What you see:** you wrote the field with `let` or `const`:

```js
    let name = 'Ryan';
```

VS Code underlines it in red before you deploy, and the tab turns red with **3** problems. With `let`, they are:

- "Unexpected token. A constructor, method, accessor, or property was expected." `ts(1068)`, line 4, column 5
- "LWC1007: ... Unexpected token (4:8)" `lwc(1007)`, line 4, column 9 (the file's path comes before "Unexpected token")
- "Declaration or statement expected." `ts(1128)`, line 5, column 1

If you deploy anyway, it fails with:

```text
LightningComponentBundle Error LWC1503: Parsing error: Unexpected token (4:8) (4:8)
```

With `const name = 'Ryan';` the VS Code problems read "The 'const' modifier can only be used in TypeScript files." `ts(8009)`, "LWC1007: ... Unexpected token (4:10)" and "A class member cannot have the 'const' keyword." `ts(1248)`. The deploy fails with:

```text
LWC1503: Parsing error: Unexpected token (4:10) (4:10)
```

**Why:** read the numbers in brackets: `(4:8)` is line 4, column 8. That's the word `name`, right after `let `. A field inside a class's braces is just a name, an `=` and a value. A class field takes neither `let` nor `const`. (`let` and `const` are for variables inside a method or at the top of a file.)

**Fix:** delete `let ` or `const ` so line 4 reads `    name = 'Ryan';`. Save and deploy again.

## My change doesn't show after a reload

**What you see:** you changed the code and deployed, then reloaded the Customer Desk tab, and it still shows the old greeting.

**Why:** your browser keeps a saved copy of the page's code. A plain reload sometimes uses it. (Sometimes it doesn't, so don't rely on it.)

**Fix:** do a hard refresh, which skips the saved copy:
- Windows: **Ctrl+Shift+R** or **Ctrl+F5**
- Mac: **Cmd+Shift+R**

## "customerGreeting is not in Custom"

**What you see:** in App Builder's Components list on the left, **Custom** doesn't list `customerGreeting`. (It should say **Custom (2)**: `customerCard` and `customerGreeting`.)

**Why:** one of three things.
- `customerGreeting.js-meta.xml` doesn't say `<isExposed>true</isExposed>` and name a target (`lightning__AppPage`). The generated file says `false`, so App Builder hides the component.
- You haven't deployed the component yet.
- You opened App Builder before you deployed. App Builder reads its list of components when it opens.

**Fix:**
1. Check the meta file has both: `<isExposed>true</isExposed>` and `<target>lightning__AppPage</target>` (two underscores).
2. Deploy and wait for "SFDX: Deploy This Source to Org succeeded."
3. Back in App Builder, save the page, then reload the tab: **Ctrl+R** or **F5** on Windows, **Cmd+R** on a Mac. Custom lists `customerGreeting`.
4. Still missing? Do a hard refresh.

## I dropped it, and nothing happened

**What you see:** you dragged `customerGreeting` onto the page and it didn't land.

**Why:** the drop only works on Ryan's card itself. Below the card, nothing drops.

**Fix:** drag it onto the **lower half of Ryan's card**. A green line shows under the card. Let go there. `Hello, Ryan!` appears in small type under the card.

## A pop-up in App Builder

**What you see:** a pop-up at the bottom right, "Stay ahead of incidents", with **Dismiss** and **Get Started**.

**Fix:** click **Dismiss**.

## Still stuck?

Comment under the video with:
- the exact error, copied word for word (or a screenshot);
- the video number (8);
- whether you use Windows or a Mac.

Never post your password or your username.
