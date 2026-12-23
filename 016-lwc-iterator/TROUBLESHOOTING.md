# Troubleshooting · video 16

Find what you see below. Each section says what you see, why, and what to do. Where it matters, it says which words come from **VS Code** (the editor's own marks and the Problems list) and which come from **the deploy** (the box at the bottom right, and the Output).

## Red under the key: LWC1066

**What you see:** line 4 reads `<li key={it.index}>`.

- **VS Code:** a red wavy line under `key={it.index}`. In the Problems list (Ctrl+Shift+M on Windows, Shift+Cmd+M on a Mac): `LWC1066: Invalid key value for element <li>. Key cannot reference iterator index` `[Ln 4, Col 17]`. If your VS Code shows no red under the key, the deploy still fails.
- **The deploy:** fails with `LWC1066: Invalid key value for element <li>. Key cannot reference iterator index (4:17)`. `(4:17)` is line 4, column 17. The page keeps the last good version.
- **The LWC guide says:** "You can't use index as a value for key."

**Why:** a place changes when the list changes. An id stays with its product.

**Fix:** use the item's id: `key={it.value.id}`. Save, deploy, hard refresh.

## "Best seller" is glued to the name

**What you see:** the page shows `Best seller:Steel racks - $12,000`, with no space after the colon.

**Why:** the space after the colon is missing. VS Code marks nothing and the deploy succeeds.

**Fix:** type the space inside the inner template: `>Best seller: </template>`. Line breaks between tags add no space on the page.

## No Best seller anywhere

**What you see:** the page shows the three lines, and "Best seller" isn't there. VS Code marks nothing and the deploy succeeds.

**Why:** line 5 says `lwc:if={first}`, without `it.`.

**Fix:** write `lwc:if={it.first}`.

## Best seller comes after the name

**What you see:** the page shows `Steel racks - $12,000Best seller:`.

**Why:** the inner template was typed under `{it.value.text}`.

**Fix:** move it above, so line 5 is the inner template and line 6 is `{it.value.text}`.

## "Best seller:" alone, and the other lines empty

**What you see:** the page shows `Best seller:` alone on the first line, and the second and third lines are empty. VS Code marks nothing and the deploy succeeds.

**Why:** one of two slips.

- Line 6 says `{it.text}`. The item is one step further in: `{it.value.text}`.
- Line 3 says `iterator:it={products}`. The getter is `labels`, so `iterator:it={labels}`. (Here only the first line shows, "Best seller:" alone.)

**Fix:** put `{it.value.text}` on line 6 and `{labels}` on line 3. Save, deploy, hard refresh.

## A Component Error box

**What you see:** the page shows "A Component Error has occurred!" with a message such as `Cannot read properties of undefined (reading 'id')`, or `(reading 'text')`. VS Code marks nothing and the deploy succeeds.

**Why:** line 4 still says `key={label.id}`, or line 6 still says `{label.text}`. With iterator there is no `label`. `(reading 'id')` is the key on line 4; `(reading 'text')` is line 6 on its own.

**Fix:** both lines say `it.value`: `key={it.value.id}` and `{it.value.text}`.

## LWC1044: for:each and for:item…

**What you see:** you left `for:item="label"` on line 3, beside `iterator:`.

- **VS Code:** `LWC1044: for:each and for:item directives should be associated together.` `[Ln 3, Col 9]`.
- **The deploy:** fails with the same words and `(3:9)`. The page keeps the last good version.

**Fix:** delete `for:item="label"`. Iterator needs no `for:item`.

## LWC1055: All attributes name should be all lowercase

**What you see:** a capital letter in the sticker's name, such as `iterator:myIt`.

- **VS Code:** `LWC1055: iterator:myIt={labels} is not valid attribute for template. All attributes name should be all lowercase.` `[Ln 3, Col 19]`.
- **The deploy:** fails with the same words and `(3:19)`.
- **The LWC guide says:** "iteratorname must be lowercase."

**Fix:** use small letters for the name: `it`, on line 3 and everywhere you use it.

## LWC1034 under the key

**What you see:** the quote marks VS Code added were left in: `key="{it.value.id}"`.

- **VS Code:** `LWC1034: Ambiguous attribute value key="{it.value.id}".` `[Ln 4, Col 17]`. (The row is cut off after that.)
- **The deploy:** succeeds, and the page shows the three lines.

**Fix:** delete the quote marks anyway. Quote marks left in `lwc:if="{it.first}"`: VS Code marks nothing, the deploy succeeds and the page is right; delete those too, so your file matches this folder.

## `key={it.value}` looks right

**What you see:** the page is right. VS Code marks nothing and the deploy succeeds.

**Why not:** the LWC guide says: "The key must be a string or a number, it can't be an object." `it.value` is the whole item, an object.

**Fix:** use `{it.value.id}`.

## VS Code added quote marks or a closing tag

Your VS Code may do this as you type:

- `iterator:it=`, `key=` and `lwc:if=` each add `""` after the `=`. One Backspace removes both, then type the curly braces.
- A `>` adds `</li>` or `</template>`. Don't type them. Pressing Enter between `{it.value.id}>` and `</li>` puts `</li>` on line 6.

## A stray `>` after `</li>`

**What you see:** line 4 ends `<li key={it.value.id}></li>>`, or line 6 reads `</li>>`.

**Why:** you typed `<` over a selected line. VS Code wraps a selection in `<` and `>`.

**Fix:** delete the extra `>`. Next time, press Backspace right after selecting, before you type.

## Hard refresh, or a plain reload?

Either showed the new deploy for us. The video keeps the hard refresh, as in videos 7 to 15: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac.

## Still stuck?

Comment under the video with:
- the exact error, copied word for word (or a screenshot);
- the video number (16);
- whether you use Windows or a Mac.

Never post your password or your username.
