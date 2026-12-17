# ep-06a · Same object, two worlds

The finished org for **The Accidental Admin, episode 6, part 1**. Start the episode from [`ep-05b`](../ep-05b/); this folder is what your org looks like at the end of part 1. Part 2 (`ep-06b`) starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Edition note:** like `ep-05b`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, 3 used (you, Tom and Lena). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`), which can never be switched off. That's fine in a scratch org. Never deploy this folder to a work org.

> **Another way only:** a record type can be switched off, but never deleted while a record wears it, and the picklist values you take off a record type stay in the field. Keep this in a practice org.

> **Why a new org needs two deploys:** the Installed Unit page layout shows the **Currency** field, and that field exists only once multiple currencies are on. A new org gets currencies from `settings/`, so deploy `settings/` first, then everything. One deploy would stop on the layout with `no CustomField named Installed_Unit__c.CurrencyIsoCode found`. The commands below do it in that order.

## What's in this folder

Everything from `ep-05b`, plus the changes marked NEW or CHANGED:

```
ep-06a/
  force-app/main/default/
    objects/Account/recordTypes/        NEW: Direct_Customer and Dealer, each with its Type values
    layouts/Account-Dealer Account Layout   NEW: Account Layout without Unit Count, Installed Value and the Installed Units list
    profiles/Admin, Standard            CHANGED (trimmed): both record types visible, Direct Customer the default, a layout for each
    everything else                     as in ep-05b
  scripts/set-account-types.apex        NEW: Brookfield a Direct Customer, Pennine Pumps a Dealer owned by Tom
  README.md  TROUBLESHOOTING.md
```

## What changed in EP 6a

- **Two record types on Account.** A record type is a label on each record that says what kind it is. It picks the page layout, and the picklist values, a person sees.
  - **Direct Customer** (`Direct_Customer`), made **first**. Description: *Buys from Kestrel; Kestrel installs and services its pumps*. Type values: **Customer** and **Prospect**, default **Prospect**.
  - **Dealer** (`Dealer`). Description: *Sells and installs Kestrel pumps for its own customers*. Type values: **Partner** and **Reseller**, default **Reseller**.
  - Both are **Active**. Every other picklist (Industry, Rating and the rest) keeps all its values on both.
- **A second page layout, Dealer Account Layout.** It is Account Layout (the one you have) **without Unit Count, Installed Value and the Installed Units list**, because a dealer's page has no pumps of its own.
- **Who gets what** (the grid, Setup, Object Manager, Account, Page Layouts, **Page Layout Assignment**). The two trimmed profile files, **System Administrator** (`Admin`) and **Standard User** (`Standard`, Tom's), say:
  - **Direct Customer**: visible, and **the default**; **Account Layout**.
  - **Dealer**: visible, and **the default of nobody**; **Dealer Account Layout**.
  - **Master** (records with no record type): **Account Layout**, as before.
  - A record type deployed by metadata is available to nobody until a profile names it, which is why the profiles are in this folder.
- **Data.** **Brookfield Water** is a **Direct Customer**, Type **Customer** (a new org's Brookfield gets the record type from the load; the script makes sure of the Type). **Pennine Pumps** is a **Dealer**, Type **Reseller**, phone **0161 496 0731**, currency **GBP**, **owned by Tom**: in the video Tom makes it, by choosing Dealer on New. Both opportunities are untouched: *Brookfield Water - pumps* (USD 50,000) and *Pennine Pumps - Manchester* (GBP 10,000), both on Brookfield, both Prospecting.
- **Not changed:** Opportunity (no record types, no sales processes: that is part 2), the roll-ups, the junction object, the permission sets, currencies, time zones, Tom and Lena.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-05b` (`copy ep-05b to ep-06a`), then the episode's changes. Open the pull request or the second commit on GitHub: green lines are what episode 6a added. On your own computer: `git diff --no-index admin/ep-05b admin/ep-06a`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-05b`](../ep-05b/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 6a's four "Try it now" cards, in order. Open Setup from the gear at the top right. Reach an object by clicking **Setup**, **Object Manager**, then typing its name in the Quick Find at the top right and clicking it (type it; pasted text doesn't filter), and don't type or paste the page's address (see TROUBLESHOOTING, "Insufficient Privileges"). The click paths were walked in a browser on 17 Dec 2026 as the admin, in one scratch org; Tom's steps and a Trailhead hands-on org were not walked: if a label differs on your screen, tell us in the video's comments.

1. **Copy Account Layout as Dealer Account Layout, and take the pump fields off.** Object Manager, **Account**, **Page Layouts**, **New**, Existing Page Layout **Account Layout**, Page Layout Name `Dealer Account Layout`, **Save**. In the editor, drag **Unit Count** and **Installed Value** (and PX-60 Count, if you made it) back to the palette. Then drag the **Installed Units** related list back too, by the grey bar above its name, scroll up, **Save**. *A free hands-on org lists four Account layouts: copy "Account Layout".*
2. **Make Direct Customer first, then Dealer, each with its own layout.** Object Manager, **Account**, **Record Types**, **New**. Record Type Label `Direct Customer`, a description, **Active** stays ticked, **Next** (every profile row is already ticked), Apply one layout to all profiles: **Account Layout**, **Save**. **New** again: `Dealer`, a description, **Active**, tick the **Make Available** box at the top of its column (leave Make Default alone), **Next**, **Dealer Account Layout**, **Save**. *Made Dealer first? Then Dealer is everyone's default: see TROUBLESHOOTING.*
3. **Give each record type its own Type values and its own default.** Account, **Record Types**, **Dealer**, Picklists Available for Editing, **Type**, **Edit**. In Selected Values keep **Partner** and **Reseller** (**Remove** the rest). **Default**: **Reseller** (it starts on `--None--`, so choosing it is a real step). **Save**. Then **Direct Customer**, **Type**, **Edit**: **Customer** and **Prospect**, **Default** **Prospect**, **Save**. *Your list may differ: in a hands-on org Dealer = Channel Partner / Reseller and Installation Partner (default Channel Partner / Reseller); Direct Customer = Customer - Direct and Prospect (default Prospect).*
4. **Make Brookfield a Direct Customer. Then, as Tom, make Pennine Pumps a Dealer.** App Launcher, **Kestrel Service**, **Accounts**, **Brookfield Water**, **Change Record Type**, **Direct Customer**, **Next**, Type **Customer** (hands-on org: **Customer - Direct**), **Save**. Then Setup, Quick Find `users`, **Users**, **Login** next to **Ashworth, Tom**, App Launcher (the nine dots), type `Accounts`, under Items **Accounts**, **New**, **Dealer**, **Next**, Account Name `Pennine Pumps`, **Save**, then **Log out as Tom Ashworth**. *No Tom? Do the second half as yourself. No choice page? See TROUBLESHOOTING (your own Set Default Record Types box). An old screen? Reload; if it hasn't changed, log out and in. Apps says "No results"? Accounts is under Items.*

**What a hands-on org does differently** (not tested here): its Type list has other values (see card 3), Accounts may need the App Launcher's search, and a free org has room for one Tom at most.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder, deploy in two steps, assign, load, run the five scripts and set the time zone, as below.
- **The org you already have** (your `kestrel` org from `ep-05b`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-06a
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
sf org open
```

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-06a`.) In order:

1. **Create** the org.
2. **Deploy the settings first**: multiple currencies with GBP and EUR, the fiscal year, the login policy, the business hours and the holiday.
3. **Deploy everything**: the roll-ups, Covered Unit, the layouts (now including **Dealer Account Layout**), the two record types, and the profile changes. It ends with `Status: Succeeded`.
4. **Assign** the `Kestrel_Practice` permission set to yourself.
5. **Load** Brookfield Water, its four units, the contract and its three Covered Units. Only once, or you'll get a second of each.
6. **Rename** yourself to Owen Hartley.
7. **Add the deals**: Brookfield Water - pumps and Pennine Pumps - Manchester.
8. **Add the users**: Tom and Lena, and your own time zone.
9. **Set the company's default time zone** to Chicago.
10. **Give Tom the permission set.** It prints `Gave Tom Ashworth the Installed Unit Access permission set`.
11. **Set the account types.** It prints `Made Brookfield Water a Direct Customer, Type Customer` and `Added Pennine Pumps, a Dealer owned by Tom`.
12. **Open** the org.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 5, part 2 (`ep-05b`). From **this** folder:

```bash
cd code-along/admin/ep-06a
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
sf apex run --file scripts/set-account-types.apex
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. It ends with `Status: Succeeded`.
- **`set-account-types.apex`** makes Brookfield Water a Direct Customer (Type Customer) and adds Pennine Pumps as a Dealer owned by Tom. Run it again and it says `Already there, skipped` twice.
- **Never load `data/` into this org**, and don't run the other scripts: your org already has their work.
- Did the by-clicks cards instead? You have the record types, the layout and the two accounts' types already. Run the deploy only if you want this folder's exact settings: it finds the record types and layout by name and updates them (if you gave your record types other names it adds ours beside yours).

### What a deploy can't do

- **Your own "Set Default Record Types" box** (avatar, **Settings**, **Display & Layout**, **Set Default Record Types**) is a personal setting, not metadata: no deploy sets or clears it. A ticked box makes Salesforce skip the choice page for you (see TROUBLESHOOTING). In a new org yours starts unticked.
- **Profiles other than System Administrator and Standard User.** This folder's two profile files give those two profiles the record types and layouts. A new org has other standard profiles (Read Only, Marketing User and so on); the video's wizard ticks every row, so in the video they get both types too. Here they get neither until you tick them: Setup, **Profiles**, the profile, **Record Type Settings**, Account's **Edit**.
- **Account's Master column.** It keeps **Account Layout** and can't be changed: it is for records with no record type.

## What you should see

- **Setup, Object Manager, Account, Record Types:** **Direct Customer** and **Dealer**, both active, with the two descriptions above.
- **Dealer, Picklists Available for Editing, Type:** **Partner** and **Reseller** (default **Reseller**). **Direct Customer, Type:** **Customer** and **Prospect** (default **Prospect**).
- **Page Layouts, Page Layout Assignment** (the grid): **Master** and **Direct Customer** use **Account Layout**; **Dealer** uses **Dealer Account Layout**; the same for System Administrator and Standard User.
- **Dealer Account Layout:** no Unit Count, Installed Value or Installed Units list. **Account Layout** keeps them.
- **Brookfield Water, Details:** record type **Direct Customer**, Type **Customer**, Unit Count 4, Installed Value USD 30,000.00. Its two opportunities are as before.
- **Pennine Pumps:** record type **Dealer**, Type **Reseller**, phone 0161 496 0731, owner **Tom Ashworth**, currency GBP (GBP 10,000 shows against its own deal on Brookfield's list as before).
- **New on Accounts, as Tom (or as yourself):** a **Select a record type** page that lists both with their descriptions, starting on **Direct Customer**. Pick **Dealer**: the form's Type list shows only Partner and Reseller.

> **Tested:** 17 Dec 2026, Salesforce CLI 2.138.6, two one-day scratch orgs. A new org followed the new-org path to the end; an org at the end of `ep-05b` (itself built by that folder's new-org path) took this folder's deploy and then the script, twice, ending in the same state. Both were checked by queries and metadata retrieves: the two record types and descriptions, the Type values and defaults per record type, the record type visibility and layout assignment of both profiles, Dealer Account Layout without the three pump items, Brookfield Water (Direct Customer, Customer), Pennine Pumps (Dealer, Reseller, phone, GBP, owner Tom), and the two opportunities unchanged with no record types on Opportunity. Nothing was opened in a browser, so what Tom's choice page and form look like is as the video shows, not checked here.
