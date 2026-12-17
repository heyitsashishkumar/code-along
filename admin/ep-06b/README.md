# ep-06b · Dealers skip the small talk

The finished org for **The Accidental Admin, episode 6, part 2**. Start the episode from [`ep-06a`](../ep-06a/); this folder is what your org looks like at the end of part 2. The next episode starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Edition note:** like `ep-06a`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, 3 used (you, Tom and Lena). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`), which can never be switched off. That's fine in a scratch org. Never deploy this folder to a work org.

> **Another way only:** a sales process can't be deleted while a record type uses it, and a record type can't be deleted while a record wears it. Switch them off instead. Keep this in a practice org.

> **Why a new org needs two deploys:** the Installed Unit page layout shows the **Currency** field, and that field exists only once multiple currencies are on. A new org gets currencies from `settings/`, so deploy `settings/` first, then everything. One deploy would stop on the layout with `no CustomField named Installed_Unit__c.CurrencyIsoCode found`. The commands below do it in that order.

## What's in this folder

Everything from `ep-06a`, plus the changes marked NEW or CHANGED:

```
ep-06b/
  force-app/main/default/
    objects/Opportunity/businessProcesses/   NEW: Dealer Sales (five stages) and Direct Sales (all ten)
    objects/Opportunity/recordTypes/         NEW: Direct_Deal and Dealer_Deal, each tied to its sales process
    profiles/Admin, Standard                 CHANGED (trimmed): both Opportunity record types visible, Direct Deal the default, Opportunity Layout for each
    everything else                          as in ep-06a
  scripts/set-deal-types.apex                NEW: Pennine's deal a Dealer Deal on Pennine Pumps, Brookfield's a Direct Deal
  README.md  TROUBLESHOOTING.md
```

## What changed in EP 6b

- **Two sales processes on Opportunity.** A sales process (a business process) says which **Stage** values a deal can use. Each one is a list picked from the ten Stage values the org already has.
  - **Dealer Sales**: **Prospecting**, **Proposal/Price Quote**, **Negotiation/Review**, **Closed Won**, **Closed Lost** (five: a dealer's deal skips the five getting-to-know-you stages).
  - **Direct Sales**: all ten: Prospecting, Qualification, Needs Analysis, Value Proposition, Id. Decision Makers, Perception Analysis, Proposal/Price Quote, Negotiation/Review, Closed Won, Closed Lost.
- **Two record types on Opportunity.** An Opportunity record type has to name a sales process, so the processes and the types deploy together.
  - **Direct Deal** (`Direct_Deal`): sales process **Direct Sales**. Description: *A deal with a direct customer: every stage*.
  - **Dealer Deal** (`Dealer_Deal`): sales process **Dealer Sales**. Description: *A deal with a dealer: five stages*.
  - Both use **Opportunity Layout** (there is only one).
- **Who gets what.** The two trimmed profile files (System Administrator and Standard User, which is Tom's) make **Direct Deal** visible and **the default** and **Dealer Deal** visible and the default of nobody, both on **Opportunity Layout**. Records with no record type keep Opportunity Layout.
- **Data.** **Pennine Pumps - Manchester** (GBP 10,000) moves from Brookfield Water to **Pennine Pumps** and is a **Dealer Deal**, still at **Prospecting**. **Brookfield Water - pumps** (USD 50,000) is a **Direct Deal**, still at Prospecting. Everything from `ep-06a` is as it was: Brookfield Water a Direct Customer, Pennine Pumps a Dealer owned by Tom.
- **Not changed:** the Account record types and layouts, Case and Lead (no record types or processes), the roll-ups, the junction object, the permission sets, currencies, time zones, Tom and Lena.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-06a` (`copy ep-06a to ep-06b`), then the episode's changes. Open the pull request or the second commit on GitHub: green lines are what episode 6b added. On your own computer: `git diff --no-index admin/ep-06a admin/ep-06b`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-06a`](../ep-06a/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 6b's three "Try it now" cards, in order. Open Setup from the gear at the top right. Reach an object by clicking **Setup**, **Object Manager**, then typing its name in the Quick Find at the top right and clicking it (type it; pasted text doesn't filter), and don't type or paste the page's address (see TROUBLESHOOTING, "Insufficient Privileges"). The click paths were walked in a browser on 17 Dec 2026 as the admin, in one scratch org; Tom's steps and a Trailhead hands-on org were not walked: if a label differs on your screen, tell us in the video's comments.

1. **Make both sales processes, then both record types: Direct Deal first.** Setup, Quick Find `Sales Processes`, **Sales Processes**, **New**, Existing Sales Process **--Master--**, Sales Process Name `Dealer Sales`, **Save**. In Selected Values remove the other five and keep **Prospecting**, **Proposal/Price Quote**, **Negotiation/Review**, **Closed Won**, **Closed Lost**, **Save**. **New**, **--Master--**, `Direct Sales`, **Save**, keep all ten, **Save**. Then Object Manager, **Opportunity**, **Record Types**, **New**, Record Type Label `Direct Deal`, Sales Process **Direct Sales**, **Next**, **Opportunity Layout**, **Save**. **New**, `Dealer Deal`, Sales Process **Dealer Sales**, tick the **Make Available** box at the top of its column, **Next**, **Opportunity Layout**, **Save**. *The stages are the same ten in a free hands-on org. Your org may list more layouts: pick Opportunity Layout.*
2. **Move Pennine's deal to Pennine Pumps, as a Dealer Deal. Then make Brookfield's deal a Direct Deal.** App Launcher, **Kestrel Service**, **Accounts**, **Brookfield Water**, **Related**, **Opportunities**, **Pennine Pumps - Manchester**, the down arrow (**Show more actions**), **Change Record Type**, **Dealer Deal**, **Next**, Account Name **Pennine Pumps**, Stage **Prospecting**, **Save**. Back on Brookfield Water, **Brookfield Water - pumps**, the down arrow, **Change Record Type**, **Direct Deal**, **Next**, **Save**. *No Pennine deal in your org? Use any deal with no record type.*
3. **As Tom, start a deal on Pennine Pumps, pick Dealer Deal, and count the stages.** Setup, Quick Find `users`, **Users**, **Login** next to **Ashworth, Tom**. App Launcher, **Kestrel Service**, **Accounts**, **Pennine Pumps**, **Related**, **Opportunities**, **New**, **Dealer Deal**, **Next**: the Stage list holds five. **Cancel**, then **Log out as Tom Ashworth**. *No Tom? Do it as yourself: you have both record types. No choice page? Avatar, **Settings**, **Display & Layout**, **Set Default Record Types**, untick Opportunity.*

**What a hands-on org does differently** (not tested here): it may have no Pennine deal (see card 2), and a free org has room for one Tom at most.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder, deploy in two steps, assign, load, run the six scripts and set the time zone, as below.
- **The org you already have** (your `kestrel` org from `ep-06a`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-06b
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

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-06b`.) In order:

1. **Create** the org.
2. **Deploy the settings first**: multiple currencies with GBP and EUR, the fiscal year, the login policy, the business hours and the holiday.
3. **Deploy everything**: the roll-ups, Covered Unit, the layouts, the two Account record types, **the two sales processes, the two Opportunity record types**, and the profile changes. It ends with `Status: Succeeded`.
4. **Assign** the `Kestrel_Practice` permission set to yourself.
5. **Load** Brookfield Water, its four units, the contract and its three Covered Units. Only once, or you'll get a second of each.
6. **Rename** yourself to Owen Hartley.
7. **Add the deals**: Brookfield Water - pumps and Pennine Pumps - Manchester.
8. **Add the users**: Tom and Lena, and your own time zone.
9. **Set the company's default time zone** to Chicago.
10. **Give Tom the permission set.** It prints `Gave Tom Ashworth the Installed Unit Access permission set`.
11. **Set the account types.** It prints `Made Brookfield Water a Direct Customer, Type Customer` and `Added Pennine Pumps, a Dealer owned by Tom`.
12. **Set the deal types.** It prints `Changed 1 deal(s). Pennine's is a Dealer Deal on Pennine Pumps, and Brookfield's is a Direct Deal` (1, because a new org's load already makes Brookfield's deal a Direct Deal, the default; 2 in an org that had none).
13. **Open** the org.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 6, part 1 (`ep-06a`). From **this** folder:

```bash
cd code-along/admin/ep-06b
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
sf apex run --file scripts/set-deal-types.apex
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. It ends with `Status: Succeeded`. The sales processes and the record types go in the same deploy, because an Opportunity record type without a sales process is refused.
- **`set-deal-types.apex`** moves Pennine's deal to Pennine Pumps as a Dealer Deal and makes Brookfield's deal a Direct Deal. It needs Pennine Pumps, which `ep-06a`'s `set-account-types.apex` made. Run it again and it says `Already there, skipped`.
- **Never load `data/` into this org**, and don't run the other scripts: your org already has their work.
- Did the by-clicks cards instead? You have the processes and the types already. Run the deploy only if you want this folder's exact settings: it finds them by name (`Dealer Sales`, `Direct Sales`, `Direct_Deal`, `Dealer_Deal`) and updates them.

### What a deploy can't do

- **Your own "Set Default Record Types" box** (avatar, **Settings**, **Display & Layout**, **Set Default Record Types**) is a personal setting, not metadata. A ticked box for Opportunity makes Salesforce skip the choice page for you (see TROUBLESHOOTING). In a new org yours starts unticked.
- **Profiles other than System Administrator and Standard User.** This folder's two profile files give those two profiles the Opportunity record types and layouts. Another profile gets neither until you tick them: Setup, **Profiles**, the profile, **Record Type Settings**, Opportunity's **Edit**.

## What you should see

- **Setup, Sales Processes:** **Dealer Sales** (five stages) and **Direct Sales** (ten).
- **Object Manager, Opportunity, Record Types:** **Direct Deal** (sales process Direct Sales) and **Dealer Deal** (Dealer Sales), both active, with the two descriptions above.
- **Pennine Pumps - Manchester:** record type **Dealer Deal**, account **Pennine Pumps**, GBP 10,000, Stage **Prospecting**: its stage bar has four steps (Prospecting, Proposal/Price Quote, Negotiation/Review, Closed).
- **Brookfield Water - pumps:** record type **Direct Deal**, USD 50,000, Stage Prospecting: the bar has all the stages.
- **Account:** unchanged from `ep-06a`: Brookfield Water a Direct Customer (Customer), Pennine Pumps a Dealer (Reseller, 0161 496 0731, GBP, owner Tom).
- **New deal on Pennine Pumps, as Tom (or as yourself):** a choice page with **Direct Deal** and **Dealer Deal**; pick **Dealer Deal** and the Stage list holds five values.

> **Tested:** 17 Dec 2026, Salesforce CLI 2.138.6, two one-day scratch orgs. A new org followed the new-org path to the end; an org at the end of `ep-06a` (built by that folder's new-org path) took this folder's deploy and then the script, twice. Both ended the same, checked by queries, metadata retrieves and Salesforce's own picklist call for each record type: Dealer Deal's Stage list is Prospecting, Proposal/Price Quote, Negotiation/Review, Closed Won, Closed Lost; Direct Deal's holds all ten in the standard order; the two processes and record types with their descriptions; both profiles' visibility, defaults and layout assignments; the two deals' accounts, record types, stages and amounts; and the Account record types unchanged. Nothing was opened in a browser, so what Tom's choice page looks like is as the video shows, not checked here.
