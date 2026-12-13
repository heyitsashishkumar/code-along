# 007 · On a real Salesforce page

The code at the end of **video 7** of *LWC & Apex from Zero: Code Along*, "Put Your Component on a Real Salesforce Page". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

Video: [#7 · LWC: Put Your Component on a Real Salesforce Page](https://youtu.be/uKm8JH014Io)

## What you built

`customerCard` from video 6 is now **exposed**, so Lightning App Builder lists it. You placed it on a new page, **Customer Desk**, and gave that page its own tab in the Sales app.

Only `customerCard.js-meta.xml` changed in the project, lines 4 to 7. It now has eight lines:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<LightningComponentBundle xmlns="http://soap.sforce.com/2006/04/metadata">
    <apiVersion>68.0</apiVersion>
    <isExposed>true</isExposed>
    <targets>
        <target>lightning__AppPage</target>
    </targets>
</LightningComponentBundle>
```

Two underscores in `lightning__AppPage`. `customerCard.html` and `customerCard.js` are as in video 6 (ignore the `__tests__` folder until video 82).

**The Customer Desk page is not in this folder.** You make it by clicking in App Builder, so it lives in your org, not in the project. The steps are below.

## Deploy it

Do this inside your `miller-desk` project, connected to your org as `desk-org` (video 5). If you open this folder instead (File, Open Folder), connect it first with `SFDX: Authorize an Org`, as in video 5.

1. Open `customerCard.js-meta.xml` and **click inside the code**. The deploy command only shows when your cursor is in your code.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `deploy this` and choose **SFDX: Deploy This Source to Org**.
4. Wait for the box at the bottom right: **SFDX: Deploy This Source to Org succeeded.**

Or, in the terminal, from inside this folder:

```bash
sf project deploy start --source-dir force-app --target-org desk-org
```

## Make the Customer Desk page

1. In your playground, click the gear at the top right, then **Setup**. It opens in a new tab.
2. In Setup's search box, type `app builder` and click **Lightning App Builder**, the one under User Interface.
3. Click **New**. The page type **App Page** is chosen already. Click **Next**.
4. Type the label `Customer Desk`. Click **Next**.
5. Pick the template **One Region**. Click **Done**. App Builder opens with one slot, "Add Component(s) Here".
6. In the Components list on the left, open **Custom** and drag `customerCard` into the slot. Don't see it? Read "customerCard is not in Custom" in [TROUBLESHOOTING.md](TROUBLESHOOTING.md).
7. Click **Save**.
8. Click **Activation...**. On the **Lightning Experience** tab choose **Sales**, click **Add page to app**, then **Save**.
9. Open the Sales app: click the nine dots at the top left, then **Sales** (not Salesforce Chatter, just above it). Your playground opens on Playground Starter, and the page isn't in that app.

If you opened App Builder before you deployed, the Custom list stays empty: save the page first, then reload (see TROUBLESHOOTING).

## What you should see

- In Sales, a **Customer Desk** tab after Home.
- On that tab, Ryan Walker's card: **Ryan Walker** and **Walker Logistics, Austin**.

## The small task: try it first

1. In `customerCard.html`, change `Walker Logistics, Austin` to `Walker Logistics, Austin, Texas`. Save and deploy.
2. Reload your Customer Desk tab (**Ctrl+R** or **F5** on Windows, **Cmd+R** on a Mac). Did it change? Write yes or no.
3. Do a hard refresh (**Ctrl+Shift+R** or **Ctrl+F5** on Windows, **Cmd+Shift+R** on a Mac). Did it change now?
4. Put `Austin` back. Deploy. Hard refresh again.

### The answers

Only look after you've tried it.

- A plain reload still shows `Austin`. Your browser keeps a saved copy of the card.
- A hard refresh skips that saved copy and shows `Austin, Texas`.
