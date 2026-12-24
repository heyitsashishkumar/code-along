# ep-11a · The org chart gets a vote

The finished org for **The Accidental Admin, episode 11, part 1**. Start the episode from [`ep-10b`](../ep-10b/); this folder is what your org looks like at the end of part 1. The next part starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Draft:** the episode's script is draft 1 and the owner hasn't approved it yet. This folder follows the draft; a label or a step may change.

> **Edition note:** like `ep-10b`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, all 5 used (you, Tom, Lena, Danny and Diane). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`) and still adds a **trusted IP range** to the org's Network Access (from `ep-08b`). Fine in a scratch org. Never deploy this folder to a work org.

## What's in this folder

**A copy of [`ep-10b`](../ep-10b/) plus three roles, one script and this README and TROUBLESHOOTING.**

```
ep-11a/
  force-app/main/default/roles/   NEW: Chief_Revenue_Officer, Sales_Manager_Chicago, Sales_Rep_Chicago
  scripts/put-danny-diane-in-roles.apex   NEW: Danny's Manager, and Diane's and Danny's roles
  force-app/ (the rest), data/, config/, other scripts   as in ep-10b
  README.md  TROUBLESHOOTING.md           NEW: what part 1 changed and its click cards
```

## What changed in EP 11a

- **Three roles** (a deploy brings them). Each has the form's own account settings: **Opportunity Access: Edit**, **Case Access: None** (Contact Access is Edit, a setting the form hides), and no forecast sharing.

  | Role (label) | This role reports to |
  |---|---|
  | **Chief Revenue Officer** | nothing: a top role. Setup's page for it says `This role reports to: None` and `Hierarchy: Kestrel Industrial » Chief Revenue Officer` |
  | **Sales Manager, Chicago** (nobody sits in it) | Chief Revenue Officer |
  | **Sales Rep, Chicago** | Sales Manager, Chicago |

  Sales Manager, Chicago is empty here only so the video's stairs have three steps. In your own org, Help's advice applies: "Create roles only for your current requirements. Don't create temporary placeholder roles in anticipation of future needs" ([Guidelines for Success with Roles](https://help.salesforce.com/s/articleView?id=platform.setup_roles_guidelines.htm&type=5)).

  Salesforce's own sample role, **SVP Customer Experience**, sits beside them, untouched. The Roles page lists four roles; the video says "Kestrel's three".
- **Diane Foster** is in **Chief Revenue Officer** and **Danny Reyes** is in **Sales Rep, Chicago** (a script; users aren't metadata). Everyone else, you included, has **no role**.
- **Danny's Manager field is Diane Foster**, and stays set. It opens no records by itself: that is the point of the episode's wrong first try.
- **Not changed:** **Opportunity is Private · Private. Account, Contract and Asset: Public Read Only. Case: Private. Lead: Public Read/Write/Transfer.** The three deals keep their owners and close dates. Every **Grant Access Using Hierarchies** box, every profile, permission set, group and login setting, **System Administrator**, and your own user. **Salesforce licenses 5 · 5 · 0.**

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-10b` (`copy ep-10b to ep-11a`), then the episode's changes. Open the pull request or the second commit on GitHub: the green lines are the three roles, the script, and the two Markdown files. On your own computer: `git diff --no-index admin/ep-10b admin/ep-11a`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-10b`](../ep-10b/README.md#by-clicks-no-code-nothing-to-deploy)? Then do these, in order. Open Setup from the gear at the top right. **Never open your own user's page, never change System Administrator, and never click a Login link.** Nobody logs in as anyone: you prove what Diane sees with the pages below.

**The video's own clicks, before the cards:** Setup, **Users**, **Danny Reyes** (the list shows last name first): further down, **Manager** is empty. **Edit**, under **Approver Settings**, **Manager**: **Diane Foster**. **Before Save, check that "Generate new password and notify user immediately" at the foot of the form is unticked** (a save with it ticked resets that user's password and emails them). **Save.** Diane still can't see Danny's deal: a Manager opens no records.

1. **Build the three roles.** Setup, Quick Find `Roles`, **Roles** (the one under Users), **Set Up Roles** (every visit opens on **Understanding Roles**, a picture; nothing to install). **Add Role** under **Kestrel Industrial**: **Label** `Chief Revenue Officer`, **This role reports to:** leave it (it shows your company's name, and Setup later calls this a top role), leave the other settings as they are, **Save**. Back to **Roles**, **Set Up Roles**, **Add Role** under **Chief Revenue Officer**: **Label** `Sales Manager, Chicago` (**This role reports to** fills in as Chief Revenue Officer), **Save**. Back again, **Expand All**, **Add Role** under **Sales Manager, Chicago**: **Label** `Sales Rep, Chicago`, **Save**. Leave the sample role **SVP Customer Experience** alone.
2. **Put Diane first, then Danny, in their roles.** **Roles**, **Set Up Roles**, **Chief Revenue Officer**, **Assign Users to Role**, **Search:** **All Unassigned**, **Diane Foster**, **Add**, **Save**. Check now: Diane still can't see Danny's deal (the check below says **No access**), because Danny has no place on the stairs yet. Then **Sales Rep, Chicago**, **Assign Users to Role**, **All Unassigned**, **Danny Reyes**, **Add**, **Save**. Give it a moment. No **Assign Users to Role** button? The user's own **Edit**, **Role** does the same (**Generate new password** unticked before **Save**).
3. **Look at Danny's deal.** App Launcher, **Opportunities**, the list view picker, **All Opportunities**, **Brookfield Water - pumps**. **Show more actions**, **Sharing Hierarchy** (not **Sharing**, the item just above it). **View** beside **Diane Foster**: **Reason for Access: Owner**, **Relationship: Manager of Owner**, **Full Access**. Optional: Setup, **Users**, **Reyes, Danny**, **Managers in the Role Hierarchy**: **Diane Foster · Chief Revenue Officer**.

**Check without logging in as anyone.** Read the Ids, then ask Salesforce's own access check:

```bash
sf data query -o kestrel -q "SELECT Id, Name FROM User WHERE Name IN ('Diane Foster', 'Danny Reyes')"
sf data query -o kestrel -q "SELECT Id, Name FROM Opportunity WHERE Name IN ('Brookfield Water - pumps', 'Brookfield Water - Lakeside plant')"
sf data query -o kestrel -q "SELECT RecordId, HasReadAccess, HasEditAccess, MaxAccessLevel FROM UserRecordAccess WHERE UserId = '<Diane's user Id>' AND RecordId = '<the pumps deal's Id>'"
```

Diane on the pumps deal: **no access** before both of them are in roles (a Manager alone, or Diane's role alone, changes nothing), **all** after. Danny on Lakeside, Diane's deal: **no access** throughout. Change the Ids to check the other pairs.

*The click paths in this README follow the script's draft 1 and a click walk by the script's authors in a scratch org built from `ep-10b`. The folder's own tests were CLI only (see Tested).*

### A Trailhead hands-on org does differently

**Not walked in a Trailhead Playground.** What the channel's Playground showed when it was only looked at (not clicked in):

- It **already has Salesforce's sample role tree**: 18 roles under **CEO**. Build Kestrel's three beside them, under your company's name, and leave the sample roles alone. Your own user has **no role**; leave it that way.
- **No Danny or Diane.** A Developer Edition allows two users and one Salesforce license is free, so you can make **one extra user** (an `example.com` email, no emailed password) and put them in **Sales Rep, Chicago**. Nobody sits above them unless you put yourself in a role, which this folder tells you not to. So: the first click card works on its own; for the others, watch the video, or do step 2 and the Managers list on your extra user (**Managers in the Role Hierarchy** shows **[0]** until someone sits in a role above theirs). A Salesforce Platform user can't test deals (no Opportunity access).
- **Its deals may be Public Read/Write** unless `ep-10a`'s card made them Private. While they are, roles change nothing visible on deals, and the role form hides **Opportunity Access** (Help, "Role Fields").
- Help says roles are available in Developer Edition orgs. Not clicked here.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder and run the steps below (they are `ep-10b`'s, plus one line at the end).
- **The org you already have** (your `kestrel` org at the end of `ep-10b`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-11a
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

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-11a`.) Every line except `put-danny-diane-in-roles.apex` is `ep-10b`'s list ([its README](../ep-10b/README.md#deploy-it)). **This episode adds one line**, `put-danny-diane-in-roles.apex`: the deploy before it already brings the three roles, and the script then sets Danny's Manager and puts Diane and Danny in their roles. Run it again and it says `Already there, skipped` for each part.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 10, part 2 (`ep-10b`). From **this** folder:

```bash
cd code-along/admin/ep-11a
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
sf apex run --file scripts/put-danny-diane-in-roles.apex
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. It ends with `Status: Succeeded` and brings the three roles. **No recalculation to wait for:** deals stay Private.
- **The script** needs Danny and Diane, so it comes after `ep-08a`'s `add-danny-diane.apex` (your org already ran it). It says what it did, and it is safe to run twice. It sends no email and doesn't touch a password.
- **No other script, and don't load `data/`.** Your org already has everything else.
- Did the by-clicks cards instead? You already have this folder's end state. Run the deploy only if you want this folder's exact role settings: it overwrites the three roles with the files here, and it never touches your users.
- **Not on `ep-10b` yet** (your org is at the end of `ep-10a`)? Do `ep-10b`'s existing-org steps first.
- **Your own user has no role, and stays that way.** The script never touches it.

### What a deploy can't do

- **Who sits in which role, and Danny's Manager.** Users aren't metadata, so the script updates the two users, as the clicks do.
- **Looking at the Sharing Hierarchy.** It's a page that shows what happened; a deploy leaves nothing to see.
- **A hands-on org's licenses, and its sample roles.** A deploy can't give a Trailhead org more Salesforce licenses, and this folder can't be deployed there.

## What you should see

- **Setup, Roles:** **Chief Revenue Officer** (reports to none) › **Sales Manager, Chicago** › **Sales Rep, Chicago**, and the sample role **SVP Customer Experience** beside them.
- **Users:** **Diane Foster** in **Chief Revenue Officer**; **Danny Reyes** in **Sales Rep, Chicago**, his **Manager** **Diane Foster**. Everyone else, you included, has no role.
- **Setup, Sharing Settings, Organization-Wide Defaults:** as `ep-10b`: **Opportunity: Private** (internal) and **Private** (external). Account, Contract and Asset: **Public Read Only**. Case: **Private**. Lead: **Public Read/Write/Transfer**.
- **Who can read which deal** (what the CLI check shows): the admin all three; **Diane** her Lakeside deal **and Danny's pumps deal**, both with full access, and **not Pennine's**; **Danny** only his pumps deal, and **not Lakeside**; **Lena** none. **Tom** is as `ep-10b` left him.
- **Brookfield Water - pumps, Sharing Hierarchy:** **Danny Reyes**, **Diane Foster** and you at **Full Access**, and Salesforce's two system users (Integration User, Security User) at **Read Only** (5 items); **View** beside Diane: **Owner · Manager of Owner**.
- **Salesforce still 5 · 5 · 0.**


> **Tested:** 24 Dec 2026, Salesforce CLI 2.138.6, one-day Enterprise scratch orgs on a Dev Hub, CLI only (nobody logged in as anyone; nothing was opened in a browser). **A new org** followed the new-org path to the end (the roles came with the deploy). Before the script it showed Diane **no access** to Danny's pumps deal; with only Diane's role set it still showed **no access**; the script then skipped Diane (already in her role), set Danny's Manager, put Danny in his role, and a second run said `Already there, skipped` three times. **An org built by `ep-10b`'s new-org path** took this folder's existing-org path: with only Danny's Manager set (by `sf data update record`) Diane had **no access**; the deploy Succeeded (no recalculation), the script set the two roles, and a second run skipped all three. Both ended identical, read back by SOQL: roles **Chief Revenue Officer** (no parent) › **Sales Manager, Chicago** › **Sales Rep, Chicago** (each Opportunity Edit, Case None, Contact Edit, no forecast sharing) beside **SVP Customer Experience**; Diane in Chief Revenue Officer, Danny in Sales Rep, Chicago with Manager Diane Foster, Tom, Lena and the admin without a role; Opportunity **None (Private)**, Account Read, Case None; Salesforce 5 · 5; access to each deal (UserRecordAccess): Diane **all** on Danny's pumps deal and on Lakeside and **none** on Pennine's; Danny **all** on his own and **none** on Lakeside and Pennine's; Lena none on all three; Tom none on all three in both orgs. A deploy run again said `No changes to deploy`. **Not tested:** the Setup clicks (the role form, Assign Users to Role, the Sharing Hierarchy, Managers in the Role Hierarchy) by browser, a login as anyone, and a Trailhead hands-on org (a Playground).
