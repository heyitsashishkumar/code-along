# Troubleshooting · video 17

Find what you see below. Each section says what you see, why, and what to do. Where it matters, it says which words come from **VS Code** (the editor's own marks and the Problems list) and which come from **the deploy** (the box at the bottom right, and the Output). Where a section quotes only the deploy, VS Code's own mark for that slip was not recorded. The numbers in brackets, such as (2:38), are line and column; yours depend on your lines.

After a failed deploy the page keeps the last good version, so an error never breaks what you had.

## Red under `iconName`: LWC1055

**What you see:** you typed `iconName="standard:contact"` in the card.

- **VS Code:** while the card is still open, the red count shows 1, under the last line's `</template>`, and nothing marks `iconName` yet. Once you close the card with `</lightning-card>`, a wavy line appears under `iconName="standard:contact"`. The Problems list says: "LWC1055: iconName="standard:contact" is not valid attribute for lightning-card. All attributes name should be all lowercase." [Ln 2, Col 38]. The row can be cut by the panel's width. Click the name, then press **Ctrl+K, Ctrl+I** (Windows) or **Cmd+K, Cmd+I** (Mac) to see the whole message.
- **The deploy:** "LWC1055: iconName="standard:contact" is not valid attribute for lightning-card. All attributes name should be all lowercase. (2:38)"

**Fix:** in the HTML it's `icon-name`: small letters, a hyphen. Select `iconName`, type `icon-name`, and the red goes at once.

## No icon, just an empty space where it should be

**What you see:** the deploy succeeds and the card shows, but with no icon: an empty space where the round tile goes, and the title still indented.

**Why:** the icon's name is wrong, with no error. Two ways that were tried: `icon-name="contact"` (no category) and `icon-name="standard:contacts"` (one letter too many). Leaving out `icon-name` altogether, or `title`, also deploys.

**Fix:** a name is a category, a colon and an icon: `standard:contact`. See "Where icon names come from" in [README.md](README.md).

## Ryan's lines under the card, not inside it

**What you see:** the deploy succeeds, and the page shows a card with just the icon and "Customer", and Ryan's two lines under it, outside, on the page.

**Why:** after you type the card's `>`, your VS Code adds `</lightning-card>` right after it, on line 2. If it stays there and line 5 has none, the card closes before Ryan's lines. Also, pressing Enter right after the `>` only accepts the suggestion; a second Enter then puts `</lightning-card>` on line 4, again before Ryan's lines.

**Fix:** delete the closing tag from line 2: with the caret after the `>`, press **Shift+End**, then **Delete**. The closing tag goes on line 5, after Ryan's lines.

## The text `</lightning-card>` on the page

**What you see:** the deploy succeeds, and the page shows the card and then the literal text `</lightning-card>` under it.

**Why:** there are two closing tags. One is probably the one VS Code added after the `>`.

**Fix:** delete the extra one, so the card is closed once, on line 5.

## `title=""Customer"`: LWC1058

**What you see:** you typed the opening quote as well as the two VS Code added, so the line reads `title=""Customer" icon-name=""standard:contact">`. The editor shows red.

**The deploy:** "LWC1058: Invalid HTML syntax: missing-whitespace-between-attributes. For more information, please visit https://html.spec.whatwg.org/multipage/parsing.html#parse-error-missing-whitespace-between-attributes (2:29)"

**Fix:** after `=`, type the value and one quote mark (`Customer"`), because VS Code already added the opening one.

## LWC1058 with `non-void-html-element-start-tag-with-trailing-solidus`

**What you see:** the card closed on itself, `<lightning-card title="Customer" icon-name="standard:contact"/>`.

**The deploy:** "LWC1058: Invalid HTML syntax: non-void-html-element-start-tag-with-trailing-solidus. For more information, please visit https://html.spec.whatwg.org/multipage/parsing.html#parse-error-non-void-html-element-start-tag-with-trailing-solidus (2:5)"

**Fix:** a card needs its closing tag after Ryan's lines. End line 2 with `>` and put `</lightning-card>` on line 5.

## LWC1058 with `closing-of-element-with-open-child-elements`

**What you see:** the button closed on itself, `<lightning-button label="Reset" onclick={handleReset}/>`, or with no closing tag.

**The deploy:** "LWC1058: Invalid HTML syntax: closing-of-element-with-open-child-elements. For more information, please visit https://html.spec.whatwg.org/multipage/parsing.html#parse-error-closing-of-element-with-open-child-elements (18:1)"

**Fix:** end the button's first line with `>` and add `</lightning-button>` on the next line.

## `onclick={handleReset()}`: LWC1535 and LWC1208

**What you see:** you added round brackets, the way plain HTML does.

**The deploy:** "LWC1535: Unexpected plugin compilation error: Plugin - lwc, Hook - transform, Cause - Invalid expression {handleReset()} - LWC1208: Template expression doesn't allow CallExpression unless the expression is surrounded by quotes: "{handleReset()}" (8:37)"

**Fix:** just the name: `onclick={handleReset}`. Don't add the quote marks the words suggest. Video 9's TROUBLESHOOTING has the same slip for `onchange`.

## `onClick` with a capital C: LWC1055

**The deploy:** "LWC1055: onClick={handleReset} is not valid attribute for lightning-button. All attributes name should be all lowercase. (8:37)"

**Fix:** `onclick`, all small letters.

## HTML's way, `onclick="handleReset()"`: LWC1043

**The deploy:** "LWC1043: Event handler should be an expression (8:37)"

**Fix:** curly braces, no quote marks and no round brackets: `onclick={handleReset}`.

## Quote marks kept: `onclick="{handleReset}"`

**What you see:** nothing wrong. The deploy succeeds and a click works.

**Why:** VS Code adds a pair of quote marks after `onclick=`. With the braces inside them, LWC still accepts it. The video writes it without the quote marks, so your file matches the one in this folder: press Backspace once after `onclick=` and the two quote marks go.

## Click, and nothing happens

**What you see:** you click Reset and the box still says 12. There is no error on the page, and the deploy said **succeeded**.

**Why:** each of these deploys and loads the page, and does nothing on a click:

- `onclick={handleRest}` or `onclick={handlereset}`: the name after `onclick=` is not the method's name letter for letter, capitals too.
- No `handleReset` method in `customerStatus.js`.
- `orderCount = 0;` with no `this.` before it. Without `this.`, `orderCount` is not your field.

**Fix:** the name after `onclick=` and the method's name must match letter for letter, and the method needs `this.orderCount = 0;`. Save both files, deploy, hard refresh.

## LWC1503 at the end of the JavaScript

**What you see:** the file ends with one `}` too many. VS Code added a `}` after ` {`, and you typed your own.

**The deploy** (in `customerStatus.js`): "[Line: 18, Col: 0] LWC1503: Parsing error: Unexpected token (18:0)"

**Fix:** delete one `}`, so the file ends with the method's `}` and the class's `}`. After ` {`, press Enter once and don't type a closing brace.

## `</lightning-button>` one line too low

**What you see:** the closing tag is two lines under the button's first line, with an empty line between.

**Why:** in your VS Code, pressing Enter right after the button's `>` accepts the one-row suggestion `</lightning-button>` and adds no line. A second Enter then leaves `</lightning-button>` one line too low.

**Fix:** after the `>`, press **Escape**, then Enter. Then type `</` and press Shift+Tab.

## Reset after emptying the box leaves it empty

**What you see:** the box was 0. You emptied it, then clicked Reset: the box stays empty and the line says "New customer".

**Why:** `orderCount` is already 0, so nothing changes and the box isn't filled again. Type a number first, then click Reset.

## LWC1503: Parsing error: Missing semicolon

**What you see:** a method typed or pasted below the class's last `}`, such as `handleReset` (or the small task's `handleTen`) one line too low.

**The deploy** (recorded when `handleReset` was typed after the class's closing brace): "LWC1503: Parsing error: Missing semicolon. (15:17)". The place in brackets depends on your line.

**Fix:** the method goes above the class's last `}`.

## ⓧ 1 in the status bar, and nothing red in your code

**What you see:** the status bar says 1 error but your files show no red line. This is VS Code, not the deploy.

**Why:** it comes from the `jsconfig.json` VS Code makes at launch, not from your code. The `customerStatus.js` and the other files are fine.

## Still the old page after the deploy

**What you see:** the deploy said **succeeded**, but the page is the old one.

**Why:** right after a deploy (about 10 seconds), even a hard refresh can show the old version once.

**Fix:** wait a few seconds, then refresh again. A plain reload about 20 seconds after a deploy showed the new page.

## Hard refresh, or a plain reload?

Either works once the new version is there; the video keeps the hard refresh: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac.

## Still stuck?

Comment under the video with:
- the exact error, copied word for word (or a screenshot);
- the video number (17);
- whether you use Windows or a Mac.

Never post your password or your username.
