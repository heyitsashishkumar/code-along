# ep-12b · Nobody shared it

The finished org for **The Accidental Admin, episode 12, part 2**. Start the episode from [`ep-12a`](../ep-12a/); this folder is what your org looks like at the end of part 2. The next part starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Draft:** the episode's script is draft 1 and the owner hasn't approved it yet. This folder follows the draft; a label, a name or a step may change.

> **Edition note:** like `ep-12a`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, all 5 used (you, Tom, Lena, Danny and Diane). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`) and still adds a **trusted IP range** to the org's Network Access (from `ep-08b`). Fine in a scratch org. Never deploy this folder to a work org.

## What's in this folder

**A copy of [`ep-12a`](../ep-12a/) plus one queue, one changed role, two scripts and this README and TROUBLESHOOTING.**

```
ep-12b/
  force-app/main/default/queues/Manchester_Cases...          NEW: the queue, for cases, its member the group Manchester Service
  force-app/main/default/roles/Head_of_Service_Manchester... CHANGED: Opportunity Access is now "view"
  scripts/add-brookfield-case.apex          NEW: one case on Brookfield Water, owned by the queue
  scripts/untick-queue-hierarchy.apex       NEW: leaves the queue's Grant Access Using Hierarchies unticked
  force-app/ (the rest), data/, config/, other scripts   as in ep-12a
  README.md  TROUBLESHOOTING.md             NEW: what part 2 changed and its click cards
```

## What changed in EP 12b

- **Tom's role: Opportunity Access goes from edit to view.** **Head of Service, Manchester** now says "Users in this role can **view** all opportunities associated with accounts that they own" (a deploy brings it). **Case Access** stays **cannot access**. The effect: Tom owns the account **Pennine Pumps**, so he reads its deal, **Pennine Pumps - Manchester**, whoever owns the deal. In part 1 he could also edit it (the form's default is edit); from here he can only read it.
- **A queue.** **Manchester Cases**: it can own **cases** (Supported Objects: Case), its one member is the public group **Manchester Service** (the same badge list part 1's rule uses), **Queue Email** empty, **Send Email to Members** unticked, **Grant Access Using Hierarchies** unticked (a deploy brings the queue; a script unticks the box if the deploy left it ticked, as it did in one of the two test orgs).
- **A case.** One case on **Brookfield Water**: **PX-60 bearing noise**, Status **New**, Case Origin **Phone**, owned by the queue **Manchester Cases** (a script; a case is a record).
- **What it leaves** (the CLI check, below): **Tom** has full access to the queue's case (he is in the group that is the queue's member, and the queue owns the case) and **can only read** Pennine's deal. **Danny** still reads **Brookfield Water**, at Read Only, because he owns a deal on it ("nobody shared it": Salesforce did, by itself), and has **no access** to the case. **Lena** still sees none of it. **Tom** can't see the pumps deal; nobody has shared it with him yet.
- **Not changed:** everything in `ep-12a` otherwise (accounts Private, the group, the field, the rule **Manchester-supported accounts**, Midway Cold Storage), every org-wide default, every Grant Access Using Hierarchies box, **Manager Groups**, **Keep manual shares when transferring records**, every profile, permission set, user and login setting. **No manual share, no team** (part 3's).

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-12a` (`copy ep-12a to ep-12b`), then everything above. Open the pull request or the second commit on GitHub to see only what part 2 added. On your own computer: `git diff --no-index admin/ep-12a admin/ep-12b`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-12a`](../ep-12a/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 12b's three cards, in order. Open Setup from the gear at the top right. **Never open your own user's page, never change System Administrator, and never click a Login link. Never add yourself to the queue.**

1. **Look at who reads Brookfield Water, and why.** **Kestrel Service**, **Accounts**, **Brookfield Water** (Recently Viewed, or the Search box at the top). **Show more actions**, **Sharing Hierarchy** (not **Sharing**, the item above it). Find **Danny Reyes**'s row at **Read Only**, click **View**: **Reason for Access: Associated record owner or sharing**. Close it. Change nothing.
2. **Open Tom's role and set its deals to view.** Setup, Quick Find `Roles`, **Roles**, **Set Up Roles**, **Expand All**, **Head of Service, Manchester**, **Edit**. **Opportunity Access**: the "can **view** all opportunities associated with accounts that they own" choice. Leave **Case Access** as it is. **Save**.
3. **Make the queue, then one Brookfield case, and give the case to the queue.**
   - Setup, Quick Find `Queues`, **Queues**, **New**. **Label**: `Manchester Cases`. **Supported Objects**: **Case**, add it. **Queue Members**: **Search**: **Public Groups**, **Manchester Service**, **Add**. Leave **Queue Email** empty and the two boxes unticked. **Save**.
   - **Kestrel Service**, **Cases**, **New**: **Account Name** `Brookfield Water`, **Subject** `PX-60 bearing noise`, **Case Origin** `Phone`, **Save**.
   - **Change Owner**, pick **Queues** first, **Manchester Cases**, leave "Send notification email" unticked, **Submit**.

*The click paths in this README follow the script's draft 1 and a click walk by the script's authors (by command, not by browser). The folder's own tests were CLI only (see Tested).*

### A Trailhead hands-on org does differently

**Not walked in a Trailhead Playground.** What the channel's Playground showed when it was only looked at (not clicked in), and what follows from it:

- **If your accounts aren't Private yet** (part 1's card 1 makes them Private, and deals and cases with them): Account and Opportunity are Public Read/Write and Case is Public Read/Write/Transfer in a hands-on org. The **Sharing Hierarchy** may list fewer people (Help: it shows only access that is greater than the org-wide default), and a queue's case is open to everyone anyway (the Queue Edit page says so). The queue still owns the case.
- **No Danny, Tom or Diane**, one spare Salesforce license, and no group or queue. Card 1 works on any account; its **View** reads whatever reasons your account has.
- **18 sample roles under CEO.** For card 2, use the role you built in part one (**Head of Service, Manchester**), no Tom needed. No role? Open any sample role, read its two settings, then **Cancel**. **No Opportunity Access on the form?** Your deals are still Public Read/Write, where Salesforce Help says that choice isn't shown; nothing is wrong.
- **Card 3's queue needs a member group.** Use part 1's group if you made it. If not, watch.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder and run the steps below (they are `ep-12a`'s, plus two lines at the end).
- **The org you already have** (your `kestrel` org at the end of `ep-12a`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-12b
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
sf apex run --file scripts/put-tom-in-his-role.apex
sf apex run --file scripts/add-manchester-service-member.apex
sf apex run --file scripts/add-midway.apex
sf apex run --file scripts/set-service-hub.apex
sf apex run --file scripts/add-brookfield-case.apex
sf apex run --file scripts/untick-queue-hierarchy.apex
sf org open
```

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-12b`.) Every line down to `set-service-hub` is `ep-12a`'s list ([its README](../ep-12a/README.md#deploy-it)), and the deploy now also brings the queue and the role's new Opportunity Access. **The last two are new.** Each script says `Already there, skipped` if you run it again.

If `give-danny-contract-reps` says `Outdated`, wait a few seconds and run it again.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 12, part 1 (`ep-12a`). From **this** folder:

```bash
cd code-along/admin/ep-12b
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
sf apex run --file scripts/add-brookfield-case.apex
sf apex run --file scripts/untick-queue-hierarchy.apex
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. It brings the queue and sets Tom's role to view. A role change recalculates nothing you will wait for (a second or two in the test).
- **The two scripts, in this order.** The case needs the queue; the unticking needs it too.
- **Done the cards by clicks already?** Then the deploy says `Succeeded`, and the scripts say `Already there, skipped`. If you made the queue with a different name, delete the one you don't want, and run the case script only if you have no `PX-60 bearing noise` case.
- **Not on `ep-12a` yet** (your org is at the end of `ep-11b`)? Do `ep-12a`'s existing-org steps first.

### What a deploy can't do

- **A case, and its owner.** A case is a record, so a script makes it and gives it to the queue; in the video it is two sets of clicks.
- **Taking the case.** An engineer taking the case from the queue is a person clicking; nobody is made for it here (no license), and nobody logs in as anyone.
- **The queue's "Grant Access Using Hierarchies" box.** The queue file says `doesIncludeBosses` false, so a deploy leaves it unticked (a retrieve and a check-only deploy showed the element is accepted). The script is a safety net: it unticks the box if it came out ticked anyway.
- **The Sharing Hierarchy and its View.** Screens, not files. `scripts/check-access.apex` (from `ep-12a`) reads Salesforce's own access check.
- **A hands-on org's licenses and sample roles.** A deploy can't give a Trailhead org more Salesforce licenses, and this folder can't be deployed there.

## What you should see

- **Setup, Roles, Head of Service, Manchester:** **Opportunity Access**: users in this role can **view** all opportunities associated with accounts that they own. **Case Access**: cannot access.
- **Setup, Queues:** **Manchester Cases**: Supported Objects **Case**; Queue Members: **Public Group: Manchester Service**; no Queue Email; Send Email to Members and Grant Access Using Hierarchies unticked.
- **Cases:** one, **PX-60 bearing noise**, on **Brookfield Water**, Status **New**, Case Origin **Phone**, **Case Owner: Manchester Cases**.
- **Everything else as `ep-12a`:** accounts Private, the group, the field and the one rule, Midway Cold Storage, Salesforce 5 · 5 · 0.
- **Who can read what** (`sf apex run --file scripts/check-access.apex`): **Tom** **READ** on Brookfield, none on Midway, none on both Brookfield deals, **READ** (no longer edit) on Pennine's deal, and full access (**EDIT**, All) on the queue's case; **Danny** **READ** on Brookfield, none on the case; **Diane** **READ** on Brookfield, none on the case; **Lena** none on everything.

> **Tested:** 24 Dec 2026, Salesforce CLI 2.138.6, one-day Enterprise scratch orgs on a Dev Hub, CLI only (nobody logged in as anyone; nothing was opened in a browser). **A new org** followed the new-org path to the end. **An org built new from `ep-12a`** took this folder's existing-org path (the deploy created the queue and changed the role; both scripts ran). A second run of each script said `Already there, skipped`. Both orgs ended identical, read back by SOQL: the role's Opportunity Access **Read** (view), Case Access **None**; the queue **Manchester Cases** (`Group` type Queue, `QueueSobject` Case, one member the group Manchester Service, Send Email to Members false, Email empty, `DoesIncludeBosses` false after the deploy, with `doesIncludeBosses` false in the queue file; the script said `Already there, skipped`); one case owned by the queue; access (UserRecordAccess): **Tom** READ on Brookfield, none on Midway and the two Brookfield deals, READ on Pennine's deal (it was EDIT in part 1), EDIT (All) on the case; **Danny**, **Diane** READ on Brookfield and none on the case; **Lena** none on everything; Salesforce 5 · 5. **Not tested:** the Setup clicks (the role's Edit page, the queue form, Change Owner to a queue, the Sharing Hierarchy and its View) by browser, an engineer taking the case, a login as anyone, and a Trailhead hands-on org (a Playground).
