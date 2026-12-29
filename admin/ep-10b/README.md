# ep-10b · The floor, not the ceiling

The finished org for **The Accidental Admin, episode 10, part 2**. Start the episode from [`ep-10a`](../ep-10a/); this folder is what your org looks like at the end of part 2, which is **exactly how it looked at the end of part 1**. The next episode starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Edition note:** like `ep-10a`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, all 5 used (you, Tom, Lena, Danny and Diane). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`) and still adds a **trusted IP range** to the org's Network Access (from `ep-08b`). Fine in a scratch org. Never deploy this folder to a work org.

## What's in this folder

**A plain copy of [`ep-10a`](../ep-10a/), with this README and TROUBLESHOOTING.** No metadata and no script changed. Part 2 teaches by trying things out and putting them back, so there is nothing new to deploy.

```
ep-10b/
  force-app/, scripts/, data/, config/   as in ep-10a (Opportunity Private, Danny's pumps deal, Diane's Lakeside deal)
  README.md  TROUBLESHOOTING.md          NEW: what part 2 raised, lowered and only looked at, and its click cards
```

## What changed in EP 10b

**Nothing, for good.** Part 2 does these in the video, and your org ends where part 1 left it:

- **Raised, then lowered.** **Opportunity** goes up to **Public Read Only** (the new value shows at once; Salesforce then spends about 30 to 55 seconds tidying up) and back down to **Private** (the page shows the old value, with a yellow banner, until the recalculation finishes).
- **Only looked at, then Cancel.** The whole Organization-Wide Defaults table: every object's own default, including **Installed Unit** (and **Covered Unit**), which is **Controlled by Parent** and **isn't on the Edit page at all**, because a master-detail child follows its parent and can't be changed. **Contact's** list, opened and read, nothing picked. **Cancel**.
- **A save Setup refuses.** On **Account, Contract and Asset**, **Default External Access** offers **Public Read/Write**, but **Save** is refused, because the outside default can't be more open than the inside one (Account's inside default is Public Read Only). Nothing is saved. **Cancel**.
- **Not changed:** every default you start with. **Opportunity is Private · Private. Account, Contract and Asset: Public Read Only. Contact and Order: Controlled by Parent. Case: Private. Lead: Public Read/Write/Transfer.** The three deals keep their owners. Every profile, permission set, group and user, **System Administrator**, and every login setting.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-10a` (`copy ep-10a to ep-10b`), then the episode's README and TROUBLESHOOTING. Open the pull request or the second commit on GitHub: only the two Markdown files differ. On your own computer: `git diff --no-index admin/ep-10a admin/ep-10b`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-10a`](../ep-10a/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 10b's cards, in order. Open Setup from the gear at the top right. **Never open your own user's page, never change System Administrator, and never click a Login link.** Change **only the Opportunity row**, and never save anything on the **Account** row.

1. **Raise deals, then put them back.** Setup, Quick Find `Sharing Settings`, **Sharing Settings**, **Organization-Wide Defaults**, **Edit**. **Opportunity**, **Default Internal Access**: **Public Read Only**. **Save**, **OK** to the browser's question. The row shows the new value at once; the yellow banner stays for about a minute while Salesforce tidies up. **Wait until the banner is gone** (refresh after a minute), then **Edit** again, **Opportunity**: **Private**, **Save**, **OK**, wait about a minute, refresh: **Private**. If **Edit** says `Invalid Data`, the last change is still running: **Cancel**, wait, refresh.
2. **Find what you can't change.** Setup, **Sharing Settings**, **Organization-Wide Defaults**, scroll to the bottom: **Installed Unit** says **Controlled by Parent** (so does **Covered Unit**). **Edit**, scroll to the bottom: they aren't there. Open **Contact's** **Default Internal Access** list, read its four entries (**Controlled by Parent**, **Private**, **Public Read Only**, **Public Read/Write**), pick nothing. **Cancel**.
3. **Try the outside default.** **Edit**. **Account, Contract and Asset**, **Default External Access**: pick **Public Read/Write**, **Save**, **OK**. Read Setup's error under the row (the outside default can't be more open than the inside one), then **Cancel**. Nothing is saved. **Never change Account's internal list here:** picking **Private** for it also switches deals and cases to Private.

*The click paths in this README follow the episode's approved script. They were checked against the plan and a click walk by the script's authors, not yet by this folder's tests: the folder's tests were CLI only (see Tested).*

### A Trailhead hands-on org does differently

**Not walked in a Trailhead Playground.** What the channel's Playground showed when it was only looked at (not clicked in):

- Its **Opportunity** row may start at **Public Read/Write** unless part 1's card changed it, **Account** at **Public Read/Write**, **Lead and Case** at **Public Read/Write/Transfer**. Look at your own rows first and say what yours says.
- **Card 3 can save there.** If your Account row is **Public Read/Write**, an outside **Public Read/Write** is allowed and would save, and start a recalculation. If your Account row says that, **don't Save: Cancel.**
- No Danny or Diane, and none of this part's cards needs a second user. About 18 sample roles (next episode's). **Installed Unit** is only there if episodes 3 and 5's cards made it (on a master-detail to Account).
- Help says org-wide defaults can be changed in a Developer Edition org (a Playground is one). Not clicked here.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder and run the steps below (they are `ep-10a`'s, which end the same).
- **The org you already have** (your `kestrel` org at the end of `ep-10a`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-10b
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

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-10b`.) Every line is `ep-10a`'s list ([its README](../ep-10a/README.md#deploy-it)). **This episode adds no line.** Part 2 changes nothing for good: it raises a default and lowers it again, and only looks at the rest. So the list is `ep-10a`'s, and the new org ends exactly as `ep-10a`'s does. Each script says `Already there, skipped` if you run it again.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 10, part 1 (`ep-10a`). From **this** folder:

```bash
cd code-along/admin/ep-10b
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. It ends with `Status: Succeeded` and changes nothing that matters: this folder's files are `ep-10a`'s. The Opportunity default is already Private, so **no recalculation starts**.
- **No script to run, and don't load `data/`.** Your org already has everything.
- Did part 2's cards? You already have this folder's end state, **as long as Opportunity is back at Private** (card 1) and you saved nothing on the Account row. Check Sharing Settings; if Opportunity says Public Read Only, do card 1's second half, or run the deploy: it puts Private back, and the recalculation takes about 30 to 55 seconds.
- **Not on `ep-10a` yet** (your org is at the end of `ep-09b`)? Do `ep-10a`'s existing-org steps first.

### What a deploy can't do

- **Raising, lowering and looking.** Part 2 is about trying settings and reading what Setup says, and a deploy leaves nothing to see. That is why this folder has no new files.
- **A hands-on org's licenses.** A deploy can't give a Trailhead org more Salesforce licenses.

## What you should see

The same as `ep-10a`:

- **Setup, Sharing Settings, Organization-Wide Defaults:** **Opportunity: Private** (internal) and **Private** (external). Account, Contract and Asset: **Public Read Only**. Case: **Private**. Lead: **Public Read/Write/Transfer**. Contact and Order: **Controlled by Parent**. **Installed Unit** and **Covered Unit**: **Controlled by Parent** at the bottom of the table (not on Edit).
- **Brookfield Water - pumps:** owner **Danny Reyes**. **Brookfield Water - Lakeside plant:** owner **Diane Foster**. **Pennine Pumps - Manchester:** owner the admin.
- **Salesforce still 5 · 5 · 0.**



> **Tested:** 24 Dec 2026, Salesforce CLI 2.138.6, two one-day Enterprise scratch orgs on a Dev Hub, CLI only (nobody logged in as anyone; nothing was opened in a browser). **A new org** followed the new-org path to the end; running the last script again said `Already there, skipped`. **The org built by `ep-09b`'s new-org path and then taken through `ep-10a`'s existing-org path** took this folder's existing-org path: the deploy Succeeded and **no new recalculation started** (the audit trail had no new `owd` row). Both ended identical to `ep-10a`'s end state, read back by SOQL: Organization defaults **Opportunity None (Private)**, Account Read (Public Read Only), Case None (Private), Lead ReadEditTransfer, Contact ControlledByParent; Brookfield Water - pumps owned by Danny, Brookfield Water - Lakeside plant (Direct Deal, USD 400,000) by Diane, Pennine Pumps - Manchester by the admin; Salesforce 5 · 5; access to each deal (UserRecordAccess): Danny all on his pumps deal and none on the other two, Diane all on Lakeside and none on the other two, Lena none, the admin all; Tom none on the Brookfield deals, and on Pennine's the same as `ep-10a` (read only in the upgraded org, none in the new one). **Not tested:** the raise, the lower and the refused save by clicks (nothing was opened in a browser), a login as anyone, and a Trailhead hands-on org (a Playground). **Tested again 29 Dec 2026**, with the same results on both paths: a new org from this folder, and the upgraded org given this folder's deploy (Succeeded, no new recalculation) read back the same as `ep-10a`'s end state.
