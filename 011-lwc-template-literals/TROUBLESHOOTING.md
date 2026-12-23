# Troubleshooting · video 11

Find what you see below. Each section says what you see, why, and what to do.

## The page shows `Hello, ${this.firstName} ${this.lastName}!`

**What you see:** you deployed and did a hard refresh. The second line shows your code, letter for letter, and never changes when you type. There is no error box, toast or message.

**Why:** line 10 of `customerName.js` is between plain quotes (`'`), not backticks. Between plain quotes, `${ }` is only text.

**Fix:** delete each `'` on line 10, then type a backtick (`` ` ``) in its place. Delete first: your VS Code may wrap a selected quote in backticks instead of replacing it (not checked in a default VS Code). Save, deploy, hard refresh.

## The page shows `Hello, {this.firstName} {this.lastName}!`

**What you see:** the line shows the curly braces and the names, with no error.

**Why:** a `$` is missing before each `{`.

**Fix:** put a `$` before each `{` on line 10, so it reads `${this.firstName}` and `${this.lastName}`. Save, deploy, hard refresh.

## "A Component Error has occurred!" and "firstName is not defined"

**What you see:** after the deploy and a hard refresh, a pink bar says **A Component Error has occurred!**. Under "Message" a boxed field says `firstName is not defined`, and "Component Descriptor" shows the same words. Behind it the page shows only "Hello, Ryan!" and the Customer name box.

**Why:** inside `${ }` you left out `this.`, as in `${firstName}`.

**Fix:** write `${this.firstName}`. Save, deploy, hard refresh.

## Can't find the backtick key

It is top left, under Esc. On some keyboards it sits beside the left Shift. We didn't check other keyboard layouts (the video draws a US one). If you can't find it, ask under the video and say which keyboard you have.

## Two `}` at the end of the file, and red

**What you see:** the JavaScript ends with `}` on line 11 and another `}` on line 12 after the getter, and VS Code shows red.

**Why:** when you pressed Enter after `get greeting() {`, VS Code had already put line 11's `}` there, and you typed one more.

**Fix:** delete one. Inside line 10, the backtick and `}` VS Code adds are typed over, never doubled.

## Red under line 3 when the HTML joins the names

**What you see:** with `<p>Hello, {firstName + ' ' + lastName}!</p>` on line 3, VS Code draws a red wavy line under `{firstName + ' ' + lastName}`. The Problems panel says: "Invalid expression {firstName + ' ' + lastName} - LWC1060: Template expression doesn't allow BinaryExpression".

**What our org does:** the deploy succeeds (API version 68) and the page shows "Hello, Ryan Walker!". Orgs take this join since Spring '26 (Salesforce's guide, "Template Expressions": apiVersion 66.0 or later), and VS Code hasn't caught up, so this red is out of date.

**Fix:** don't keep the line. Select line 3 and type `<p>{greeting}</p>` over it, and use the getter.

## Deploy failed: LWC1535 ... LWC1210 ... "must be increased to at least 66"

**What you see:** the red box says **Deploy completed with errors**, and the Output shows:

```text
LWC1535: Unexpected plugin compilation error: Plugin - lwc, Hook - transform, Cause - Invalid expression {firstName + ' ' + lastName} - LWC1210: Template expression doesn't allow BinaryExpression. The current component API version (65) is insufficient and must be increased to at least 66 for this type of expression. (3:8)
```

**Why:** the HTML joins values, and your project's component is below API version 66. (The text before `LWC1210` is a wrapper; `(3:8)` is line 3, column 8.)

**Fix:** use a getter, as in this folder. It works in any project.

## Red under the class's `}` while typing the getter

It's normal. While `get greeting() {` is half typed, VS Code shows red (the class's `{`, a wavy line under the last `}`, a line through `event`). It all goes when line 11's `}` is typed, before you save.

## Red for a moment while swapping quotes for backticks

Once you type the first backtick, the text has no end, so VS Code shows 2 errors. They go within half a second of the second backtick.

## A stray `p></p>` after `<p>{greeting}</p>`

**What you see:** line 3 ends `<p>{greeting}</p>p></p>`, with 1 error.

**Why:** your VS Code adds `</p>` after `<p>`, and `{` adds `}`. The `}` you type steps over the added one, but the `</p>` you type leaves a stray `p></p>`.

**Fix:** delete the extra `p></p>`.

## "Hello, Walker!" when the First name box is empty

That's right. The double space shows as one. The small task's line shows "Walker," with a stray comma: also right, and video 12 answers it with another message.

## My change doesn't show after a deploy

Do a hard refresh: **Ctrl+Shift+R** on Windows, **Cmd+Shift+R** on a Mac. Check that the toast said "SFDX: Deploy This Source to Org succeeded."
