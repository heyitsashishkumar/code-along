# Troubleshooting · video 7

Find what you see below. Each section says what you see, why, and what to do.

## "customerCard is not in Custom"

**What you see:** in App Builder's Components list on the left, **Custom (0)** says "No components available." and `customerCard` isn't there.

**Why:** one of three things.
- `customerCard.js-meta.xml` doesn't say `isExposed` true and name a target (`lightning__AppPage`), so App Builder hides the component.
- You haven't deployed the meta file yet.
- You opened App Builder before you deployed. App Builder reads its list of components once, when it opens, so the list never changes while it stays open.

**Fix:**
1. Check the meta file has both: `<isExposed>true</isExposed>` and `<target>lightning__AppPage</target>`.
2. Deploy it and wait for "SFDX: Deploy This Source to Org succeeded."
3. Back in App Builder, **save the page first** (click **Save**; if a Page Saved box appears, click **Not Yet**).
4. Then reload the tab. **Custom (1)** now lists `customerCard`.
5. Still missing? Do a hard refresh (see "My change doesn't show after a reload").

## "Reload site?" over an unsaved page

**What you see:** you reload the App Builder tab before you ever saved the new page, and your browser asks "Reload site?" with "Changes you made may not be saved." and two buttons, **Cancel** and **Reload**. Your browser may word it differently.

**Why:** the page you made in App Builder isn't saved yet. **Reload** throws it away.

**Fix:** click **Cancel**. Your page stays as it was. Click **Save** first, then reload. If you clicked Reload by mistake, the page is gone: make it again (New, App Page, label `Customer Desk`, One Region, Done).

## No Customer Desk tab in Sales

**What you see:** you open Sales and there's no Customer Desk tab after Home.

**Why:** saving keeps the page. Activation is what puts it in an app as a tab. Or you're looking at the wrong app: your playground opens on Playground Starter, and Playground Starter isn't offered in the Activation list.

**Fix:**
1. In App Builder, click **Activation...** (top right).
2. Open the **Lightning Experience** tab and choose **Sales**. Is Customer Desk listed? If not, click **Add page to app**.
3. Click **Save**. "Activation successful." shows in the toolbar.
4. Open the Sales app: click the nine dots at the top left, then **Sales**. Be careful: **Salesforce Chatter** is in that panel too. No Sales there? Click **View All**.

## My change doesn't show after a reload

**What you see:** you changed the code and deployed, then reloaded the Customer Desk tab, and it still shows the old text.

**Why:** your browser keeps a saved copy of the card. A plain reload uses it.

**Fix:** do a hard refresh, which skips the saved copy:
- Windows: **Ctrl+Shift+R** or **Ctrl+F5**
- Mac: **Cmd+Shift+R**

(The plain reload is **Ctrl+R** or **F5** on Windows, **Cmd+R** on a Mac. On some laptops F5 needs the Fn key.)

## Deploy failed after changing the meta file: `lightning_AppPage is not a valid TARGETS`

**What you see:** a red box says "Deploy completed with errors. Check output for details." and the Output opens by itself on the channel **Salesforce Metadata**. It shows:

```text
=== Deploy Errors (1) ===
ERROR: <your path>/force-app/main/default/lwc/customerCard/customerCard.js: lightning_AppPage is not a valid TARGETS
```

Your path will look different. There is no line or column.

**Why:** read it in parts, as in video 6.
- Code: none this time.
- Words: `lightning_AppPage is not a valid TARGETS`. The target has one underscore. It needs two.
- Where: no line and column, only a path that ends `customerCard.js`. But the JavaScript file has no targets. The meta file, `customerCard.js-meta.xml`, does. So the mistake is in the meta file's `<target>` line.

**Fix:** in `customerCard.js-meta.xml`, line 6, type the second underscore so it reads `<target>lightning__AppPage</target>`. Save and deploy again. It says succeeded.

## Deploy failed after changing the meta file: `must be terminated by the matching end-tag "</targets>"`

**What you see:** the deploy fails with two errors, one after the other:

- "Error parsing file: LWC Metadata Xml Parser: ParseError at [row,col]:[7,3]"
- "XML parse error: ParseError at [row,col]:[7,3]"

Each is followed by:

```text
Message: The element type "targets" must be terminated by the matching end-tag "</targets>".
```

These are the words the `sf project deploy start` command prints. VS Code's Output may show them a little differently, and any path in it will look different on your computer.

**Why:** the closing tag `</targets>` is missing. The file reads `<targets>` and its `<target>` line, but never closes `targets`. `[7,3]` is row 7, column 3: the `</LightningComponentBundle>` line, where the reader noticed.

**Fix:** add `</targets>` on its own line, right under the `<target>` line and above `</LightningComponentBundle>`, as on the video's card:

```xml
    <targets>
        <target>lightning__AppPage</target>
    </targets>
```

Save and deploy again.

## Still stuck?

Comment under the video with:
- the exact error, copied word for word (or a screenshot);
- the video number (7);
- whether you use Windows or a Mac.

Never post your password or your username.
