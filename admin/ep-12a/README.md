# ep-12a · Manchester needs Chicago's accounts

The finished org for **The Accidental Admin, episode 12, part 1**. Start the episode from [`ep-11b`](../ep-11b/); this folder is what your org looks like at the end of part 1. The next part starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Draft:** the episode's script is draft 1 and the owner hasn't approved it yet. This folder follows the draft; a label, a name or a step may change.

> **Edition note:** like `ep-11b`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, all 5 used (you, Tom, Lena, Danny and Diane). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`) and still adds a **trusted IP range** to the org's Network Access (from `ep-08b`). Fine in a scratch org. Never deploy this folder to a work org.

## What's in this folder

**A copy of [`ep-11b`](../ep-11b/) plus the accounts' new default, one role, one public group, one field, one sharing rule, five scripts and this README and TROUBLESHOOTING.**

```
ep-12a/
  force-app/main/default/objects/Account/Account.object-meta.xml        CHANGED: accounts are Private
  force-app/main/default/objects/Account/fields/Service_Hub__c...       NEW: the Service Hub picklist
  force-app/main/default/roles/Head_of_Service_Manchester...            NEW: Tom's own top role
  force-app/main/default/groups/Manchester_Service...                   NEW: the public group (no members: a script adds the one)
  force-app/main/default/sharingRules/Account.sharingRules-meta.xml     NEW: the rule Manchester-supported accounts
  force-app/main/default/layouts/ (Account, Dealer Account)             CHANGED: Service Hub on both
  force-app/main/default/permissionsets/Kestrel_Practice...             CHANGED: your admin may see and edit Service Hub
  force-app/main/default/profiles/ (Admin, Standard, Kestrel Sales Rep, Kestrel Inside Sales)   CHANGED: everyone may see and edit Service Hub (System Administrator keeps every permission and only gains Service Hub)
  scripts/put-tom-in-his-role.apex           NEW: Tom's role
  scripts/add-manchester-service-member.apex NEW: the group's one member
  scripts/add-midway.apex                    NEW: Midway Cold Storage, Danny's
  scripts/set-service-hub.apex               NEW: Service Hub on the accounts
  scripts/check-access.apex                  NEW: who can read and edit what (read only)
  force-app/ (the rest), data/, config/, other scripts   as in ep-11b
  README.md  TROUBLESHOOTING.md              NEW: what part 1 changed and its click cards
```

## What changed in EP 12a

- **Accounts go Private.** **Account, Contract and Asset** is one row on Setup's Sharing Settings page, and it now reads **Private · Private** (a deploy brings it). Deals and cases were already Private. Contacts follow their account (Controlled by Parent). Lead is still Public Read/Write/Transfer. Every **Grant Access Using Hierarchies** box stays as it was.
- **A role for Tom.** **Head of Service, Manchester** is a **top role**, beside **Chief Revenue Officer** (a deploy brings it, at the form's own defaults: Opportunity Access **Edit**, Case Access **None**). **Tom Ashworth** is in it (a script: users aren't metadata). He had no role; he keeps his profile and permission sets. His engineers, in Kestrel's real org, are story only: the practice org has no license for one.
- **A public group.** **Manchester Service** (a deploy brings the group; **Grant Access Using Hierarchies** ticked, the box's default). Its one member is **Roles and Internal Subordinates: Head of Service, Manchester**: Tom's role and everyone below it. A deploy can't hold a group's members, so a script adds that one.
- **A field.** **Service Hub** on **Account**, a picklist: **Chicago**, **Manchester**, **Munich**, on the Account Layout and the Dealer Account Layout. **Brookfield Water** and **Pennine Pumps** are **Manchester**; **Midway Cold Storage** is **Chicago**.
- **A new account.** **Midway Cold Storage**: a **Direct Customer**, owned by **Danny Reyes**, Service Hub **Chicago**, with no deal, case or contact. It is the account Manchester doesn't support, so Tom must not see it.
- **One sharing rule.** **Manchester-supported accounts**, **criteria-based**: **Service Hub equals Manchester**, shared with the public group **Manchester Service**: **Account, Contract and Asset Access: Read Only**, **Opportunity Access: Private**, **Case Access: Private**. The box "Include records owned by users who can't have an assigned role" is **ticked** (its default; Salesforce Help says it can't be changed after the rule is saved).
- **The first rule isn't here.** In the video Owen first makes an **owner-based** rule, **Chicago accounts for Manchester**, sees it open Midway and miss Brookfield (Owen has no role), and **deletes** it. This folder never holds it. Neither does it hold Owen's wrong first idea (Tom in **Sales Manager, Chicago**): his role goes straight to Head of Service, Manchester.
- **Not changed:** every other org-wide default (Opportunity Private, Case Private, Lead Public Read/Write/Transfer), the three EP 11 roles and the sample role, every profile's existing permissions (the four profiles only gain **Service Hub** access) and every permission set group, **Manager Groups**, **Keep manual shares when transferring records**, Danny's Manager field, **System Administrator** (it keeps every permission), every login setting, and the deals' owners. No queue, case, contact, team or manual share.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-11b` (`copy ep-11b to ep-12a`), then everything above. Open the pull request or the second commit on GitHub to see only what part 1 added. On your own computer: `git diff --no-index admin/ep-11b admin/ep-12a`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-11b`](../ep-11b/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 12a's three cards, in order. Open Setup from the gear at the top right. **Never open your own user's page, never change System Administrator, and never click a Login link.** In the video, Owen first puts Tom in an empty role on Danny's branch and sees what it opens; **skip that**: Tom goes straight into his own role.

1. **Make accounts Private, give Tom his own role, then build the group.**
   - Setup, Quick Find `Sharing Settings`, **Sharing Settings**, **Edit**. **Account, Contract and Asset**: **Private**. **Save**. Wait about a minute: Salesforce recalculates who sees what (the banner says when it starts and ends; a big org takes longer).
   - Setup, Quick Find `Roles`, **Roles**, **Set Up Roles**, **Expand All**. Click **Add Role** under your company (Kestrel Industrial): that makes a top role. **Label**: `Head of Service, Manchester`. Leave **Opportunity Access** and **Case Access** at their defaults. **Save**. Then **Assign Users to Role**, **Search: All Unassigned**, **Tom Ashworth**, **Add**, **Save**.
   - Setup, Quick Find `Public Groups`, **Public Groups**, **New**. **Label**: `Manchester Service` (type the Group Name if it doesn't fill itself). **Search**: **Roles and Internal Subordinates**, pick **Head of Service, Manchester**, **Add**. **Save**.
2. **Add Midway for Danny, then build the owner rule, with deals and cases Private.** (The rule is temporary: card 3 deletes it.)
   - **Accounts**, **New**, record type **Direct Customer**, **Next**, **Account Name**: `Midway Cold Storage`, **Save**. Then **Change Owner**, **Danny Reyes**, **Submit**.
   - Setup, Sharing Settings, **Account Sharing Rules**, **New**. **Label**: `Chicago accounts for Manchester`. **Rule Type**: **Based on record owner**. **Account: owned by members of**: **Roles and Internal Subordinates**, **Chief Revenue Officer**. **Share with**: **Public Groups**, **Manchester Service**.
   - **Default Account, Contract and Asset Access**: **Read Only**. **Opportunity Access**: **Private**. **Case Access**: **Private**. **Save**.
   - Open **Brookfield Water**, **Show more actions**, **Sharing Hierarchy**: is Tom on the list? (Not on Brookfield: Owen owns it and sits in no role. On **Midway**, he is.)
3. **Add the field, build the criteria rule, then delete the owner rule.**
   - Setup, **Object Manager**, **Account**, **Fields & Relationships**, **New**, **Picklist**, **Next**. **Field Label**: `Service Hub`. Values, one a line: `Chicago`, `Manchester`, `Munich`. **Next**, through to **Save** (leave the later steps as they come).
   - **Brookfield Water**, **Edit**, **Service Hub**: **Manchester**, **Save**. **Midway Cold Storage**: **Chicago**. (And **Pennine Pumps**: **Manchester**, which the video skips.)
   - Setup, Sharing Settings, Account Sharing Rules, **New**. **Label**: `Manchester-supported accounts`. **Rule Type**: **Based on criteria**. **Field**: **Service Hub**, **Operator**: **equals**, **Value**: `Manchester`. Leave "Include records owned by users who can't have an assigned role" ticked. **Share with**: **Public Groups**, **Manchester Service**. **Read Only**, **Private**, **Private**. **Save**.
   - Back on Account Sharing Rules, click **Del** beside the row **Owner in Role and Internal Subordinates: Chief Revenue Officer** (the list shows no label, so find the row by those words) and confirm.
   - Check: Brookfield, **Show more actions**, **Sharing Hierarchy**: Tom's row, **View**: **Reason for Access: Account Sharing Rule**, **Relationship: Group Member**. And without logging in as anyone, run `scripts/check-access.apex` (see "What you should see").

*The click paths in this README follow the script's draft 1 and a click walk by the script's authors (every part by command, not by browser). The folder's own tests were CLI only (see Tested).*

### A Trailhead hands-on org does differently

**Not walked in a Trailhead Playground.** What the channel's Playground showed when it was only looked at (not clicked in), and what follows from it:

- **Account and Opportunity are Public Read/Write** unless an earlier episode's card changed them. A sharing rule only helps above a closed default: Help says it can only open access up, so it adds something only when the org-wide default is Private or Public Read Only. Card 1 makes accounts Private first, so do it. The page may then show an alert about deals or cases: click **OK**, they go Private too (EP 10, part 2).
- **No group, queue or team.** Cards 1 and 3 build the role, the group, the field and the rules. Help advises a group for "at least a few users": a group whose role holds nobody is allowed.
- **18 sample roles under CEO**, and your own user has no role. **Add Role** under your company still makes a top role.
- **One free Salesforce license, so no Tom, Danny or Diane**, unless you made one extra user in episode 11. Card 1's **Assign Users to Role** can use that user, or you skip it. Card 2's Midway can go to the extra user, or stays yours; its **Sharing Hierarchy** then shows nobody new. Card 3 builds the field and the rule, and the proof is something you watch.
- **A hands-on org's layouts may differ** from Account Layout and Dealer Account Layout, so you may need to add **Service Hub** to your page layout yourself.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder and run the steps below (they are `ep-11b`'s, plus four lines at the end).
- **The org you already have** (your `kestrel` org at the end of `ep-11b`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-12a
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
sf org open
```

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-12a`.) Every line down to `put-danny-diane-in-roles` is `ep-11b`'s list ([its README](../ep-11b/README.md#deploy-it)), and the deploy now also brings Private accounts, the role, the group, the field and the rule. **The last four are new.** Each script says `Already there, skipped` if you run it again. The deploy may sit for a minute on Account while Salesforce recalculates.

If `give-danny-contract-reps` says `Outdated`, wait a few seconds and run it again.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 11, part 2 (`ep-11b`). From **this** folder:

```bash
cd code-along/admin/ep-12a
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
sf apex run --file scripts/put-tom-in-his-role.apex
sf apex run --file scripts/add-manchester-service-member.apex
sf apex run --file scripts/add-midway.apex
sf apex run --file scripts/set-service-hub.apex
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. It brings the Private default for accounts (Salesforce then recalculates: about a minute in the test below, longer in a bigger org), the role, the group, the field, the layouts and the rule.
- **The four scripts, in this order.** Tom's role and the group's member need the deploy first; Midway and the Service Hub values need the field. They find everyone and everything by name and skip what is already set.
- **Done card 1 or 3 by clicks already?** Then the deploy says `Succeeded` and the scripts say `Already there, skipped`. If you made the group with a different name or the rule with another label, the deploy adds this folder's own beside yours: delete the one you don't want.
- **Not on `ep-11b` yet** (your org is at the end of `ep-11a`)? Do `ep-11b`'s existing-org steps first.

### What a deploy can't do

- **A group's members, a user's role and the records.** Group metadata has no members and a user is a record, so scripts do the group's member, Tom's role, Midway and the Service Hub values. In the video each is a click.
- **Owen's wrong first idea and the owner rule.** The video makes and undoes them to teach; this folder holds only what stays.
- **Look at who can see what.** The Sharing Hierarchy and its **View** are screens, not files. `scripts/check-access.apex` reads Salesforce's own access check.
- **The Grant Access Using Hierarchies box.** It isn't in an object's metadata. Setup only.
- **A hands-on org's licenses and sample roles.** A deploy can't give a Trailhead org more Salesforce licenses, and this folder can't be deployed there.

## What you should see

- **Setup, Sharing Settings, Organization-Wide Defaults:** **Account, Contract and Asset: Private** (internal) and **Private** (external). **Opportunity: Private. Case: Private. Lead: Public Read/Write/Transfer.** Contact: Controlled by Parent.
- **Setup, Roles:** **Head of Service, Manchester** (a top role) beside **Chief Revenue Officer** (with Sales Manager, Chicago and Sales Rep, Chicago under it) and the sample role **SVP Customer Experience**. **Tom Ashworth** is in Head of Service, Manchester.
- **Setup, Public Groups:** **Manchester Service**, one member: **Roles and Internal Subordinates: Head of Service, Manchester**.
- **Setup, Sharing Settings, Account Sharing Rules:** one row: **Service Hub equals Manchester**, shared with **Public Group: Manchester Service**, **Read Only** (the list shows no label column; the rule's label is Manchester-supported accounts). No owner rule.
- **Accounts:** **Brookfield Water** (Owen's, Service Hub **Manchester**), **Pennine Pumps** (Tom's, **Manchester**) and **Midway Cold Storage** (Danny's, **Chicago**).
- **Who can read what** (`sf apex run --file scripts/check-access.apex`, or the `UserRecordAccess` query in [`ep-11a`'s README](../ep-11a/README.md)): **Tom** reads **Brookfield Water** (**READ**) and can't see **Midway** or either Brookfield deal; he edits **Pennine Pumps** (his own) and, through his role's Opportunity Access, **Pennine Pumps - Manchester** (the video never says so). **Danny** and **Diane** read Brookfield through their deals, own or reach Midway, and keep their deals. **Lena** sees none of it. The admin sees everything.
- **Brookfield Water, Sharing Hierarchy:** you at **Full Access** (its owner), **Danny** and **Diane** at **Read Only** (they read it through their deals), and **Tom** at **Read Only** through the group, plus Salesforce's two system users. **View** beside Tom: **Reason for Access: Account Sharing Rule**, **Relationship: Group Member** (the screen itself wasn't opened in a browser: the CLI shows the same rows, `AccountShare` with the cause `Rule`, `ImplicitParent` and `Owner`).
- **Salesforce still 5 · 5 · 0.**

> **Tested:** 24 Dec 2026, Salesforce CLI 2.138.6, one-day Enterprise scratch orgs on a Dev Hub, CLI only (nobody logged in as anyone; nothing was opened in a browser). **A new org** followed the new-org path to the end. **An org built by `ep-11b`'s new-org path** took this folder's existing-org path (`sf project deploy start --ignore-conflicts`, then the four scripts). In that org the Private change took about a minute (51 to 59 seconds in two orgs) from "Started default internal access update" to "Finished Organization-Wide Defaults update" in Setup's audit trail, and the rule was in place at the end. A second run of each of the four scripts said `Already there, skipped`. The video's temporary owner rule was also tried in that org by deploy and removed again: with it Tom read **Midway Cold Storage** (an owner rule opens what Danny's role owns), and after it was deleted Tom had none on Midway again and Brookfield through the criteria rule only. Both orgs ended identical, read back by SOQL: Account, Contract, Asset, Opportunity and Case **Private** (`EntityDefinition`; `Organization`: accounts None, deals None); roles **Head of Service, Manchester** (no parent; Opportunity Edit, Case None) and the EP 11 roles; **Tom** in it; the group's one member the role's own `RoleAndSubordinatesInternal` group, and the group's `DoesIncludeBosses` true; the rule retrieved back by the Metadata API (`criteriaItems` Service_Hub__c equals Manchester, Read, Opportunity None, Case None); `AccountShare`: Brookfield and Pennine each have a **Rule** row for Manchester Service at Read, Midway has none; access (UserRecordAccess): **Tom** READ on Brookfield, none on Midway, none on both Brookfield deals, EDIT on Pennine's deal; **Danny** READ on Brookfield, all on Midway and his pumps deal, none on Lakeside; **Diane** READ on Brookfield, all on Midway, the pumps deal and Lakeside; **Lena** none on everything; Salesforce 5 · 5. **Not tested:** the Setup clicks (the role form, Assign Users to Role, Public Groups, the owner rule and its Del, the criteria rows, the field wizard, the Sharing Hierarchy and its View) by browser, a login as anyone, and a Trailhead hands-on org (a Playground).
