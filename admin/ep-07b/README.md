# ep-07b · Now you see it

The finished org for **The Accidental Admin, episode 7, part 2**. Start the episode from [`ep-07a`](../ep-07a/); this folder is what your org looks like at the end of part 2. The next episode (`ep-08`) starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Edition note:** like `ep-07a`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, 3 used (you, Tom and Lena). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`), which can never be switched off. That's fine in a scratch org. Never deploy this folder to a work org.

> **Why a new org needs two deploys:** the Installed Unit page layout shows the **Currency** field, and that field exists only once multiple currencies are on. A new org gets currencies from `settings/`, so deploy `settings/` first, then everything. One deploy would stop on the layout with `no CustomField named Installed_Unit__c.CurrencyIsoCode found`. The commands below do it in that order.

## What's in this folder

Everything from `ep-07a`, plus the changes marked NEW or CHANGED:

```
ep-07b/
  force-app/main/default/
    flexipages/Installed_Unit_Record_Page          NEW: Installed Unit's Dynamic Forms page, with the two visibility rules
    objects/Installed_Unit__c/fields/              NEW: Extended_Until__c (Date, "Extended Until")
    objects/Installed_Unit__c/Installed_Unit__c.object-meta.xml   CHANGED: Installed Unit Record Page is the org default (desktop and phone)
    layouts/Installed_Unit__c-Installed Unit Layout               CHANGED: Extended Until at the bottom of Information's first column
    profiles/Admin, Standard                       CHANGED (trimmed): read and edit on Extended Until
    everything else                                as in ep-07a
  scripts/extend-px60-0388.apex                    NEW: ticks Extended Warranty on unit PX60-0388 and sets Extended Until to 26 December 2028
  README.md  TROUBLESHOOTING.md
```

## What changed in EP 7b

- **Installed Unit Record Page** (`Installed_Unit_Record_Page`): a Lightning record page for Installed Unit with **Dynamic Forms**: instead of one **Record Detail** box that shows the whole page layout, the fields are on the page itself, in two sections, **Information** and **System Information**, each field a component with its own settings. It is **the org default**, for desktop and phone, so every unit opens on it, for everyone, in every app.
- **Extended Until** (`Extended_Until__c`): a **Date** field on Installed Unit. It is on the page layout too, and on the page directly **under Extended Warranty**.
- **Rule 1: Extended Until shows only when Extended Warranty is ticked.** Its visibility rule says **Extended Warranty equals True**.
- **Rule 2: Purchase Price shows only on a desk.** Its visibility rule is on the **device**: **Form Factor** equals **Desktop** (stored as `Large`, the form factor name for a desktop). A phone doesn't show it. (A rule isn't security: the field is still readable by anyone whose profile lets them, and the page layout and Salesforce's field-level security decide that.)
- **Data.** Unit **PX60-0388** (the Boxing Day unit, `U-00002` in a new org) gets **Extended Warranty ticked** and **Extended Until 26 December 2028**. The other three units stay as they were.
- **Not changed:** Account's Dealer Phone Page and its activation, Dealer Compact, every other layout and its assignment, every other record, every user.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-07a` (`copy ep-07a to ep-07b`), then the episode's changes. Open the pull request or the second commit on GitHub: green lines are what episode 7b added. On your own computer: `git diff --no-index admin/ep-07a admin/ep-07b`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-07a`](../ep-07a/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 7b's three "Try it now" cards, in order. Open Setup from the gear at the top right. Reach an object by clicking **Setup**, **Object Manager**, then typing its name in the Quick Find at the top right and clicking it (type it; pasted text doesn't filter), and don't type or paste the page's address. The click paths were walked in a browser on 18 Dec 2026 as the admin, in one scratch org; a Trailhead hands-on org was not walked: if a label differs on your screen, tell us in the video's comments.

1. **Make the page, upgrade it to Dynamic Forms, and make it the org default.** Setup, Object Manager, **Installed Unit**, **Lightning Record Pages**, **New**, **Record Page**, **Next**, Label `Installed Unit Record Page`, Object: type `Installed Unit` and pick it, **Next**, the **Clone Salesforce Default Page** tab, **Grouped View Default**, **Done**. Click a field on the page (open the **Details** tab first if it isn't open): that selects **Record Detail**. Click **Upgrade Now**, **Next**, **Installed Unit Layout**, **Finish**, **Save**. Then **Activate**, **Org Default**, **Assign as Org Default**, pick **Desktop and phone** (it starts on **Desktop**), **Next**, **Save**. *An error after Finish? Click OK: the page is fine. If the wizard adds a Record Detail - Mobile component, see TROUBLESHOOTING. Open units in Kestrel Service, not a console app.*
2. **Make Extended Until, drag it onto your page, and give it its rule.** Object Manager, **Installed Unit**, **Fields & Relationships**, **New**, **Date**, **Next**, Field Label `Extended Until`, **Next**, **Next** (field-level security), **Next** (your page, already ticked), **Save**. Open any unit (Kestrel Service, **Accounts**, **Brookfield Water**, **Related**, **Installed Units**), the gear, **Edit Page**, drag **Extended Until** up, under **Extended Warranty**, **Save**. Click **Extended Until** on the page, **Set Field Visibility**, **Add Filter**, **Record Field**, Field **Extended Warranty** (Equal and True fill in), **Done**, **Save**. *No change on the record? Reload the page.*
3. **Give Purchase Price its Desktop rule. Then extend the Boxing Day unit, and watch the date box appear.** Open any unit, the gear, **Edit Page**, click **Purchase Price**, **Set Field Visibility**, **Add Filter**, **Device** (Form Factor, Equal, Desktop: already filled in), **Done**, **Save**. Then Kestrel Service, **Accounts**, **Brookfield Water**, **Related**, **Installed Units**, the unit whose Serial Number is **PX60-0388**, **Edit**, tick **Extended Warranty**: **Extended Until** appears at once. Type `12/26/2028`, **Save**. Back on Brookfield Water, open **PX60-0417**: no Extended Until. *On a desk the price still shows: that's right. No PX60-0388? Use any unit. No change? Reload the page. Never give Serial Number a rule: it's required.*

**What a hands-on org does differently** (not tested here): it has one currency, so the unit has no Currency field; it may have no PX60-0388 (use any unit); console apps are there, so open units in Kestrel Service. Whether its **Dynamic Forms and Dynamic Highlights Panel on Mobile** setting is on is not known: see TROUBLESHOOTING.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder, deploy in two steps, assign, load, run the scripts and set the time zone, as below.
- **The org you already have** (your `kestrel` org from `ep-07a`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-07b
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
sf apex run --file scripts/extend-px60-0388.apex
sf org open
```

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-07b`.) In order:

1. **Create** the org.
2. **Deploy the settings first**: multiple currencies with GBP and EUR, the fiscal year, the login policy, the business hours and the holiday.
3. **Deploy everything**: the roll-ups, Covered Unit, the layouts, the Account record types, the Opportunity sales processes and record types, Dealer Phone Page, Dealer Compact and the Sales app's activation, **and this episode's: the Extended Until field, the Installed Unit Record Page (Dynamic Forms) as Installed Unit's org default, and the profile changes**. It ends with `Status: Succeeded`.
4. **Assign** the `Kestrel_Practice` permission set to yourself.
5. **Load** Brookfield Water, its four units, the contract and its three Covered Units. Only once, or you'll get a second of each.
6. **Rename** yourself to Owen Hartley.
7. **Add the deals**: Brookfield Water - pumps and Pennine Pumps - Manchester.
8. **Add the users**: Tom and Lena, and your own time zone.
9. **Set the company's default time zone** to Chicago.
10. **Give Tom the permission set.** It prints `Gave Tom Ashworth the Installed Unit Access permission set`.
11. **Set the account types.** It prints `Made Brookfield Water a Direct Customer, Type Customer` and `Added Pennine Pumps, a Dealer owned by Tom`.
12. **Set the deal types.** It prints `Changed 1 deal(s). Pennine's is a Dealer Deal on Pennine Pumps, and Brookfield's is a Direct Deal`.
13. **Extend PX60-0388.** It prints `Extended PX60-0388 (U-00002) until 2028-12-26`; run it again and it says `Already there, skipped`.
14. **Open** the org.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 7, part 1 (`ep-07a`). From **this** folder:

```bash
cd code-along/admin/ep-07b
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
sf apex run --file scripts/extend-px60-0388.apex
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. It ends with `Status: Succeeded`. The field, the page, the layout, the object's org default and the profiles go in one deploy.
- **`extend-px60-0388.apex`** ticks Extended Warranty on the unit with serial number PX60-0388 and sets Extended Until to 26 December 2028. It needs that unit, which `data/` loaded in a new org. Run it again and it says `Already there, skipped`.
- **Never load `data/` into this org**, and don't run the other scripts: your org already has their work.
- Did the by-clicks cards instead? You have the field, the page, the rules and the dates already. Run the deploy only if you want this folder's exact settings: it finds them by name (`Installed Unit Record Page`, `Extended_Until__c`) and updates them. **It replaces your page** with this folder's, so any change you made to it is lost.

### What a deploy can't do

- **The wizards' clicks, and the drag.** A deploy makes the finished page, the field and the rules. Upgrade Now, the drag of Extended Until, and the rule dialogs are the lesson: card 1 to 3 show them by clicks.
- **Profiles other than System Administrator and Standard User.** This folder's two profile files give those two profiles read and edit on Extended Until. A deployed field is visible to nobody until a profile or permission set grants it, and a rule on a field the user can't read is false for them. Another profile gets it only when you tick it: Setup, **Profiles**, the profile, **Object Settings**, Installed Unit, **Edit**.
- **Seeing the page on a phone.** A deploy can't show you the phone. The device rule can be checked in App Builder's **Change Preview Device**, **Phone** (no Purchase Price), and on a real phone after closing and opening the Salesforce app.

## What you should see

- **Setup, Object Manager, Installed Unit, Lightning Record Pages:** one page, **Installed Unit Record Page**, with an **Org Default** assignment on **Desktop and phone**.
- **Installed Unit, Fields & Relationships:** **Extended Until** (Date).
- **Any unit, as yourself, on a desk:** it opens on the Dynamic Forms page: **Information** and **System Information** with the fields as before (Purchase Price shows), and **Extended Until** **only** when **Extended Warranty** is ticked.
- **PX60-0388:** Extended Warranty ticked, Extended Until 12/26/2028, shown under Extended Warranty. **PX60-0417** (and the other two): Extended Warranty unticked, no Extended Until on the page.
- **Account:** unchanged from `ep-07a`: Dealer Phone Page activated for Sales, Phone, Dealer, Standard User; Dealer Compact on the Dealer record type.

> **Tested:** 21 Dec 2026, Salesforce CLI 2.138.6, two one-day scratch orgs, CLI only. **A new org** followed the new-org path to the end, including `extend-px60-0388.apex`. **An org at the end of `ep-07a`** (built by `ep-06b`'s new-org path, then `ep-07a`'s deploy) took this folder's deploy (`Succeeded`), then the script, twice (`Extended PX60-0388 (U-00002) until 2028-12-26`, then `Already there, skipped`). Both ended the same, checked by metadata retrieves and queries: Extended Until is a Date field; the layout lists it last in the first column of Information; Installed Unit's View override for desktop (`Large`) and phone (`Small`) is Installed Unit Record Page; the page has the **Information** and **System Information** sections, rule 1 (`Extended Warranty` equals `true`) on Extended Until and rule 2 (`$Client.formFactor` equals `Large`) on Purchase Price and no other rule; Admin and Standard have read and edit on Extended Until; PX60-0388 is ticked with 2028-12-26 and the other three units are unticked with no date; Account's page, compact layout and the Sales app's activation from `ep-07a` are unchanged. **Not tested:** nothing was opened in a browser, so how the page looks, whether the rules show and hide as the video shows, and that App Builder's Device rule labelled **Desktop** is stored as `Large` are not checked here; nobody logged in as Tom; a phone was not used; a Trailhead hands-on org was not used.
