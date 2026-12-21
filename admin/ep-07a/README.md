# ep-07a · Danny scrolls too much

The finished org for **The Accidental Admin, episode 7, part 1**. Start the episode from [`ep-06b`](../ep-06b/); this folder is what your org looks like at the end of part 1. Part 2 (`ep-07b`) starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Edition note:** like `ep-06b`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, 3 used (you, Tom and Lena). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`), which can never be switched off. That's fine in a scratch org. Never deploy this folder to a work org.

> **Why a new org needs two deploys:** the Installed Unit page layout shows the **Currency** field, and that field exists only once multiple currencies are on. A new org gets currencies from `settings/`, so deploy `settings/` first, then everything. One deploy would stop on the layout with `no CustomField named Installed_Unit__c.CurrencyIsoCode found`. The commands below do it in that order.

> **This folder deploys the standard Sales app.** The activation (which page Danny's phone shows) is stored on the **Sales** app, so this folder carries a copy of it: the same app and tabs as a new org's, plus one extra block, `profileActionOverrides`. If your org's Sales app has been changed (or a deploy stops on it), do card 3 by clicks instead (see "What a deploy can't do").

## What's in this folder

Everything from `ep-06b`, plus the changes marked NEW or CHANGED:

```
ep-07a/
  force-app/main/default/
    flexipages/Dealer_Phone_Page            NEW: an Account record page (a copy of Account's Grouped View Default, with the Opportunities related list above the tabs)
    objects/Account/compactLayouts/         NEW: Dealer Compact (Account Name, Phone, Type, Account Owner)
    objects/Account/recordTypes/Dealer      CHANGED: its compact layout is Dealer Compact
    applications/standard__LightningSales   NEW: the Sales app, with Dealer Phone Page activated for Sales + Phone + Dealer + Standard User
    everything else                         as in ep-06b
  README.md  TROUBLESHOOTING.md
```

There is **no new script** and **no new data**: this episode changes only how Account looks.

## What changed in EP 7a

- **Dealer Phone Page** (`Dealer_Phone_Page`): a Lightning record page for Account. It is the shape of Account's default page (header, **Related** and **Details** tabs, Activity and Chatter on the side) with one component added above the tabs: **Related List - Single**, set to **Opportunities**. Danny's phone shows the deals first.
- **Dealer Compact** (`Dealer_Compact`): a compact layout, the few key fields at the top of a record. It holds **Account Name, Phone, Type and Account Owner**, in that order. The Dealer record type's compact layout is Dealer Compact. The Direct Customer record type, and the **Primary** compact layout, stay on **System Default**. A compact layout goes with a record type, never with a profile.
- **The activation.** Dealer Phone Page is shown only for **Sales app + Phone + Dealer record type + Standard User profile**. There is **no org default** and **no app default**: Account's other pages stay as they were. That makes this the most specific tier of the three (org default, app default, app + record type + profile), so for those users on a phone it wins.
- **Not changed:** every page layout and its assignment, Opportunity, Installed Unit (no Lightning page, System Default compact layout), every record, every user.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-06b` (`copy ep-06b to ep-07a`), then the episode's changes. Open the pull request or the second commit on GitHub: green lines are what episode 7a added. On your own computer: `git diff --no-index admin/ep-06b admin/ep-07a`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-06b`](../ep-06b/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 7a's four "Try it now" cards, in order. Open Setup from the gear at the top right. Reach an object by clicking **Setup**, **Object Manager**, then typing its name in the Quick Find at the top right and clicking it (type it; pasted text doesn't filter), and don't type or paste the page's address (see ep-06b's TROUBLESHOOTING, "Insufficient Privileges"). The click paths were walked in a browser on 18 Dec 2026 as the admin, in one scratch org; a Trailhead hands-on org was not walked: if a label differs on your screen, tell us in the video's comments.

1. **Make Dealer Phone Page, with the deals above the tabs. Save it, but don't activate it.** Setup, Object Manager, **Account**, **Lightning Record Pages**, **New**, **Record Page**, **Next**, Label `Dealer Phone Page`, Object: type `Account` and pick **Account**, **Next**, the **Clone Salesforce Default Page** tab, **Account Grouped View Default**, **Done**. In the Components list on the left, drag **Related List - Single** above the **Tabs** component, then change its **Related List** from **Account Brands** to **Opportunities**. Click **Save**, then **Not Yet** (don't activate). Click **Change Preview Device**, **Phone**: a row **Opportunities** sits under the header. Back to **Desktop**. *Nothing exists until you Save. Don't use a record's gear, **Edit Page**, here: it makes a copy under another name (Account Record Page). Not sure the drop worked? Check that only one Related List - Single was added. A hands-on org's list of default pages was not walked: pick the Grouped View (or the closest) one.*
2. **Make Dealer Compact, and give it to the Dealer record type. Then reload Pennine.** Object Manager, **Account**, **Compact Layouts**, **New**, Label `Dealer Compact`, add **Account Name** first, then **Phone**, **Type**, **Account Owner**, **Save**. Back at Compact Layouts, **Compact Layout Assignment**, **Edit Assignment**. Leave the Primary on **System Default**. Under **Record Type Overrides** click **Dealer**'s row (there's no tick box), set **Compact Layout to Use** to **Dealer Compact**, **Save**. Open **Pennine Pumps** (not in the list? type `Pennine` in the Search box at the top) and reload. *You should see: Pennine's header has three boxes; Brookfield Water's still has the usual six or more.* *No Dealer record type? It's episode 6, part 1's "Try it now".*
3. **Activate Dealer Phone Page for the Sales app, on phones, for dealers and Standard User.** Object Manager, **Account**, **Lightning Record Pages**, **Dealer Phone Page**, **Edit**, **Activation...**, the **App, Record Type, and Profile** tab, **Assign to Apps, Record Types, and Profiles**. Pick **Sales**, **Next**, **Phone**, **Next**, **Dealer**, **Next**, **Standard User**, **Next**, **Review Assignments**, **Save**. *Not the gear's Edit Page: it makes a new copy. Phone only: on a desk nothing changes. Pick the Sales app, not a console app. No Sales app in your list? Pick the app you use, and look that one up on card 4. Your own phone keeps the usual page: you're a System Administrator, and this page is for Standard User.*
4. **Look up the page for Sales, Dealer and Standard User. Then try Kestrel Service.** Object Manager, **Account**, **Lightning Record Pages**, **View Page Assignments**, **Look Up an Assignment**, App **Sales**, Record Type **Dealer**, Profile **Standard User**, **Find Page**. Again with App **Kestrel Service**. *You should see: Sales, Phone: Dealer Phone Page (App, Record Type and Profile Assignment); Sales, Desktop: System Default; Kestrel Service: System Default on both.*

**What a hands-on org does differently** (not tested here): one currency, no record pages and no custom compact layouts to start with, and its own list of apps and default pages, so the cards work as written once episode 6's Dealer record type exists. A console app's system default page can beat an org default.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder, deploy in two steps, assign, load, run the six scripts and set the time zone, as below.
- **The org you already have** (your `kestrel` org from `ep-06b`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-07a
sf org create scratch --definition-file config/project-scratch-def.json --alias kestrel --set-default --duration-days 30
sf project deploy start --source-dir force-app/main/default/settings
sf project deploy start
sf org assign permset --name Kestrel_Practice
sf data import tree --plan data/plan.json
sf apex run --file scripts/rename-admin-user.apex
sf apex run --file scripts/add-deals.apex
sf apex run --file scripts/add-users.apex
sf data update record --sobject Organization --where "Name='Kestrel Industrial'" --values "TimeZoneSidKey=America/Chicago"
sf apex run --file scripts/give-tom-access.apex
sf apex run --file scripts/set-account-types.apex
sf apex run --file scripts/set-deal-types.apex
sf org open
```

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-07a`.) In order:

1. **Create** the org.
2. **Deploy the settings first**: multiple currencies with GBP and EUR, the fiscal year, the login policy, the business hours and the holiday.
3. **Deploy everything**: the roll-ups, Covered Unit, the layouts, the two Account record types, the Opportunity sales processes and record types, the profile changes, **and this episode's three additions: Dealer Phone Page, Dealer Compact (on the Dealer record type) and the Sales app with the activation**. It ends with `Status: Succeeded`.
4. **Assign** the `Kestrel_Practice` permission set to yourself.
5. **Load** Brookfield Water, its four units, the contract and its three Covered Units. Only once, or you'll get a second of each.
6. **Rename** yourself to Owen Hartley.
7. **Add the deals**: Brookfield Water - pumps and Pennine Pumps - Manchester.
8. **Add the users**: Tom and Lena, and your own time zone.
9. **Set the company's default time zone** to Chicago.
10. **Give Tom the permission set.** It prints `Gave Tom Ashworth the Installed Unit Access permission set`.
11. **Set the account types.** It prints `Made Brookfield Water a Direct Customer, Type Customer` and `Added Pennine Pumps, a Dealer owned by Tom`.
12. **Set the deal types.** It prints `Changed 1 deal(s). Pennine's is a Dealer Deal on Pennine Pumps, and Brookfield's is a Direct Deal`.
13. **Open** the org.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 6, part 2 (`ep-06b`). From **this** folder:

```bash
cd code-along/admin/ep-07a
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. It ends with `Status: Succeeded`. The page, the compact layout, the Dealer record type's change and the Sales app go in one deploy.
- **There is no script to run** in this episode. **Never load `data/` into this org**, and don't run the other scripts: your org already has their work.
- Did the by-clicks cards instead? You have the page, the layout and the activation already. Run the deploy only if you want this folder's exact settings: it finds them by name (`Dealer Phone Page`, `Dealer Compact`) and updates them. It also replaces your Sales app's file with this folder's copy.

### What a deploy can't do

- **Profiles other than Standard User.** The activation in this folder names **Standard User** only. In the video's wizard you pick the profile in step 4; to add another (say, System Administrator, to see the page on your own phone), do card 3 by clicks and tick it.
- **A Sales app that differs from a new org's.** This folder's copy lists the Sales app's usual tabs. If your org's Sales app has other tabs or a different utility bar, or the deploy stops on it, remove `force-app/main/default/applications/standard__LightningSales.app-meta.xml` from the folder, deploy, and do card 3 by clicks.
- **Seeing the page on a phone.** A deploy can't show you the phone. App Builder's **Change Preview Device**, **Phone** is the picture used in the video. On a real phone, close the Salesforce app and open it again after the activation.
- **The drag in card 1.** The page file is made for you; the drag is part of the lesson.

## What you should see

- **Setup, Object Manager, Account, Lightning Record Pages:** one page, **Dealer Phone Page**.
- **Lightning Record Pages, View Page Assignments, Look Up an Assignment:** **Sales + Dealer + Standard User** gives **Dealer Phone Page** on **Phone** and **System Default** on **Desktop**; **Kestrel Service** gives **System Default** on both; **Sales + Direct Customer + Standard User** gives **System Default**.
- **Object Manager, Account, Compact Layouts:** **System Default** and **Dealer Compact** (Account Name, Phone, Type, Account Owner). **Compact Layout Assignment:** Primary **System Default**; Dealer **Dealer Compact**; Direct Customer **Inherit from Primary**.
- **Pennine Pumps (a Dealer):** a header with three boxes (Phone, Type, Account Owner) under the name. **Brookfield Water (a Direct Customer):** the usual header.
- **Dealer Phone Page in App Builder, Change Preview Device, Phone:** a collapsed **Opportunities** row under the header.
- **Everything else:** as in `ep-06b`.

> **Tested:** 21 Dec 2026, Salesforce CLI 2.138.6, two one-day scratch orgs, CLI only. **A new org** followed the new-org path to the end. **An org at the end of `ep-06b`** (built by that folder's new-org path) took this folder's deploy, which ended `Succeeded`, and a second deploy said `Nothing to deploy`. Both ended the same, checked by metadata retrieves and Salesforce's own compact-layout call for each record: the Dealer Phone Page file (its Related List - Single on Opportunities, above the tabs); Dealer Compact (Account Name, Phone, Type, Account Owner) and the Dealer record type's assignment to it; the Sales app's one `profileActionOverrides` block (View, Account, Dealer, Small form factor, Standard profile, Dealer_Phone_Page) with its tabs intact; Pennine Pumps' compact layout is Dealer Compact and Brookfield Water's is still System Default; the accounts and their owners as in `ep-06b`. **Not tested:** nothing was opened in a browser, so App Builder, Look Up an Assignment and the phone preview are as the video shows, not checked here; a Salesforce phone app was not used; a Trailhead hands-on org was not used.
