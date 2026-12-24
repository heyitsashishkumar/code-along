# ep-11b · Can managers just read?

The finished org for **The Accidental Admin, episode 11, part 2**. Start the episode from [`ep-11a`](../ep-11a/); this folder is what your org looks like at the end of part 2, which is **exactly how it looked at the end of part 1**. The next episode starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Draft:** the episode's script is draft 1 and the owner hasn't approved it yet. This folder follows the draft; a label or a step may change.

> **Edition note:** like `ep-11a`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, all 5 used (you, Tom, Lena, Danny and Diane). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`) and still adds a **trusted IP range** to the org's Network Access (from `ep-08b`). Fine in a scratch org. Never deploy this folder to a work org.

## What's in this folder

**A plain copy of [`ep-11a`](../ep-11a/), with this README and TROUBLESHOOTING.** No metadata and no script changed. Part 2 teaches by looking at things and by taking one role away and putting it back, so there is nothing new to deploy.

```
ep-11b/
  force-app/, scripts/, data/, config/   as in ep-11a (three roles, Diane and Danny in them, Private deals)
  README.md  TROUBLESHOOTING.md          NEW: what part 2 looked at and put back, and its click cards
```

## What changed in EP 11b

**Nothing, for good.** Part 2 does these in the video, and your org ends where part 1 left it:

- **Only looked at, then Cancel.** Setup, Sharing Settings, **Organization-Wide Defaults**, **Edit**: the **Opportunity** row's last column, **Grant Access Using Hierarchies**, ticked and **greyed out**, like every standard object's box. Nothing to untick, nothing saved. **Cancel**. The same column on the view page, top to bottom.
- **Only read.** The **Users** list: each person's **Role** and **Profile** (change nothing). Optional: the **New User** form, read and cancelled (make no user).
- **Taken off, then put back.** **Danny Reyes**'s **Role** goes to **<None Specified>** and his page shows **Managers in the Role Hierarchy [0]**; Diane can't see his deal while it's off. Then **Edit**, **Role**: **Sales Rep, Chicago**, and his page shows **[1], Diane Foster** again. A moment later she can read his deal again. Never your own user.
- **Not changed:** every default you start with. **Opportunity is Private · Private. Account, Contract and Asset: Public Read Only. Case: Private. Lead: Public Read/Write/Transfer.** The three deals keep their owners. The three roles, **Diane** in Chief Revenue Officer, **Danny** in Sales Rep, Chicago with Manager **Diane Foster**, every profile, permission set, group and user, **System Administrator**, and every login setting.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-11a` (`copy ep-11a to ep-11b`), then the episode's README and TROUBLESHOOTING. Open the pull request or the second commit on GitHub: only the two Markdown files differ. On your own computer: `git diff --no-index admin/ep-11a admin/ep-11b`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-11a`](../ep-11a/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 11b's cards, in order. Open Setup from the gear at the top right. **Never open your own user's page, never change System Administrator, and never click a Login link.** Save nothing on the Sharing Settings page, and before each **Save** on a user's Edit page, check that **"Generate new password and notify user immediately"** at the foot of the form is unticked (a save with it ticked resets that user's password and emails them).

1. **Find the box you can't untick.** Setup, Quick Find `Sharing Settings`, **Sharing Settings**, **Organization-Wide Defaults**, **Edit**. The **Opportunity** row, last column, **Grant Access Using Hierarchies**: ticked and greyed. Scroll down the column: every standard object's box looks the same. **Don't click the boxes, and save nothing.** **Cancel.**
2. **Read each person's Role and Profile.** Setup, Quick Find `Users`, **Users**. Read the **Role** and **Profile** columns row by row. Who shares a profile but not a role? Change nothing.
3. **Take a role away, then put it back.** Setup, **Users**, **Danny Reyes**, **Edit**. **Role**: **<None Specified>**, **Save** (no warning appears). His page: **Role** blank; the link **Managers in the Role Hierarchy** at the top shows **[0]**. **Edit**, **Role**: **Sales Rep, Chicago**, **Save**: **[1], Diane Foster**. Check without logging in as anyone, in between and after, with `ep-11a`'s `UserRecordAccess` query: Diane on Danny's pumps deal is **no access** while his role is off, and **all** a moment later once it is back.

*The click paths in this README follow the script's draft 1 and a click walk by the script's authors. The folder's own tests were CLI only (see Tested).*

### A Trailhead hands-on org does differently

**Not walked in a Trailhead Playground.** What the channel's Playground showed when it was only looked at (not clicked in):

- Its **sample role tree** (18 roles under CEO) is there, and **your own user has no role**. As the admin you still see every deal.
- **No Danny or Diane.** Cards 1 and 2 need nobody but you (card 2 reads your own few rows). Card 3 works on the **extra user** from part 1, if you made one: its role goes blank and then back, and its **Managers in the Role Hierarchy** lists only whoever sits above it. With nobody above, it stays **[0]** both times. No extra user? Watch card 3.
- **Your deals may be Public Read/Write** unless `ep-10a`'s card made them Private. The Opportunity box is still ticked and greyed (Help: it can't be changed for a standard object).

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder and run the steps below (they are `ep-11a`'s, which end the same).
- **The org you already have** (your `kestrel` org at the end of `ep-11a`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-11b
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
sf apex run --file scripts/put-danny-diane-in-roles.apex
sf org open
```

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-11b`.) Every line is `ep-11a`'s list ([its README](../ep-11a/README.md#deploy-it)). **This episode adds no line.** Part 2 changes nothing for good, so the new org ends exactly as `ep-11a`'s does. Each script says `Already there, skipped` if you run it again.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 11, part 1 (`ep-11a`). From **this** folder:

```bash
cd code-along/admin/ep-11b
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. It changes nothing that matters: this folder's files are `ep-11a`'s, so it says `No changes to deploy` or `Status: Succeeded`.
- **No script to run, and don't load `data/`.** Your org already has everything. Danny's role and Manager are as part 1 left them **as long as you put his role back** (card 3). If you didn't, run `sf apex run --file scripts/put-danny-diane-in-roles.apex`: it gives him his role again and skips what is already set.
- **Not on `ep-11a` yet** (your org is at the end of `ep-10b`)? Do `ep-11a`'s existing-org steps first.

### What a deploy can't do

- **Looking, cancelling, taking a role away and putting it back.** Part 2 is about trying things and reading what Setup says, and a deploy leaves nothing to see. That is why this folder has no new files.
- **The Grant Access Using Hierarchies box.** It isn't in an object's metadata, so no file here sets or reads it. It is Setup only: Sharing Settings, Organization-Wide Defaults, Edit.
- **A hands-on org's licenses and sample roles.** A deploy can't give a Trailhead org more Salesforce licenses, and this folder can't be deployed there.

## What you should see

The same as `ep-11a`:

- **Setup, Roles:** **Chief Revenue Officer** (reports to none) › **Sales Manager, Chicago** › **Sales Rep, Chicago**, and the sample role **SVP Customer Experience** beside them.
- **Users:** **Diane Foster** in **Chief Revenue Officer**; **Danny Reyes** in **Sales Rep, Chicago**, his **Manager** **Diane Foster**. Everyone else, you included, has no role.
- **Setup, Sharing Settings, Organization-Wide Defaults:** as `ep-11a`: **Opportunity: Private** (internal) and **Private** (external). Account, Contract and Asset: **Public Read Only**. Case: **Private**. Lead: **Public Read/Write/Transfer**.
- **Who can read which deal** (what the CLI check shows): the admin all three; **Diane** her Lakeside deal **and Danny's pumps deal**, both with full access, and **not Pennine's**; **Danny** only his pumps deal, and **not Lakeside**; **Lena** none. **Tom** is as `ep-10b` left him.
- **Brookfield Water - pumps, Sharing Hierarchy:** **Danny Reyes**, **Diane Foster** and you at **Full Access**, and Salesforce's two system users (Integration User, Security User) at **Read Only** (5 items); **View** beside Diane: **Owner · Manager of Owner**.
- **Salesforce still 5 · 5 · 0.**



> **Tested:** 24 Dec 2026, Salesforce CLI 2.138.6, one-day Enterprise scratch orgs on a Dev Hub, CLI only (nobody logged in as anyone; nothing was opened in a browser). **A new org** followed the new-org path to the end (the deploy brought the three roles, the last script set Danny's Manager and the two roles). **An org at the end of `ep-11a`** (built by `ep-10b`'s new-org path, then taken through `ep-11a`'s existing-org path) took this folder's existing-org path: the deploy said `No changes to deploy`. Part 2's change was then done by command, as card 3 does by clicks: Danny's role taken off (UserRoleId cleared; his Manager stayed Diane Foster), which made Diane's access to his pumps deal **none** (Danny kept **all** on his own deal), and put back with the script, which said `Already there, skipped` for the Manager and Diane and `Put Danny Reyes in Sales Rep, Chicago`, after which Diane had **all** again. Both orgs ended identical to `ep-11a`'s end state, read back by SOQL: roles Chief Revenue Officer (no parent) › Sales Manager, Chicago › Sales Rep, Chicago beside SVP Customer Experience; Diane in Chief Revenue Officer, Danny in Sales Rep, Chicago with Manager Diane Foster; Opportunity **None (Private)**, Account Read, Case None; Salesforce 5 · 5; access to each deal (UserRecordAccess): Diane **all** on Lakeside and on Danny's pumps deal and **none** on Pennine's; Danny **all** on his own and **none** on the other two; Lena and Tom none on all three. **Not tested:** the Setup clicks (the Sharing Settings Edit page and its Cancel, the Users list, Danny's Edit and his Managers in the Role Hierarchy list) by browser, a login as anyone, and a Trailhead hands-on org (a Playground).
