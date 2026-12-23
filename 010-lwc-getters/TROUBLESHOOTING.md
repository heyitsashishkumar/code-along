# Troubleshooting · video 10

Find what you see below. Each section says what you see, why, and what to do.

## Full name stays Ryan Walker when you type

**What you see:** you deployed and did a hard refresh. The First name box is there, but you type Grace and the page stays **Full name: Ryan Walker** at every key. No error, no toast, no message.

**Why:** line 6 of `customerName.js` is still the stored field, `fullName = this.firstName + ' ' + this.lastName;`. A field worked out from other fields is worked out once, when the copy is made, so it never follows the box.

**Fix:** make line 6 a getter, and leave the HTML alone:

```js
    get fullName() {
        return this.firstName + ' ' + this.lastName;
    }
```

Save, deploy, wait for "SFDX: Deploy This Source to Org succeeded.", then do a hard refresh (**Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac). Type Grace: **G Walker**, **Gr Walker**, **Gra Walker**, **Grac Walker**, **Grace Walker**.

## Red under `fullName()` in the HTML: LWC1060

**What you see:** you wrote round brackets after the getter's name in the HTML, `{fullName()}`. Before you deploy, VS Code draws a red wavy line on line 2, the tab and the Explorer show 1, and the status bar says 1 error. The words, from VS Code's hover and the Problems panel:

- "Invalid expression {fullName()} - LWC1060: Template expression doesn't allow CallExpression" (line 2, column 8)

**The deploy still succeeds** ("SFDX: Deploy This Source to Org succeeded."), with the red still there. So VS Code's red is the warning. Don't ignore it.

**Fix:** the HTML reads a getter like a field. Delete the round brackets, so line 2 reads:

```html
    <p>Full name: {fullName}</p>
```

The red goes at the moment you delete them. Save, deploy, hard refresh.

## A Component Error has occurred!, t.fullName is not a function

**What you see:** you deployed the `{fullName()}` version and loaded the page. A reload is enough to show it. The page dims, and a white box opens with a pink bar, **A Component Error has occurred!**. Under "Message" it says:

```text
t.fullName is not a function
```

"Component Descriptor" says the same words, and "Stack Trace" is collapsed. Behind the box, and after you close it, the page shows **Hello, Ryan!** and the Customer name box, but no **Full name** and no First name box.

**How to read it: from its end.** `fullName is not a function` is the part to read. A getter isn't a function you call: the page reads it like a field. The `t.` before it is only the page's own name for this copy of the component. Don't look for a `t` in your code.

**Fix:** delete the round brackets from line 2 of the HTML (see the section above). Save, deploy, hard refresh.

## Full name: and nothing after it

**What you see:** the page says **Full name:** and nothing follows. The deploy succeeded and there is no error.

**Why:** the getter has no `return`. A getter that doesn't give a value back gives nothing.

**Fix:** put `return` in front of the join:

```js
        return this.firstName + ' ' + this.lastName;
```

Save, deploy, hard refresh.

## The page shows the getter's code

**What you see:** the page says:

```text
Full name: fullName(){return this.firstName+" "+this.lastName}
```

**Why:** `get` is missing in front of the method's name, so `fullName() { ... }` is an ordinary method. The page reads it like a field and prints the method itself.

**Fix:** write `get` in front: `get fullName() {`. Save, deploy, hard refresh.

## A Component Error has occurred!, firstName is not defined

**What you see:** the page dims and the box says **A Component Error has occurred!**. Under "Message", and under "Component Descriptor", it says:

```text
firstName is not defined
```

**Why:** inside the getter you wrote `return firstName + ...` with no `this.`. Without `this.`, `firstName` isn't your field.

**Fix:** `this.firstName` and `this.lastName`, as in video 9:

```js
        return this.firstName + ' ' + this.lastName;
```

Save, deploy, hard refresh.

## Initials wrong

**What you see:** in the small task, the page says something other than **Initials: RW**.

- The first letter is `charAt(0)`, not `charAt(1)`: JavaScript counts letters from zero. `charAt(1)` gives the second letter.
- Both letters come from `this`: `this.firstName.charAt(0) + this.lastName.charAt(0)`.
- In the HTML it's `{initials}`, with no round brackets.
- After typing Grace the page says **Initials: GW** from the first key, because the first letter of the first name is the first thing you typed.
- If you empty the First name box, the page says **Initials: W**. That's right: the first name is empty, so it has no first letter.

## customerName isn't under Custom in App Builder

**What you see:** in Edit Page, you search `customer` and `customerName` isn't listed under **Custom**.

**Why and fix:** the component must be exposed and deployed. In `customerName.js-meta.xml`, `<isExposed>` is `true` and `<target>lightning__AppPage</target>` is inside `<targets>`. Save, deploy, wait for "succeeded", then reload App Builder. When it works, **Custom (3)** lists `customerCard`, `customerGreeting` and `customerName`.

## I dropped it and nothing happened

**What you see:** you dragged `customerName` onto the page and it didn't land.

**Why:** it only drops where the page shows a green tint. Drag it over the greeting's **Customer name** box: the whole region tints light green and a green line shows under the box. Far below the content, in the empty canvas, nothing tints and nothing drops.

**Fix:** drop it on the greeting's Customer name box, at the green line. When it lands, you see **Full name: Ryan Walker** and the **First name** box in a blue frame. Then Save.

## Red under the class's `}` and a line through `event` while typing the getter

**What you see:** you typed `get fullName() {` and VS Code shows 3 errors: red under the class's last `}`, and a line through `event` in the handler.

**Why:** the getter's brace is open, so the rest of the file doesn't make sense yet. Nothing is wrong with your handler.

**Fix:** keep typing. The errors go when you type the getter's own closing `}` on line 8. After you save, the file has thirteen lines and the status bar says 0 errors, 0 warnings.

## VS Code added quotes, a `</p>` or a `}`

Your VS Code may add things as you type. Delete them so your files match this folder.

- **A stray `p></p>`.** Typing `<p>` adds `</p>` by itself. If you then type `</p>` after the text, line 2 reads `<p>Full name: {fullName}</p>p></p>`. Delete the extra `p></p>`.
- **Quotes after `=` in the HTML.** Typing `label=` adds `""`, and then typing `"First name"` gives `label=""First name"`, with red under it. After `onchange=` it adds `""` again, and a `{` you type inside them adds `}`, and the `>` lands inside the quotes: `onchange="{handleFirstNameChange}>"`. Delete the extras so line 3 reads exactly:

  ```html
      <lightning-input label="First name" onchange={handleFirstNameChange}>
  ```
- **No closing tag.** It doesn't add `</lightning-input>`. Type it on line 4. Until you do, VS Code draws a red line under `</template>` and shows 1 error.
- **A doubled `}` in the JavaScript.** Typing `(` adds `)` and typing `{` adds `}`. When you type the last `}` of the getter or the handler, VS Code adds a second one and the last gets a red underline. Delete the extra `}`.

## My change doesn't show after a reload

**What you see:** you changed the code and deployed, then reloaded the Customer Desk tab, and it still shows the old page.

**Why:** your browser keeps a saved copy of the page's code, and a plain reload sometimes uses it.

**Fix:** do a hard refresh:
- Windows: **Ctrl+Shift+R**
- Mac: **Cmd+Shift+R**

## Still stuck?

Comment under the video with:
- the exact error, copied word for word (or a screenshot);
- the video number (10);
- whether you use Windows or a Mac.

Never post your password or your username.
