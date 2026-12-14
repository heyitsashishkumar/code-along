# ep-05a · Lookup or master-detail?

The finished org for **The Accidental Admin, episode 5, part 1**. Start the episode from [`ep-04b`](../ep-04b/); this folder is what your org looks like at the end of part 1. Part 2 ([`ep-05b`](../ep-05b/)) starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Edition note:** like `ep-04b`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, 3 used (you, Tom and Lena). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`), which can never be switched off. That's fine in a scratch org. Never deploy this folder to a work org.

> **Another way only:** a master-detail field can't be turned back into a lookup once a roll-up summary field uses it (part 2 adds those). Keep this in a practice org.

> **Why a new org needs two deploys:** the Installed Unit page layout shows the **Currency** field, and that field exists only once multiple currencies are on. A new org gets currencies from `settings/`, so deploy `settings/` first, then everything. One deploy would stop on the layout with `no CustomField named Installed_Unit__c.CurrencyIsoCode found`. The commands below do it in that order.

## What's in this folder

Everything from `ep-04b`, plus the changes marked NEW or CHANGED:

```
ep-05a/
  force-app/main/default/
    objects/Installed_Unit__c/fields/Account__c   NEW: Master-Detail(Account), Sharing Setting Read Only, no reparenting
    objects/Installed_Unit__c/Installed_Unit__c.object-meta.xml   CHANGED: Controlled by Parent (sharing follows the account)
    layouts/Installed_Unit__c-Installed Unit Layout   CHANGED: Account added, Owner gone
    layouts/Account-Account Layout      NEW: the Installed Units related list added
    permissionsets/Installed_Unit_Access   CHANGED: Read on Account added (Installed Unit's Read, Create, Edit again)
    everything else                     as in ep-04b
  data/Installed_Unit__c.json           CHANGED: all three units belong to Brookfield Water (Tom's PX60-0417 added)
  scripts/fill-accounts.apex            NEW: gives every unit its account (for the org you already have)
  scripts/add-tom-unit.apex             NEW: adds Tom's unit PX60-0417 (for the org you already have)
  lookup-first/                         NEW: a tiny project that makes Account a plain lookup first (same path)
  README.md  TROUBLESHOOTING.md
```

## What changed in EP 5a

- **Account** (`Account__c`) on Installed Unit became a **Master-Detail** field. In the video it starts as a **Lookup** (each unit points at its customer), every unit is given Brookfield Water, and only then is it changed to master-detail: Salesforce refuses a new master-detail field while any unit has no Account (`Cannot add master-detail relationship due to existing data rows`). This folder has the end result.
  - **Sharing Setting: Read Only** (`writeRequiresMasterRead` is true): anyone who can read the account can edit its units, if their permissions allow.
  - **Allow reparenting: off**: a unit can't be moved to another account.
  - **No Owner on a unit** any more: the account's owner owns it, and **Installed Unit is Controlled by Parent**. Deleting an account deletes its units.
- **Installed Unit Access** lost every Installed Unit permission when the field changed; this folder gives them back (**Read, Create, Edit**) and adds **Read on Account**. Salesforce refuses the set without it: `Permission Read Installed_Unit__c depends on permission(s): Read Account`.
- **No field permissions for Account.** A master-detail field is required, so it's always visible. Naming it in a profile or permission set stops the deploy: `You cannot deploy to a required field`.
- **Brookfield's page** shows an **Installed Units** related list: a deploy doesn't add one, so the Account Layout file in this folder does.
- **All three units belong to Brookfield Water**: **U-00001**, Tom's **PX60-0388** (U-00002 in a new org) and the unit Tom adds himself at the end, **PX60-0417** (U-00003 in a new org).
- **Not in this folder:** the video's throwaway "Paper Clip Test" and "Staple Test" accounts (the try-it cards make and delete them), and Tom's private list view from ep-04b.
- **Not changed:** the other fields, the tab, the Kestrel Service app, currencies, time zones, Tom and Lena.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-04b` (`copy ep-04b to ep-05a`), then the episode's changes. Open the pull request or the second commit on GitHub: green lines are what episode 5a added. On your own computer: `git diff --no-index admin/ep-04b admin/ep-05a`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-04b`](../ep-04b/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 5a's three "Try it now" cards, in order. Open Setup from the gear at the top right. Reach Installed Unit by clicking **Setup**, **Object Manager**, then typing `Installed` in the Quick Find at the top right and clicking **Installed Unit**; don't type or paste the page's address (see TROUBLESHOOTING, "Insufficient Privileges").

1. **Build the Account lookup, then give every unit Brookfield Water.** **Fields & Relationships**, **New**, **Lookup Relationship** (not External Lookup), **Next**. Related To **Account**, **Next**. Field Label `Account`, press Tab. Leave **Clear the value of this field** chosen. **Next**, **Next**, **Next**, **Save**. App Launcher (nine dots), `Kestrel`, **Kestrel Service**, **Installed Units**, the list view picker (**Recently Viewed**), **All**, open each unit, **Edit**, in Account type `Brookfield`, pick **Brookfield Water**, **Save**. Then **Accounts**, **Brookfield Water** (in Recently Viewed; not there? type Brookfield Water in the Search box at the top), **Related**, scroll to **Installed Units**: your units are there.
   *Optional, the paper clip:* **Accounts**, **New**, `Paper Clip Test`, **Save**, **Related**, scroll to **Installed Units**, **New**, Serial Number `CLIP-0001`, **Save**. Then **Delete** (top of the page), **Delete**: the unit stays (**Installed Units**, **All**, `CLIP-0001`: its Account is empty). **Delete** that unit too. Skip that last delete and the next card's change is refused.
2. **Change Account to master-detail, with Read Only and no reparenting. Then give Tom his key back.** **Fields & Relationships**, **Account**, **Edit**, **Change Field Type**, **Master-Detail Relationship**, **Next**. **Sharing Setting: Read Only**; **Allow reparenting** unticked. **Next**, **Next**, **Save**. Then **Setup**, **Permission Sets**, **Installed Unit Access**, **Object Settings**, **Installed Units**, **Edit**, tick **Read**, **Create**, **Edit**, **Save**. Back in **Object Settings**, **Accounts**: **Read** is ticked.
   *Refused?* A unit still has an empty Account (see TROUBLESHOOTING). *No Tom?* The permission-set step still matters for anyone who has the set.
3. **Delete a test customer that has one unit, then add a unit as Tom.** **Accounts**, **New**, `Staple Test`, **Save**, **Related**, scroll to **Installed Units**, **New**, Serial Number `STAPLE-0001`, **Save**. **Delete** (top of the page), **Delete**: **Installed Units**, **All**: the test unit is gone with it. Then Quick Find `users`, **Users**, **Login** next to **Ashworth, Tom**, App Launcher, `Kestrel`, **Kestrel Service**, **Accounts**, **Brookfield Water**, **Related**, scroll to **Installed Units**, **New**, Serial Number and Model, **Save**. Click **Log out as Tom Ashworth**. *No Tom?* Add the unit as yourself. Don't try step 1 on Brookfield.

**What a hands-on org does differently** (not tested here): its Account sharing may be Public Read/Write, so the Sharing Setting changes nothing you can see; it may have no Tom; the master-detail stays for good once part 2 adds a roll-up.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder, deploy in two steps, assign, load, run the four scripts and set the time zone, as below.
- **The org you already have** (your `kestrel` org from `ep-04b`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-05a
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

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-05a`.) In order:

1. **Create** the org.
2. **Deploy the settings first**: multiple currencies with GBP and EUR, the fiscal year, the login policy, the business hours and the holiday.
3. **Deploy everything**: the master-detail Account field, the layouts, the permission-set changes and the rest. It ends with `Status: Succeeded`. A new org has no units yet, so a master-detail field is allowed straight away.
4. **Assign** the `Kestrel_Practice` permission set to yourself.
5. **Load** Brookfield Water **and** the three units, each pointing at Brookfield Water. Only once, or you'll get a second of each.
6. **Rename** yourself to Owen Hartley.
7. **Add the deals**: Brookfield Water - pumps and Pennine Pumps - Manchester.
8. **Add the users**: Tom and Lena, and your own time zone.
9. **Set the company's default time zone** to Chicago.
10. **Give Tom the permission set.** It prints `Gave Tom Ashworth the Installed Unit Access permission set`.
11. **Open** the org.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 4, part 2 (`ep-04b`), and its units have no account. Salesforce won't add a master-detail field to those, so this takes three steps, as in the video: **a lookup first, fill it, then the real deploy**. From **this** folder:

```bash
cd code-along/admin/ep-05a
sf config set target-org kestrel
cd lookup-first
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
cd ..
sf apex run --file scripts/fill-accounts.apex
sf project deploy start --ignore-conflicts
sf apex run --file scripts/add-tom-unit.apex
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder. The `lookup-first` folder is its own tiny project, so it needs the same setting once.
- **`lookup-first`** deploys the same Account field as a plain **Lookup**, with field access for the admin so the next script can fill it.
- **`fill-accounts.apex`** gives every unit without an account Brookfield Water. It prints `Gave 2 unit(s) the account Brookfield Water` (or fewer, if some units already have one). Run it again and it says `Gave 0 unit(s)`.
- **The last deploy** turns the lookup into a master-detail field and does the rest. Use `--ignore-conflicts`, because each folder is its own project. It ends with `Status: Succeeded`. Your org already has multiple currencies, so one deploy is enough.
- **`add-tom-unit.apex`** adds Tom's third unit, serial `PX60-0417`, model `PX-60`, on Brookfield Water. It prints `Added the unit PX60-0417 to Brookfield Water`. Run it again and it says `Already there, skipped`. **Skip this step if you did the third "Try it now" card**: you added a unit as Tom yourself (give it serial `PX60-0417` if you want it to match part 2).
- **Never load `data/` into this org**, and don't run the other scripts: your org already has their work.
- Done the by-clicks cards instead? You already have the field. Skip this path.

## What you should see

- **Setup, Object Manager, Installed Unit, Fields & Relationships:** **Account** is **Master-Detail(Account)**. There is no **Owner** field any more.
- **Installed Unit, Sharing Settings:** the object is **Controlled by Parent**.
- **Account, Installed Units:** a deployed new org shows **U-00001**, **U-00002** and **U-00003**, all on **Brookfield Water**. Brookfield's page has an **Installed Units** list (scroll: it loads when it comes into view).
- **Setup, Permission Sets, Installed Unit Access, Object Settings:** **Installed Units** Read, Create, Edit ticked (no Delete); **Accounts** Read ticked.
- **As Tom** (Login): he can open all three units and edit them (the Read Only Sharing Setting), and add a unit from Brookfield's page.
- **Deleting a customer deletes its units.** They wait in the Recycle Bin for up to 15 days.

> **Tested:** 14 Dec 2026, Salesforce CLI 2.138.6, two one-day scratch orgs. A new org from this folder followed the new-org path to the end, and every item above checked out by queries. An org built from `ep-04b` took the three steps of the org-you-already-have path and ended in the same state.
