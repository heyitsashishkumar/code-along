# Troubleshooting · video 9

Find what you see below. Each section says what you see, why, and what to do.

## Typing changes nothing, and no error

**What you see:** you deployed and did a hard refresh. The box is there and you can type in it, but the greeting stays `Hello, Ryan!`. There is no error box or message on the page, and the deploy said **succeeded**.

**Why:** two things cause this. Check both.

1. **`this.` is missing in the handler.** This is what Emma shows in the video. She deletes `this` and its dot, so line 7 of `customerGreeting.js` reads:

   ```js
           name = event.target.value;
   ```

   Without `this.`, `name` is not your field. It's a different name, one the browser already has. The field keeps `Ryan`, so the page does too. VS Code only draws a line through `name`. It shows 0 errors, 0 warnings, and the deploy succeeds.
2. **The name after `onchange` doesn't match your method's.** `onchange={handleNameChang}` deploys, and the box takes your letters, but the greeting stays `Hello, Ryan!`, with no error.

**Fix:** put `this.` back on line 7, and match the two names letter for letter, capitals too:

```js
        this.name = event.target.value;
```

```html
    <lightning-input label="Customer name" onchange={handleNameChange}>
```

Save, deploy, then do a hard refresh. Type a name: the greeting follows each key.

## Forgot `this.` before `city`

**What you see:** in the small task, you wrote `city = event.target.value;` with no `this.`. It deploys, the City box takes your letters, but the greeting stays `Hello, Ryan from Austin!`. The page shows no error, toast or bar.

**Fix:** `this.city = event.target.value;`. Save, deploy, hard refresh. Typing Boston then gives `Hello, Ryan from B!`, and ends at `Hello, Ryan from Boston!`.

## Emma's mistake: `{this.name}` in the HTML

**What you see:** you typed `this.` inside the HTML's curly braces, so line 2 reads:

```html
    <p>Hello, {this.name}!</p>
```

VS Code warns you before you deploy. It draws a red line under `Hello, {this.name}`, and the tab and the status bar show 1 error. The Problems panel says:

- "Invalid expression {this.name} - LWC1060: Template expression doesn't allow ThisExpression" (line 2, column 8)

If you deploy anyway, the red box says **Deploy completed with errors. Check output for details.** The Output opens by itself and shows `=== Deploy Errors (1) ===`, then one long line, which wraps over several lines:

```text
ERROR: <the path to your project>/force-app/main/default/lwc/customerGreeting/customerGreeting.html: LWC1535: Unexpected plugin compilation error: Plugin - lwc, Hook - transform, Cause - Invalid expression Hello, {this.name}! - LWC1196: Use of `this` is disallowed within template expressions. (2:8)
```

The page stays `Hello, Ryan!`.

**How to read it: from its end.**

1. **Where:** `(2:8)` is line 2, column 8. That's the `{this.name}` in the HTML.
2. **The words:** "Use of `this` is disallowed within template expressions." In plain words: no `this` inside the HTML's curly braces.
3. **The code:** `LWC1196`. Everything before it (the path, then "LWC1535: Unexpected plugin compilation error: Plugin - lwc, Hook - transform, Cause - Invalid expression Hello, {this.name}! -") is a wrapper. Skip it.

**Why:** the HTML's braces already read this copy's fields. Only the JavaScript needs `this`.

**Fix:** delete `this.` from line 2, so it reads `{name}` again:

```html
    <p>Hello, {name}!</p>
```

Save, deploy, wait for "SFDX: Deploy This Source to Org succeeded.", then do a hard refresh. Type a name: the greeting follows.

## `{name!` or a missing `}`: LWC1083

**What you see:** the HTML says `<p>Hello, {name!</p>`, with the closing `}` missing. The deploy fails with:

```text
LWC1535: Unexpected plugin compilation error: Plugin - lwc, Hook - transform, Cause - Invalid expression Hello, {name! - LWC1083: Error parsing template expression: expression must end with curly brace. (2:8)
```

**Fix:** read it from its end: `(2:8)` is line 2, column 8. Close the curly brace: `{name}`. Save and deploy again.

## Round brackets after the handler's name

**What you see:** you wrote `onchange={handleNameChange()}`, the way plain HTML does. The deploy fails with:

```text
LWC1535: ... Cause - Invalid expression {handleNameChange()} - LWC1208: Template expression doesn't allow CallExpression unless the expression is surrounded by quotes: "{handleNameChange()}" (3:44)
```

**Don't add the quotes the message suggests.** With `onchange="{handleNameChange()}"` it deploys, but when the page loads you see a pop-up, "A Component Error has occurred!", with the message "Cannot read properties of undefined (reading 'target')". The method runs while the page draws, before any key, so there is no event yet.

**Fix:** delete the round brackets and the quotes. In LWC the handler is just the method's name in curly braces: `onchange={handleNameChange}`. Save, deploy, hard refresh.

## `onchange` in quotes, as in HTML

**What you see:** you wrote `onchange="handleNameChange"` (quotes, no curly braces). The deploy fails with:

```text
LWC1043: Event handler should be an expression (3:44)
```

The same words appear for `onchange={handleNameChange>`, with the closing `}` missing.

**Fix:** use curly braces and no quotes: `onchange={handleNameChange}`. Quotes around the braces, `onchange="{handleNameChange}"`, also deploy and work, but the video deletes them, so your file matches.

## VS Code added extras

Your VS Code may add things as you type. Delete them so your file matches this folder.

- **Quotes after `=` in the HTML.** Typing `label=` adds `""` by itself, and then typing `"Customer name"` gives `label=""Customer name"`, a doubled opening quote with a red wavy line under `Customer` and `name`. After `onchange=` it adds `""` again, and a `>` you type inside them stays inside the quotes. Delete the extras so line 3 reads exactly:

  ```html
      <lightning-input label="Customer name" onchange={handleNameChange}>
  ```
- **No closing tag.** It doesn't add `</lightning-input>`. Type it on line 4. Until you do, VS Code draws a red line under `</template>` and shows 1 error.
- **A doubled `}` in the JavaScript.** Typing `(` adds `)`, and typing `{` adds `}`. When you type the last `}` of the handler, VS Code adds a second one, and the last one gets a red underline. Delete the extra `}` so the file ends with the handler's `}` and the class's `}`, as in the README.

## "Hello, !" when the box is empty

**What you see:** you emptied the box and the greeting says `Hello, !`.

**Why:** that's right. The field holds the box's text, and the box is empty, so the blank after the comma is empty too.

## My change doesn't show after a reload

**What you see:** you changed the code and deployed, then reloaded the Customer Desk tab, and it still shows the old page: no box, or the old greeting.

**Why:** your browser keeps a saved copy of the page's code. A plain reload sometimes uses it. (Sometimes it doesn't, so don't rely on it.)

**Fix:** do a hard refresh, which skips the saved copy:
- Windows: **Ctrl+Shift+R**
- Mac: **Cmd+Shift+R**

After it, the box is empty and the greeting is `Hello, Ryan!`.

## Still stuck?

Comment under the video with:
- the exact error, copied word for word (or a screenshot);
- the video number (9);
- whether you use Windows or a Mac.

Never post your password or your username.
