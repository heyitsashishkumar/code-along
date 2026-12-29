# ep-10a · Danny can see Diane's deals

The finished org for **The Accidental Admin, episode 10, part 1**. Start the episode from [`ep-09b`](../ep-09b/); this folder is what your org looks like at the end of part 1. Part 2 ([`ep-10b`](../ep-10b/)) starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Edition note:** like `ep-09b`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, all 5 used (you, Tom, Lena, Danny and Diane). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`) and still adds a **trusted IP range** to the org's Network Access (from `ep-08b`). Fine in a scratch org. Never deploy this folder to a work org.

## What's in this folder

Everything from `ep-09b`, plus the changes marked NEW or CHANGED:

```
ep-10a/
  force-app/main/default/objects/
    Opportunity/Opportunity.object-meta.xml   CHANGED: the org-wide default is Private (it was Public Read Only); external access is Private as before
    Opportunity/listViews/All_Opportunities.listView-meta.xml   NEW: the All Opportunities list view (every deal, with the owner's full name)
    Case/Case.object-meta.xml                 NEW: pins Case at Private (a new Enterprise org already has this; the file makes every path agree)
    Lead/Lead.object-meta.xml                 NEW: pins Lead at Public Read/Write/Transfer (likewise)
    everything else                           as in ep-09b
  scripts/give-deals-their-owners.apex        NEW: gives Danny his pumps deal, adds Lakeside and gives it to Diane (safe to run twice)
  README.md  TROUBLESHOOTING.md
```

## What changed in EP 10a

- **Who owns which deal.** **Brookfield Water - pumps** is **Danny Reyes's**. A new deal, **Brookfield Water - Lakeside plant** (a **Direct Deal** on **Brookfield Water**, **USD 400,000**, stage **Prospecting**, close date **31 March 2027**), is **Diane Foster's**. **Pennine Pumps - Manchester** is still the admin's.
- **Opportunity's org-wide default is Private.** Before, everyone could read every deal (Public Read Only). Now a user starts with the deals they own and nothing else. External access was already Private.
- **Case and Lead are written down.** Case stays **Private** and Lead stays **Public Read/Write/Transfer**, the values a new Enterprise scratch org starts with. Nothing changes for them; the files only make sure every path ends the same, so part 2 can say what your Case row reads.
- **Not changed:** Account, Contract and Asset (Public Read Only), Contact and Order (Controlled by Parent), every other default, every profile, permission set and group, the users, **System Administrator**, and every login setting. In particular **Kestrel Sales Rep** ends exactly as it was in `ep-09b`: the video takes Opportunities off the profile to show it doesn't work, and puts the four ticks back.

> **Deploy and clicks are two sides of one thing.** The Private default is metadata, so a deploy changes it. **Who owns a deal**, and the new deal itself, are records, not metadata, so a script does what the video does by clicks.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-09b` (`copy ep-09b to ep-10a`), then the episode's changes. Open the pull request or the second commit on GitHub: green lines are what episode 10a added. On your own computer: `git diff --no-index admin/ep-09b admin/ep-10a`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-09b`](../ep-09b/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 10a's cards, in order. Open Setup from the gear at the top right. **Never open your own user's page, never change System Administrator, and never click a Login link** (the episode shows what Danny can't see without anyone logging in as him).

1. **The bust: take Opportunities off the reps' profile (optional, and put it back).** Setup, **Profiles**, **Kestrel Sales Rep**, **Edit**. Under **Standard Object Permissions**, **Opportunities**: untick **Read**. Create, Edit and Delete untick with it, and the browser warns about cascade delete: click **OK**. **Save**. Danny's **View Summary** now has no Opportunity row: a profile is a key to the whole object, and can't pick single deals. **Put it back at once:** **Edit** again, tick **Delete** (Read and Edit tick with it), tick **Create**, **Save**. The row reads Read, Create, Edit and Delete again, as in `ep-09b`. Never do this on Accounts.
2. **Look at who owns the deals.** App Launcher, search `Opportunities`, open **Opportunities** (the Kestrel Service app has no Opportunities tab). In the list picker choose **All Opportunities** (this folder adds it; if you did these cards by clicks only, use the **Search** box at the top for `Brookfield Water` instead). Its **Opportunity Owner** column shows each deal's owner. Open **Brookfield Water - pumps** and **Pennine Pumps - Manchester**: the **Opportunity Owner** is the admin, for both.
3. **Give the pumps deal to Danny.** Open **Brookfield Water - pumps**, **Show more actions**, **Change Owner**, **Select New Owner**, type `Danny Reyes` and pick the row, leave **Send Notification Email** unticked, **Submit**.
4. **Make Lakeside, and give it to Diane.** Opportunities, **New**, record type **Direct Deal**, **Next**. Opportunity Name `Brookfield Water - Lakeside plant`, Account Name `Brookfield Water`, Close Date `3/31/2027`, Stage `Prospecting`, Amount `400,000` (USD). **Save**. The owner is you, because you made it. **Show more actions**, **Change Owner**, `Diane Foster`, email unticked, **Submit**.
5. **Read the default first.** Setup, Quick Find `Sharing Settings`, **Sharing Settings**, **Organization-Wide Defaults**. The **Opportunity** row says **Public Read Only** under **Default Internal Access**. Just look: nothing to save yet.
6. **Make deals Private.** On that page, **Edit**. **Opportunity**, **Default Internal Access**: **Private**. **Save**, and **OK** to the browser's question. Change only the Opportunity row. A yellow banner appears and the row **still says Public Read Only**: lowering a default keeps the old value on the page until Salesforce has worked through every deal. **Wait about a minute** (about 30 to 55 seconds in our tests, in this small org), then refresh: **Private**, **Private**.
7. **Look at Lakeside's Sharing Hierarchy.** Open **Brookfield Water - Lakeside plant**, **Show more actions**, **Sharing Hierarchy**, then **View** beside **Diane Foster**: her reason is **Owner**. Then open **Brookfield Water - pumps** (Danny's) the same way: **View** beside **Danny Reyes** says **Owner** there too. The page lists only people who get more than the floor, and you, as the admin, still see every deal at any default. So the page can't show you what **Danny** can't see: the episode proves that without anyone logging in as him, and so does the check below.

**Check without logging in as anyone:** `sf data query -o kestrel -q "SELECT RecordId, HasReadAccess, HasEditAccess FROM UserRecordAccess WHERE UserId = '<Danny's user Id>' AND RecordId = '<the Lakeside deal's Id>'"` says no read access for Danny. Read the two Ids from `sf data query -o kestrel -q "SELECT Id, Name FROM User WHERE Name = 'Danny Reyes'"` and the same for the deal.

*The click paths in this README follow the episode's approved script. They were checked against the plan and a click walk by the script's authors, not yet by this folder's tests: the folder's tests were CLI only (see Tested).*

### A Trailhead hands-on org does differently

**Not walked in a Trailhead Playground.** What the channel's Playground showed when it was only looked at (not clicked in):

- **Opportunity may start at Public Read/Write**, not Public Read Only, and **Lead and Case at Public Read/Write/Transfer**. Look at your own rows first (card 5) and say what yours says.
- **No Danny or Diane.** There is no free Salesforce license after episode 2. **Give the pumps deal to Tom** (card 3), **keep Lakeside as yours** (card 4: skip the owner change), and **never use your own user as Danny**. `give-deals-their-owners.apex` finds no Danny or Diane there and changes nothing.
- It already has **All Opportunities** and **My Opportunities** list views, and about 18 sample roles (the roles are next episode's: results for users who have one can differ).
- Changing a default by clicks in a Playground hasn't been walked here. Help says Developer Edition has it. If it won't save, leave it as it is and read on.
- You are the admin, so you see every deal at any default; **View** in the Sharing Hierarchy says **Owner** for your own deal.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder and run `ep-09b`'s steps, plus this episode's one script, as below.
- **The org you already have** (your `kestrel` org at the end of `ep-09b`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-10a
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
sf apex run --file scripts/add-new-reps-inactive.apex
sf apex run --file scripts/add-danny-diane.apex
sf apex run --file scripts/move-danny-to-sales-rep.apex
sf apex run --file scripts/give-danny-contract-reps.apex
sf apex run --file scripts/give-deals-their-owners.apex
sf org open
```

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-10a`.) Everything up to `give-danny-contract-reps.apex` is `ep-09b`'s list ([its README](../ep-09b/README.md#deploy-it)). **This episode adds one line**, the last script, `give-deals-their-owners.apex`, which needs Danny, Diane and Brookfield Water's deals to exist. The two deploys already carry the **Private** default for Opportunity and the Case and Lead files. Each script says `Already there, skipped` if you run it again.

**In a new org the Private default goes in before any deal exists.** The deploy still starts one short recalculation (about a minute, because it raises Account to Public Read Only); it is usually done by the last script. If Sharing Settings shows the yellow banner, wait and refresh. Everything is ready when the last script has run.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 9, part 2 (`ep-09b`). From **this** folder:

```bash
cd code-along/admin/ep-10a
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
```

Then **wait for the sharing recalculation**. Lowering Opportunity to Private makes Salesforce work through every deal, and it takes **about 30 to 55 seconds** in this small org. The deploy can say `Status: Succeeded` before it finishes. Watch for it either way:

- **Setup:** Quick Find `Background Jobs`: the **Organization-Wide Default Update** rows say **Completed**; or Sharing Settings, refresh, and the yellow banner is gone.
- **Or the CLI:** run this until a row says `owdUpdateFinished` with a time **after your deploy** (older rows are your org's first build):

```bash
sf data query -q "SELECT CreatedDate, Action FROM SetupAuditTrail WHERE Action LIKE 'owd%' ORDER BY CreatedDate DESC LIMIT 5"
```

Then give the deals their owners:

```bash
sf apex run --file scripts/give-deals-their-owners.apex
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. It ends with `Status: Succeeded`. It makes Opportunity **Private** and writes down Case and Lead; everything else is as `ep-09b` left it.
- **The script** needs Danny and Diane, so it comes after `ep-09b`'s. It is safe to run twice.
- **Never load `data/` into this org**, and don't run any other script: your org already has their work.
- Did the by-clicks cards instead? You already have the Private default and the owners. Run the deploy only if you want this folder's exact settings. If you did card 1's untick, make sure Kestrel Sales Rep's four Opportunity ticks are back (card 1), or `Kestrel Sales Rep` is replaced by this folder's copy when you deploy.
- **Not on `ep-09b` yet** (your org is at the end of `ep-09a`)? Do `ep-09b`'s existing-org steps first, then these.

### What a deploy can't do

- **Who owns a deal, and the new deal.** Records aren't metadata, so a script adds Lakeside and changes owners, as the clicks do.
- **Waiting for the recalculation.** A deploy starts it; you wait for it to finish.
- **Looking at the Sharing Hierarchy.** It's a page that shows what happened; a deploy leaves nothing to see.
- **A hands-on org's licenses.** A deploy can't give a Trailhead org more Salesforce licenses.

## What you should see

- **Setup, Sharing Settings, Organization-Wide Defaults:** **Opportunity: Private** (internal) and **Private** (external). Account, Contract and Asset: **Public Read Only**. Case: **Private**. Lead: **Public Read/Write/Transfer**.
- **Brookfield Water - pumps:** owner **Danny Reyes**. **Brookfield Water - Lakeside plant:** owner **Diane Foster**, **Direct Deal**, **USD 400,000.00**, close **3/31/2027**, stage **Prospecting**. **Pennine Pumps - Manchester:** owner the admin (your own name).
- **Who can read which deal** (what the CLI check shows): the admin all three; **Danny** only his pumps deal, with full access; **Diane** only Lakeside, with full access; **Lena** none. **Tom** (who owns the account Pennine Pumps) is the odd one out: on `Pennine Pumps - Manchester` he can read it in an org you upgraded from `ep-09b`, and has no access in a new org built from this folder. The two paths differ because Salesforce works out an account owner's share of the deals on its account when the account is made. The episode never claims it: it belongs to episode 12 (sharing beyond the default). On Lakeside and the pumps deal Tom has none, on both paths.
- **Salesforce still 5 · 5 · 0.** Everything else: as `ep-09b`.


> **Tested:** 24 Dec 2026, Salesforce CLI 2.138.6, two one-day Enterprise scratch orgs on a Dev Hub, CLI only (nobody logged in as anyone; nothing was opened in a browser). **A new org** followed the new-org path to the end. **An org built by `ep-09b`'s new-org path** took this folder's existing-org path: the deploy (Succeeded) and then the script; the Opportunity recalculation took **32 seconds** (the audit trail's `owdInternalUpdateStartedForEntity` to `owdUpdateFinished`). The script was run twice in each: the second run said `Already there, skipped`. Both ended the same, read back by SOQL: Organization defaults **Opportunity None (Private)**, Account Read (Public Read Only), Case None (Private), Lead ReadEditTransfer, Contact ControlledByParent, Campaign All; **Brookfield Water - pumps** owned by Danny; **Brookfield Water - Lakeside plant** a Direct Deal, USD 400,000, Prospecting, 3/31/2027, owned by Diane; **Pennine Pumps - Manchester** still the admin's; Danny on Kestrel Sales Rep, Diane, Lena and Tom on Standard User; **Salesforce 5 · 5**. **Access to each deal** (UserRecordAccess): Danny on his pumps deal read, edit and delete true, on Lakeside **no access**, on Pennine's no access; Diane on Lakeside all, on Danny's pumps deal **no access**; Lena none; the admin all on every deal. **Tom** on Pennine Pumps - Manchester (his account): **read only** in the org upgraded from `ep-09b`, **no access** in the new org (the two paths differ, as the "What you should see" note says); none on the Brookfield deals. **Not tested:** the clicks in a browser (the bust's untick and tick, Change Owner, the Sharing Settings edit and the Sharing Hierarchy), a login as anyone, and a Trailhead hands-on org (a Playground). **Tested again 29 Dec 2026** (the same CLI, three one-day orgs, after `main` was merged in), with the same results on both paths: the recalculation on the existing-org path took 51 seconds, the second script run said `Already there, skipped`, and a retrieve showed the Private default, Case Private, Lead Public Read/Write/Transfer, the All Opportunities list view and Kestrel Sales Rep's four Opportunity ticks.
