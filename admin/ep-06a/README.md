# ep-05b · One pump, three contracts

The finished org for **The Accidental Admin, episode 5, part 2**. Start the episode from [`ep-05a`](../ep-05a/); this folder is what your org looks like at the end of part 2. The next episode starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Edition note:** like `ep-05a`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, 3 used (you, Tom and Lena). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`), which can never be switched off. That's fine in a scratch org. Never deploy this folder to a work org.

> **Another way only:** with the roll-ups in place, Installed Unit's Account field can't be turned back into a lookup (`This custom field is referenced elsewhere in salesforce.com.`). Delete the roll-up summary fields first. Keep this in a practice org.

> **Why a new org needs two deploys:** the Installed Unit page layout shows the **Currency** field, and that field exists only once multiple currencies are on. A new org gets currencies from `settings/`, so deploy `settings/` first, then everything. One deploy would stop on the layout with `no CustomField named Installed_Unit__c.CurrencyIsoCode found`. The commands below do it in that order.

## What's in this folder

Everything from `ep-05a`, plus the changes marked NEW or CHANGED:

```
ep-05b/
  force-app/main/default/
    objects/Account/fields/             NEW: Unit_Count__c, Installed_Value__c (roll-up summary fields)
    objects/Covered_Unit__c/            NEW: the junction object, with Contract__c and Installed_Unit__c (both master-detail)
    layouts/Account-Account Layout      CHANGED: the two roll-ups added
    layouts/Contract-Contract Layout    NEW: the Units related list, with the Unit Number column
    layouts/Installed_Unit__c-Installed Unit Layout   CHANGED: the Contracts related list
    profiles/Admin, Standard            CHANGED (trimmed): read access to the two roll-ups
    everything else                     as in ep-05a
  data/                                 CHANGED: four units, one contract, three Covered Units
  scripts/add-contract.apex             NEW: the same data, for the org you already have
  README.md  TROUBLESHOOTING.md
```

## What changed in EP 5b

- **Roll-up summary fields on Account.** A roll-up works out a number from the records that are its **details**. Account is the master of Installed Unit (episode 5a), so it can:
  - **Unit Count** (`Unit_Count__c`): **COUNT** of Installed Units.
  - **Installed Value** (`Installed_Value__c`): **SUM** of **Purchase Price**. It's in **the master's currency**: Brookfield's PX-60 units cost GBP 7,110 each, and the total shows USD 30,000.
  - They are **read only**. Salesforce fills them in by itself. A roll-up can't filter on a formula that depends on today (Under Warranty): Salesforce refuses it.
  - The video also shows a third, **PX-60 Count** (**COUNT** where Model equals PX-60, a filter), as optional small print. **This folder doesn't deploy it**, so your org ends the episode with the same two roll-ups as the video's. Build it by clicks (card 2) if you want to see a filtered roll-up.
- **The junction object Covered Unit** (`Covered_Unit__c`, Auto Number `CU-{0000}`, no tab). One contract covers many pumps and one pump can be on many contracts: that is many-to-many, and it needs a **junction object** with two master-detail fields:
  - **Contract** (`Contract__c`): the **first** master-detail field, the **primary** master (`relationshipOrder` 0), related list **Units**.
  - **Installed Unit** (`Installed_Unit__c`): the second (`relationshipOrder` 1), related list **Contracts**.
  - Both Sharing Settings are **Read/Write** (`writeRequiresMasterRead` false). Deleting a contract (or a unit) deletes its Covered Units, and only those. A third master-detail field on it is refused.
- **Related lists.** The **Contract Layout** has a **Units** list and the **Installed Unit Layout** a **Contracts** list. A related list shows only the junction's own number (CU-0001) until you give it columns: the Contract layout's list also shows the unit's **Unit Number** (the one column the video adds). The Installed Unit layout's list shows only the number; add the **Contract: Contract Number** column by clicks (card 4, step 3): the layout's Related List Properties window offers it, although the Metadata API refused every name it was given for a Contract column.
- **Brookfield's page** shows Unit Count and Installed Value, and the Installed Units related list from `ep-05a`.
- **Read access to the roll-ups.** A deployed field gets no field access, so the two trimmed profile files carry **read** access to the two roll-ups (Tom is a Standard User, so Unit Count shows for him). They carry **nothing for Contract or Installed Unit on Covered Unit**: a master-detail field is required, and naming it stops the deploy (`You cannot deploy to a required field`).
- **Data.** Brookfield Water now has **four units**: **U-00001** (PX-90, USD 12,000), **PX60-0388** and **PX60-0417** (PX-60, GBP 7,110 each) and Tom's new **PX60-0452** (PX-60, GBP, no price). One **Draft** contract (start 1 Jan 2027, 12 months, number **00000101**) covers the first three, as **CU-0001** to **CU-0003**. The load order matters: the contract before its Covered Units.
- **Tom** can't see or add Covered Units: this folder gives his permission set nothing for the junction.
- **Not changed:** the permission sets, the object Installed Unit, the app, currencies, time zones, Tom and Lena.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-05a` (`copy ep-05a to ep-05b`), then the episode's changes. Open the pull request or the second commit on GitHub: green lines are what episode 5b added. On your own computer: `git diff --no-index admin/ep-05a admin/ep-05b`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-05a`](../ep-05a/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 5b's five "Try it now" cards, in order. Open Setup from the gear at the top right. Reach an object by clicking **Setup**, **Object Manager**, then typing its name in the Quick Find at the top right and clicking it; don't type or paste the page's address (see TROUBLESHOOTING, "Insufficient Privileges"). Every click path below was walked in a browser on 14 Dec 2026: if a label differs on your screen, tell us in the video's comments.

1. **Build Unit Count on Account, then open Brookfield.** Object Manager, **Account**, **Fields & Relationships**, **New**, **Roll-Up Summary**, **Next**. Field Label `Unit Count`, press Tab, **Next**. Summarized Object **Installed Units**, Select Roll-Up Type **COUNT**, Filter Criteria **All records should be included in the calculation**. **Next**, **Next**, **Save**. App Launcher (nine dots), `Kestrel`, **Kestrel Service**, **Accounts**, **Brookfield Water** (Recently Viewed, or the Search box at the top), **Details**: **Unit Count**.
2. **Build Installed Value, price your PX-60s, and open Brookfield.** Same path: **New**, **Roll-Up Summary**, **Next**, Field Label `Installed Value`, **Next**. Summarized Object **Installed Units**, Select Roll-Up Type **SUM**, Field to Aggregate **Purchase Price**, Filter Criteria **All records should be included in the calculation**. **Next**, **Next**, **Save**. App Launcher, **Kestrel Service**, **Installed Units**, **Recently Viewed**, **All**, each PX-60, **Edit**, Purchase Price `7110`, **Save**. Then **Accounts**, **Brookfield Water**, **Details**: **Installed Value**. *Not $30,000?* Check each unit's currency: GBP 7,110 is about USD 9,000 at the org's rate. *Optional, a third roll-up, PX-60 Count:* **COUNT**, **Only records meeting certain criteria**, Model **equals** `PX-60`.
3. **Build Covered Unit, and its two master-details: Contract first.** Object Manager, **Create**, **Custom Object**. Label `Covered Unit`, Plural Label `Covered Units`, Record Name `Covered Unit Number`, Data Type **Auto Number**, Display Format `CU-{0000}`, Starting Number `1`, leave **Launch New Custom Tab Wizard** unticked, **Save**. In Covered Unit: **Fields & Relationships**, **New**, **Master-Detail Relationship**, **Next**, Related To **Contract**, **Next**, Field Label `Contract` (already filled in), press Tab, **Next**, **Next**, **Next**, Related List Label `Units`, **Save**. **New** again, **Master-Detail Relationship**, Related To **Installed Unit**, Field Label `Installed Unit` (already filled in), press Tab, **Next**, **Next**, **Next**, Related List Label `Contracts`, **Save**. *The first master-detail field you make is the primary one, so make Contract first.*
4. **Make a contract, put your units on it, then add the columns.** App Launcher, **Contracts** (not there? search it), **New**. Account Name **Brookfield Water**, Status **Draft**, Contract Start Date `1/1/2027`, Contract Term (months) `12` (Status **Draft** is already selected), **Save**. **Related**, **Units**, **New**, Installed Unit: each of your units, **Save**. The Units list shows only CU numbers. So: Object Manager, **Contract**, **Page Layouts**, **Contract Layout**, the Units list's wrench, add **Installed Unit: Unit Number** to the columns, **OK**, **Save**; then Object Manager, **Installed Unit**, **Page Layouts**, **Installed Unit Layout**, the Contracts list's wrench, add **Contract: Contract Number**, **OK**, **Save**.
5. **Delete a test contract and watch only its Covered Units go. Then, as Tom, add a unit and watch the count.** App Launcher, **Contracts**, **New**, Account Name **Brookfield Water**, Status **Draft**, a start date, Contract Term (months) `12`, **Save**, **Related**, **Units**, **New**, add two units, then **Delete** (top right, or the arrow), **Delete**. Open one of those units, **Related**, **Contracts**: one row is left, the 2027 contract. Then Quick Find `users`, **Users**, **Login** next to **Ashworth, Tom**, App Launcher, **Kestrel Service**, **Accounts**, **Brookfield Water**, **Related**, scroll to **Installed Units**, **New**, Serial Number `PX60-0452`, Model `PX-60`, **Save**, **Details**: **Unit Count** goes up. **Log out as Tom Ashworth**. *No Tom?* Add the unit as yourself; the count goes up the same way. *In a new org from this folder* `PX60-0452` is already there: use a different serial number. (Checked on 14 Dec 2026; the steps as Tom were checked as the admin.)

**What a hands-on org does differently** (not tested here): it may have a single currency, so Installed Value shows one currency and the pounds-to-dollars point can't be seen; it may have no Tom; Contracts may need the App Launcher's search; Status may have to be picked on a new contract.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder, deploy in two steps, assign, load, run the four scripts and set the time zone, as below.
- **The org you already have** (your `kestrel` org from `ep-05a`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-05b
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
sf org open
```

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-05b`.) In order:

1. **Create** the org.
2. **Deploy the settings first**: multiple currencies with GBP and EUR, the fiscal year, the login policy, the business hours and the holiday.
3. **Deploy everything**: the two roll-ups on Account, the object Covered Unit with its two master-detail fields, the three layouts, the profile changes and the rest. It ends with `Status: Succeeded`.
4. **Assign** the `Kestrel_Practice` permission set to yourself.
5. **Load** Brookfield Water, its **four** units, the contract, and then the contract's three Covered Units (the contract first: a Covered Unit needs it). Only once, or you'll get a second of each.
6. **Rename** yourself to Owen Hartley.
7. **Add the deals**: Brookfield Water - pumps and Pennine Pumps - Manchester.
8. **Add the users**: Tom and Lena, and your own time zone.
9. **Set the company's default time zone** to Chicago.
10. **Give Tom the permission set.** It prints `Gave Tom Ashworth the Installed Unit Access permission set`.
11. **Open** the org.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 5, part 1 (`ep-05a`). From **this** folder:

```bash
cd code-along/admin/ep-05b
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
sf apex run --file scripts/add-contract.apex
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. It ends with `Status: Succeeded`.
- **`add-contract.apex`** prices the two PX-60s (`PX60-0388` and `PX60-0417`, which `ep-05a` already holds), adds `PX60-0452`, makes the Draft contract and its three Covered Units. It prints `Added a Draft contract covering 3 units`. Run it again and it says `Already there, skipped`.
- **Never load `data/` into this org**, and don't run the other scripts: your org already has their work.
- Did the by-clicks cards instead? You have these fields already. Run the deploy only if you want the layout and profile changes: it finds the fields by name and updates them.

## What you should see

- **Brookfield Water, Details:** **Unit Count 4**, **Installed Value USD 30,000.00** (a new org from this folder; in the video, Unit Count is 3 until Tom's unit).
- **Setup, Object Manager, Account, Fields & Relationships:** the two roll-ups show as **Roll-Up Summary (COUNT Installed Unit)** and **(SUM Installed Unit)**.
- **Object Manager, Covered Unit, Fields & Relationships:** **Contract** and **Installed Unit**, both **Master-Detail**. There is no Owner field.
- **Contract 00000101** (Draft, start 1 Jan 2027, 12 months): **Units** list with **CU-0001** to **CU-0003**, showing each unit's number (U-00001 to U-00003).
- **U-00001** (Related, **Contracts**): one row, CU-0001.
- **Delete a contract:** its Covered Units go, and the units stay.
- **As Tom:** Unit Count is visible on Brookfield's page, and adding a unit raises it.

> **Tested:** 17 Dec 2026, Salesforce CLI 2.138.6, a one-day scratch org. A new org followed the new-org path to the end and checked out by queries: Unit Count 4, Installed Value USD 30,000, no PX-60 Count field, the Draft contract 00000101 with CU-0001 to CU-0003, and the Contract layout's Units list holding the Unit Number column (retrieved back from the org). The Contract Number column of the Installed Unit layout's Contracts list can't be deployed (the Metadata API refused every column name tried), so card 4 adds it by clicks. The org-you-already-have path was tested on 14 Dec 2026 (deploy, then the script twice) and is unchanged. The five cards' click paths were walked in a browser on 14 Dec 2026.
