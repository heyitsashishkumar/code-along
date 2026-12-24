# Troubleshooting · ep-13b · Why can't Anita see it?

Episode 13, part 2's traps come first (a user, a license, and the three locks in order: the object, then the record, then the field), then episode 13, part 1's traps (a field made by metadata, field-level security against page layouts, a field with no object, and the scripts), then episode 12, part 3's and the earlier episodes'.

## `License Limit Exceeded - Salesforce`, or "No Salesforce license is free"

- **Why:** the practice org has **5 Salesforce licenses and all 5 are used** (you, Tom, Lena, Danny and Diane) until Lena's login is deactivated. A new user, Anita, needs one.
- **Fix:** run `scripts/deactivate-lena.apex` first (or by clicks, card 1: **Active** unticked on Lena's user, **OK**, **Save**), then `scripts/add-anita.apex`. Check **Setup**, **Company Information**, **User Licenses**: Salesforce should read 4 used before Anita and 5 after. **Deactivate only Lena. Never your own user.**

## `Duplicate Username`

- **Why:** a username must be unique across **every Salesforce org in the world**, not just yours.
- **Fix:** by clicks, add another number: `anita.rao.<any other number>@kestrel.example`. The script tries a new number itself, up to three times.

## Anita is "not active" or isn't there when I run the checks

- **Why:** `scripts/give-anita-salary-bands.apex` and `scripts/check-three-locks.apex` look for an **active** Anita Rao. She isn't made until `add-anita.apex` has run, and that needs a free license.
- **Fix:** run `deactivate-lena.apex`, then `add-anita.apex`, then `give-anita-salary-bands.apex`.

## "No permission set Salary Bands Read"

- **Why:** the permission set comes with the deploy, and it wasn't deployed (or you deleted it).
- **Fix:** `sf project deploy start --ignore-conflicts` from this folder, then `scripts/give-anita-salary-bands.apex` again.

## Anita can't see Job Grades at all (the first lock)

- **Why:** her profile, **Minimum Access - Salesforce**, gives no object permission, and a **field permission opens nothing without its object**. Salary Bands Read in part 1 gave Salary Band and no **Read** on Job Grades. In **View Summary**, **Object Permissions** has no Job Grade row. Order: object, then record, then field.
- **Fix:** give the set **Read** on Job Grades and the tab: **Permission Sets**, **Salary Bands Read**, **Object Settings**, **Job Grades**, **Edit**, **Read** and the tab **Visible**, **Save**. Or deploy this folder. **Never** Edit, Create, Delete, View All Fields or Modify All.

## Anita sees the grades, but no Salary Band

- **Why:** the **field** lock or the page. Check **View Summary**, **Field Permissions**, **Job Grade**, **Salary Band**: **Read Access** ticked, **Edit Access** not, **Access Granted By** the set. If it is, the **page layout** may not have Salary Band yet (**Job Grade Layout**), or it hasn't reached her (Salesforce Help: up to an hour). A page layout only arranges the record page: it decides whether the field sits there, not whether she may read it.
- **Fix:** put **Salary Band** in **Information** on **Job Grade Layout** (this folder does), and wait. Check it without her: `sf apex run --file scripts/check-three-locks.apex` says `field Salary Band open (read only)`.

## Field Accessibility says Hidden for Anita's profile, and she can read the field

- **Why:** **Field Accessibility** shows **profiles only**, never permission sets. Her profile gives no field, and her set does.
- **Fix:** nothing to fix. Read her answer in **View Summary**, **Field Permissions**, or with `scripts/check-three-locks.apex`.

## Tom can't see Lakeside plant

- **Why:** that is the **record** lock, not the field. Tom opens deals (the object is open), but deals are **Private**, and nothing opens Lakeside to him: **Show more actions**, **Sharing Hierarchy** on the deal has no Tom row. Adding a field permission wouldn't help.
- **Fix:** nothing to fix: it is what episode 12 built. (A record is opened by the owner, the role hierarchy or sharing, never by a field setting.)

## Danny sees the pumps deal but not Max Discount

- **Why:** that is the **field** lock. Danny's object and record are open; **Max Discount** is hidden for **Kestrel Sales Rep** by field-level security (part 1). A page layout wouldn't change it.
- **Fix:** nothing to fix: it is what part 1 built.

## Diane can't open a job grade

- **Why:** the **object** lock. **Standard User** has no permission on Job Grade, and her profile is Standard User.
- **Fix:** nothing to fix. Check with `scripts/check-three-locks.apex`: `object SHUT`. (A field check reads **hidden** for her too, but only because the object is shut.)

## Lena is back, or I need her back

- **Why:** a deactivated user is only inactive. Nothing deletes her.
- **Fix:** tick **Active** on her user page. It needs a free Salesforce license, so Anita would have to take another path (a user can't be deleted). An older folder's `add-users.apex` won't bring her back: it skips a user that exists.

## Max Discount or Salary Band is missing, even for me

- **Why:** a field made by **metadata** (a deploy) with **no field permissions** is hidden from **everyone**, the admin too. A new field made by the wizard starts **Visible** on almost every profile (step three); a deployed one starts on none. This folder ships the field permissions with the fields (Admin, Standard, Contract Manager, Marketing User, Solution Manager; and **Kestrel Sales Rep** and **Kestrel Inside Sales** hidden on purpose). If you deployed your own copy of the fields, or only part of this folder, yours has none.
- **Fix:** deploy this folder again (`sf project deploy start --ignore-conflicts`), or open the field (Setup, Object Manager, the object, Fields & Relationships, the field), **Set Field-Level Security**, tick **Visible** for **System Administrator**, **Save**. **Never untick System Administrator.** Check it with `sf apex run --file scripts/check-field-access.apex`: you should read **READ+EDIT** on both.

## The new Max Discount field isn't on the deal's page

- **Why:** a new field can take a few minutes to show on a record page, even for the admin (Salesforce Help says up to about 15 minutes; the video measured about 7), or the field is not on the layout the deal uses. Opportunity Layout is the one this folder changes; a deal with a different record-type layout needs it on that one too.
- **Fix:** wait and reload. Then check **Object Manager**, **Opportunity**, **Page Layouts**: is **Max Discount** on the layout your record type uses?

## I took Max Discount off the page layout, and Danny can still read it

- **Why:** a page layout only arranges the record page. Reports, list views, search and the API still show the field. The script's click walk measured it: after Max Discount was taken off Opportunity Layout, Danny's field access still read accessible and editable. That is the lesson.
- **Fix:** hide it with field-level security: **Max Discount**, **Set Field-Level Security**, untick **Visible** for the profiles. (This folder already did that for **Kestrel Sales Rep** and **Kestrel Inside Sales**.) Put the field back on the layout afterwards if the people who may see it need it on the page.

## The reps still see Max Discount

- **Why:** **Visible** is still ticked on their profile, or **a permission set still gives it back**: field permissions add up, and a profile's "off" doesn't beat a permission set's "on". In this folder no permission set gives Max Discount to anyone.
- **Fix:** on the field's **Set Field-Level Security** page untick **Visible** for the profile. Then look at who else grants it: a user's **View Summary**, **Field Permissions**, **Access Granted By**. The field's **Field Accessibility** page shows **profiles only**, never permission sets.

## Field Accessibility says Hidden, but the user has the field

- **Why:** **Field Accessibility** shows what the **profiles** give, never what a **permission set** adds. A person who reads Salary Band only through Salary Bands Read still shows a hidden profile there.
- **Fix:** nothing to fix. Read the person's own answer in **View Summary**, **Field Permissions**, or with `scripts/check-field-access.apex`.

## I can't type a salary band in the list (the cell shows a lock)

- **Why:** **Salary Band** is on **no page layout** on purpose. A field on no page can't be typed into from a list. By clicks, your **Salary Band** column stays empty for now.
- **Fix:** `scripts/add-job-grades.apex` loads the four made-up bands (and fills an empty band on a grade that exists). Or put Salary Band on **Job Grade Layout** (part 2 does this on purpose) and type it on a grade's page.

## Danny, Diane, Tom and Lena all read "hidden" on Salary Band

- **Why:** two locks at once. None of them has a field permission for Salary Band (only System Administrator has it), **and** none of them has any permission on the **Job Grade** object. Salesforce's field check says **hidden** whenever the object itself is shut. That is why this part never uses it to prove field-level security for them: Salary Band's own **Set Field-Level Security** page does (only System Administrator is Visible).
- **Fix:** nothing to fix. The object lock is part 2's first lock.

## Salary Bands Read doesn't give anyone anything

- **Why:** it is a **field permission with no object permission**. A field permission opens nothing without its object. It is also **assigned to nobody** in this folder.
- **Fix:** nothing to fix in part 1. Part 2 gives the set **Read** on Job Grades and assigns it to Anita.

## The deploy says it can't find a profile, or "Job_Grade__c" doesn't exist

- **Why:** this folder deploys to a **scratch org**. The profile files (Admin, Standard, Contract Manager, Marketing User, Solution Manager) exist in an Enterprise scratch org, but not in every org (a hands-on org names its profiles differently), and the object has to come in the same deploy as its tab and layout.
- **Fix:** use the clicks above in a hands-on org. In a scratch org run the whole deploy again, not a part of it.

## `set-max-discount.apex` says "No deal called Brookfield Water - pumps"

- **Why:** the earlier folders' scripts haven't run in this org, so the deal doesn't exist.
- **Fix:** do the new-org path from the top, or `sf apex run --file scripts/add-deals.apex` and the scripts after it, in the README's order.

## `check-field-access.apex` says "no answer"

- **Why:** the field doesn't exist in this org yet, or you ran the script before the deploy.
- **Fix:** deploy this folder first.

## I deployed this folder over the clicks I'd done, and now I have two Max Discount fields

- **Why:** a field made by clicks gets the API name from your label (`Max_Discount__c` if you typed `Max Discount`). A different label gives a different name, and the deploy adds this folder's field next to yours.
- **Fix:** delete your own field (Object Manager, the object, Fields & Relationships, the field, **Delete**), or keep it and ignore this folder's.


## Tom lost the deal when I changed its owner

- **Why:** by default, changing the owner **deletes** the deal's manual shares (Salesforce Help: the box "Keep manual shares when transferring records" is unticked, and here it stays so). That's the lesson: change the owner, and by default, the manual shares go. A team can stay when the owner changes. In a test org, Tom's share was gone as soon as the owner changed.
- **Fix:** share it again after the move (card 1's last step, or `scripts/share-pumps-deal-with-tom.apex`), or put Tom on the deal's team (card 2): a team can stay when the owner changes, if you pick **Keep Opportunity Team**. Run the share script **after** `give-pumps-deal-to-diane.apex`, never before.

## Danny lost Brookfield when the deal moved

- **Why:** Danny read Brookfield because he owned a deal on it (part 2's implicit sharing). When the deal moved to Diane, that way in went. Salesforce lets a person who can see a deal read its account; with no deal and no other way, no account.
- **Fix:** nothing to fix: it comes back when Danny is on the deal's team (card 2), which gives him the deal again and, through it, Brookfield.

## The Sharing dialog won't list Tom

- **Why:** a deal can be shared only with someone who **already reads its account**, or by someone who can share the account. Tom reads Brookfield through part 1's rule. If he doesn't (the rule is missing, or Brookfield's Service Hub isn't Manchester), Help says the dialog stops you then (not tried here with Tom). And at **Public Read/Write** the Sharing item still shows, but sharing adds nothing.
- **Fix:** check part 1's rule and Brookfield's Service Hub (`scripts/set-service-hub.apex`), then share again.

## The Sharing item is there, but sharing adds nothing

- **Why:** a share can only open more than the org-wide default, never less. If the default for deals is **Public Read/Write** (a hands-on org's), everyone already has the most a share can give.
- **Fix:** nothing to fix. In this folder's org, deals are Private, so a share does add.

## I can't set a team member below the default

- **Why:** Help says a team member's access "must be equal to or less restrictive than the org-wide default. You can grant team members more access than the default, but not less." With accounts and deals Private, Private is the lowest.
- **Fix:** pick a level at or above the default. For Tom's Opportunity Access on Brookfield's team, **Private** is allowed because it equals the default.

## I can't find a Service team role

- **Why:** the default team roles are seven: Account Manager, Channel Manager, Executive Sponsor, Lead Qualifier, **Pre-Sales Consultant**, Sales Manager, Sales Rep. None is called Service. The video uses **Pre-Sales Consultant**, the closest.
- **Fix:** use Pre-Sales Consultant, or add a role of your own under Setup, **Team Roles**. The team scripts use Pre-Sales Consultant and Sales Rep, so they fail if you delete those.

## The Opportunity Team or Account Team list isn't on the page

- **Why:** switching a team on doesn't put its list on a layout: the **Page Layout Selection** boxes do. A layout of yours may not be one of the three this folder changes (Opportunity Layout, Account Layout, Dealer Account Layout). Or you deployed the whole folder **in one go with Team Selling still off**: Salesforce then saves Opportunity Layout without its Opportunity Team list, with no error (measured: the deploy said it changed the layout, and the list wasn't there), and a second deploy says `Nothing to deploy`.
- **Fix:** with Team Selling on (deploy `force-app/main/default/settings` first), run the measured repair: `sf project deploy start --ignore-conflicts --metadata "Layout:Opportunity-Opportunity Layout"`. Or tick the layout under Opportunity Team Settings or Account Teams, **Save**, or add the list to your layout in Object Manager, Page Layouts.

## Team Selling won't switch off, or I switched it off and the teams vanished

- **Why:** Help says disabling Opportunity Teams or Account Teams is an **irreversible process** that deletes every team of that kind. That is why this folder switches them on for good and the README says not to switch them off.
- **Fix:** don't switch them off. If you did, run `scripts/add-pumps-deal-team.apex` and `scripts/add-tom-to-brookfield-team.apex` again after switching them on (`sf project deploy start --ignore-conflicts`).

## `The pumps deal is Danny's again`

- **Why:** an older folder's `give-deals-their-owners.apex` was run after this one (this folder's copy now leaves the deal with Diane). It gives the deal back to Danny, and the owner change deletes Tom's manual share, and Danny's team access can change when the deal changes owner (he is both owner and team member; in a test org his team row stayed Edit until the deal moved back to Diane).
- **Fix:** run `scripts/give-pumps-deal-to-diane.apex`, then `scripts/share-pumps-deal-with-tom.apex`, then `scripts/add-pumps-deal-team.apex`, which now puts Danny's row back to Read/Write (Edit) and leaves Tom's. The team rows themselves are still there after the move; only the access level can need repairing.

## "No deal called Brookfield Water - pumps" (a script)

- **Why:** the earlier folders' scripts haven't run in this org, so the deal doesn't exist.
- **Fix:** do the new-org path from the top, or `sf apex run --file scripts/add-deals.apex` and the scripts after it, in the README's order.

## The deploy says it "Cannot find related list" on a layout, or the deploy worked and the Opportunity Team list is missing

- **Why:** the team lists exist only once Team Selling and Account Teams are on, and the layouts ask for them. Measured in a full-folder deploy with the switches still off: **no error**, `Changed Layout Opportunity-Opportunity Layout`, but the saved layout had no Opportunity Team list (both Account layouts did get theirs). Salesforce drops a list it doesn't know yet. A second deploy then says `Nothing to deploy`, so deploying the whole folder again doesn't help. (The exact `Cannot find related list` text was not reproduced.)
- **Fix:** deploy the settings first, then the layout: `sf project deploy start --ignore-conflicts --source-dir force-app/main/default/settings`, then `sf project deploy start --ignore-conflicts --metadata "Layout:Opportunity-Opportunity Layout"` (the measured repair), then `sf project deploy start --ignore-conflicts`.

## Tom can still edit Pennine's deal

- **Why:** the role's **Opportunity Access** is still **edit** (the form's default, which part 1 left), or the change wasn't saved. Tom owns the account Pennine Pumps, and his role decides how far he reaches into its deals: **edit** gives Read and Edit, **view** gives Read.
- **Fix:** Setup, **Roles**, **Set Up Roles**, **Expand All**, **Head of Service, Manchester**, **Edit**: **Opportunity Access**: the "can **view** all opportunities" choice, **Save**. Or deploy this folder (`sf project deploy start --ignore-conflicts`). Check with `scripts/check-access.apex`: Tom on Pennine's deal says READ.

## Tom can't see Pennine's deal at all

- **Why:** the account Pennine Pumps must be **Tom's** (he owns it) and Tom must be **in** his role. An account owner with no role gets nothing on the account's deals and cases (Help: "Sharing access on related opportunities and cases is No Access"). Or the deal isn't on Pennine Pumps.
- **Fix:** run `scripts/put-tom-in-his-role.apex` (part 1's) and check that **Pennine Pumps** is owned by Tom and that **Pennine Pumps - Manchester** sits on it.

## Danny can still read Brookfield, and nobody shared it

- **Why:** that's the lesson. Danny owns a deal on Brookfield Water, and Salesforce gives a user who can see a deal, case or contact **Read Only** access to its account, by itself, even when accounts are Private. It reads the account and **only** the account.
- **Fix:** nothing to fix. Check it with the **Sharing Hierarchy**: **View** beside Danny says **Reason for Access: Associated record owner or sharing**. Never make Danny's deal go away to "fix" it.

## The Sharing Hierarchy list is shorter than the video's

- **Why:** the list shows only people who have **more** access than the org-wide default. At Public Read/Write or Public Read Only, fewer people qualify, so a hands-on org or an org that skipped `ep-12a`'s Private default shows few rows. It also hides nobody who matters: Salesforce's own system users are on it too.
- **Fix:** make accounts Private (`ep-12a`'s card 1) and look again. Use **Sharing Hierarchy**, not **Sharing**, the item above it, which is part 3's.

## I can't give the case to the queue: Queues isn't in the Change Owner list

- **Why:** a queue appears in a record's **Change Owner** only if the queue's **Supported Objects** include that object. If **Case** isn't in the queue's list, the queue isn't offered. And the dialog's picker starts on **Users**: change it to **Queues** before you type.
- **Fix:** Setup, **Queues**, **Manchester Cases**, **Edit**, add **Case** under **Supported Objects**, **Save**. Or deploy this folder: the queue's file lists Case.

## The queue accepts an account or a deal

- **Why:** it doesn't. A queue can own cases, leads, orders and custom objects' records, never an account or a deal. If a Change Owner list shows the queue on one, the queue wasn't made by this folder.
- **Fix:** nothing to fix: give accounts and deals to a user. Part 1's group is the way to share them with a team.

## Tom can't open the queue's case

- **Why:** Tom is only a member through the group **Manchester Service**, whose member is his role. If the queue has no member, or Tom isn't in the role, or the case isn't owned by the queue, he has no access. In the test org the case showed **EDIT** with Max Access **All** for Tom, and nothing for Danny or Lena.
- **Fix:** check the queue's **Queue Members**: **Public Group: Manchester Service**; check Tom's role (`scripts/put-tom-in-his-role.apex`); and the case's **Case Owner**: **Manchester Cases**. Run `scripts/check-access.apex`.

## Danny can read Brookfield's case

- **Why:** he shouldn't. His read on Brookfield doesn't open its cases: cases are Private and the queue's members are Manchester Service. If he can, he owns the case, or the case's owner isn't the queue, or cases were changed to Public.
- **Fix:** look at the case's owner and at Setup, **Sharing Settings**: **Case: Private**.

## "The queue Manchester Cases is missing" (a script)

- **Why:** the deploy brings the queue; the scripts don't make it.
- **Fix:** `sf project deploy start --ignore-conflicts` from this folder, then the script.

## The queue's "Grant Access Using Hierarchies" is ticked

- **Why:** the queue file says it should be unticked (`doesIncludeBosses` false), but a queue changed by hand or an older copy of the file can be ticked, and a queue made by clicks takes its starting state from the org's setting **Grant Access Using Hierarchies by Default in New Queues** (unticked here). Nobody sits above Tom's role, so ticked or not, nothing changes today.
- **Fix:** run `scripts/untick-queue-hierarchy.apex`, or untick the box on the queue's Edit page and **Save**.

## I added myself to the queue

- **Why:** a queue's members get the owner's access to its cases, which you already have as admin. It adds nothing but noise, and it makes your own user part of the list.
- **Fix:** open the queue, **Edit**, remove yourself, **Save**. Never edit your own user's page for this.

## I made the queue twice

- **Why:** you did card 3 by clicks and gave the queue another label or name, and the deploy added `Manchester Cases` beside it.
- **Fix:** open **Queues**, delete the one you don't want after moving any case to the other (**Change Owner**).

## I made accounts Private and nothing changed yet

- **Why:** Salesforce recalculates who sees what, and a change to an org-wide default is the big one. In the test org it took about **a minute** from "Started default internal access update" to "Finished Organization-Wide Defaults update" in Setup's audit trail; a bigger org takes much longer. Until it finishes, access can still look like the old default.
- **Fix:** wait. Setup, Quick Find `View Setup Audit Trail` shows the start and the end, and `scripts/check-access.apex` shows the result once it ends. Don't save the page a second time.

## Sharing rules can take a while

- **Why:** a new, edited or deleted sharing rule starts a recalculation too (a few seconds here: the test org showed 6 to 16 seconds for a new rule). Salesforce Help says these calculations "can take a while" in a big org, and emails you when a long one finishes.
- **Fix:** wait, then look again. Tom's access appears when the recalculation ends, not before.

## Tom still can't see Brookfield Water

- **Why, in order of how often:** the rule only shares accounts whose **Service Hub** equals **Manchester**, so Brookfield's Service Hub must be **Manchester** (card 3, or `scripts/set-service-hub.apex`); the group must hold Tom's role (`scripts/add-manchester-service-member.apex`) and Tom must be in that role (`scripts/put-tom-in-his-role.apex`); accounts must be Private, and the recalculation must have ended.
- **Fix:** run `scripts/check-access.apex`. If Tom says `none` on Brookfield, check those four things in that order. Never log in as Tom to find out.

## The group has no members, or I can't add Tom to it

- **Why:** a public group's members aren't in the deploy (Group metadata has no member list), and **Tom isn't a member himself**: the group's member is his **role**, with everyone below it. On Setup's Public Group page, **Search** lists **Roles and Internal Subordinates**, not users, for that.
- **Fix:** run `scripts/add-manchester-service-member.apex`, or on the group's **Edit** page choose **Roles and Internal Subordinates**, **Head of Service, Manchester**, **Add**, **Save**. "A rule names a group or a role, never one person" is the point.

## Setup says Manchester Service has "Grant Access Using Hierarchies" ticked, and I don't know why

- **Why:** it is the box's default on a new public group (and this folder leaves it that way). Salesforce Help says that when it is ticked, "any records shared with users in this group are also shared with users higher in the hierarchy". Tom's role is a top role, so nobody sits above him and it changes nothing here.
- **Fix:** nothing to fix. Leave it ticked.

## Share with doesn't list Tom, or any person

- **Why:** a sharing rule shares with a **public group, a role, or a role and its subordinates**, never a single user. In the test org the list offered **Public Groups**, **Roles** and **Roles and Internal Subordinates**.
- **Fix:** share with the group **Manchester Service**. If it isn't in the list, deploy the folder (it brings the group) or make it by card 1.

## The owner rule opened Midway but not Brookfield

- **Why:** that's the lesson, not a mistake. An owner-based rule follows **who owns** the records: "owned by members of Roles and Internal Subordinates: Chief Revenue Officer" opens what Danny and Diane own, which is Midway. **Owen owns Brookfield, and Owen has no role**, so no owner rule on a role reaches it. A criteria rule follows what is **in** the record instead.
- **Fix:** delete the owner rule (card 3, **Del**) and use the criteria rule. This folder never holds the owner rule.

## My rule opened every deal on the account

- **Why:** on an account rule, **Opportunity Access** and **Case Access** are their own settings. At **Read Only** they open every deal or case on every shared account, whoever owns them. In the test org Tom read every deal on an account at Read Only. The video sets **Private** on both, so Tom reads Brookfield and none of its deals.
- **Fix:** edit the rule: **Opportunity Access: Private**, **Case Access: Private**, **Save** (Salesforce recalculates).

## The criteria rule's Field list doesn't offer the field I want

- **Why:** a criteria rule's field must be a type Salesforce Help allows: a **picklist** (like Service Hub), text, number, date, checkbox and the like. Help leaves out formula fields and fields "whose values are derived from other fields", so **Installed Value** (a roll-up) and **Unit Count** aren't offered. A free-text field such as Billing Country matches letter for letter, upper and lower case included.
- **Fix:** use a picklist, as the video does: Service Hub, **equals**, `Manchester`.

## My criteria rule matches nothing

- **Why:** the value is matched exactly. `manchester`, `Manchester ` with a space, or a picklist value you made with another spelling doesn't match `Manchester`. A record with Service Hub empty never matches an **equals** rule.
- **Fix:** set the account's Service Hub from the picklist (`scripts/set-service-hub.apex` does Brookfield and Midway) and check the rule's Value.

## "Include records owned by users who can't have an assigned role" is greyed out

- **Why:** Salesforce Help says you can't change it after the rule is saved. This folder's rule has it ticked, the box's default (it covers records owned by users who can't have an assigned role).
- **Fix:** nothing to fix. To change it, delete the rule and make it again.

## `Invalid field Service_Hub__c for Account` (a script)

- **Why:** a new field is hidden from everyone, your admin included, until a permission set or profile says otherwise, and this folder's permission set **Kestrel Practice** does. Either the deploy didn't finish, or your admin doesn't have the permission set.
- **Fix:** `sf project deploy start --ignore-conflicts` again, then `sf org assign permset --name Kestrel_Practice` (it says it's already assigned if it is), then the script.

## I can't find the Add Role link, or Tom isn't in the Assign Users to Role list

- **Why:** **Add Role** sits under a role on Set Up Roles, **Expand All** first; the one under your company name (Kestrel Industrial) makes a **top** role. **Assign Users to Role** lists people who have **no role** when you search **All Unassigned**. Tom has none at the end of `ep-11b`. If you already put him in another role, search for that role instead.
- **Fix:** or run `scripts/put-tom-in-his-role.apex`. It leaves a user in another role alone and says so.

## I changed a user and a password box was ticked

- **Why:** every **User Edit** page has "Generate new password and notify user immediately" at the foot. Saved ticked, it resets that user's password and sends an email. This part's clicks never need a User Edit page: Tom's role goes in through the role's **Assign Users to Role**, and the scripts send nothing.
- **Fix:** untick it before any Save on a user. Never log in as anyone, and never open your own user's page for this.

## Midway Cold Storage is there twice, or Tom can see it

- **Why:** two copies come from making Midway by clicks (card 2) after `scripts/add-midway.apex` already made it, or by clicking it in twice. The script itself skips a name that already exists, so it never adds the second copy. Tom can see Midway only while the temporary **owner rule** exists.
- **Fix:** delete the copy you don't want, and the owner rule (card 3). Midway should be Danny's, Service Hub **Chicago**.

## "The role Head of Service, Manchester is missing" or "The group Manchester Service ... is missing" (a script)

- **Why:** the scripts need the deploy first: it brings the role and the group.
- **Fix:** `sf project deploy start --ignore-conflicts` from this folder, then the script.

## "Salesforce has not made the role's own group yet" (a script)

- **Why:** each role gets its own "Role and Internal Subordinates" group a moment after the role is made, and the script found it too soon.
- **Fix:** wait a minute, run `scripts/add-manchester-service-member.apex` again.

## The deploy rejects the sharing rule

- **Why:** the rule needs the group and the field to exist in the same deploy or before it, and the account default must be Private or Public Read Only for the rule to add anything. Deploy the whole folder (`sf project deploy start --ignore-conflicts`), not just the rule's file.
- **Fix:** deploy the folder. Don't deploy `sharingRules` alone into an org that has no Service Hub field yet.

## The deploy says contactAccessLevel is missing

- **Why:** this happens only if you wrote your own sharing rule file. Salesforce's rule file needs `contactAccessLevel` under `accountSettings` even when Contact is Controlled by Parent, where the rule form has no Contact Access box. Measured: `Required field is missing: contactAccessLevel`.
- **Fix:** copy `force-app/main/default/sharingRules/Account.sharingRules-meta.xml` from this folder and change only its names and values.

## I can't untick Grant Access Using Hierarchies

- **Why:** on a **standard object** the box is ticked and greyed out: Salesforce Help says it is "enabled for most standard objects, but not all of them", and that you can only deselect it for **custom objects** that don't have a default access of Controlled by Parent. Clicking a greyed box does nothing.
- **Fix:** nothing to fix. Don't look for a way round it; there isn't one for Opportunity. **Cancel** the Edit page and save nothing.

## I took a user's role away and their manager lost their deals

- **Why:** that's the lesson. Diane read Danny's deals through the **role hierarchy**: her role above his. With his role blank, Danny isn't on the stairs, so nobody above him reaches his records. Nothing else was lost: Danny still owns and sees his own deals, and his Manager field is untouched.
- **Fix:** put the role back: Setup, **Users**, **Danny Reyes**, **Edit**, **Role**: **Sales Rep, Chicago**, **Save**. Diane can read his deals again within seconds. Or run `sf apex run --file scripts/put-danny-diane-in-roles.apex`, which gives him his role again.

## Salesforce let me save a user with no role

- **Why:** it saves without a warning. Salesforce Help says every user must be assigned to a role, or their data won't display in role-based reports, but Setup doesn't stop you. A user with no role is simply off the stairs.
- **Fix:** nothing to fix in this part: put the role back (card 3). In your own org, give each user a role on purpose.

## My own admin user has no role

- **Why:** that's how this org starts, and a hands-on org too. System Administrator has **View All Data**, so you see every deal anyway.
- **Fix:** nothing to fix. Don't put your own user in a role here, and never open your own user's Edit page for this.

## My extra user's Managers in the Role Hierarchy says [0]

- **Why:** the list shows only people who sit in a role **above** the user's role. In a hands-on org your own user has no role, so nobody above your extra user has one: the list stays **[0]** with the role on or off. Danny's list reads [1], Diane Foster, only because Diane sits in Chief Revenue Officer above him.
- **Fix:** nothing to fix. Make sure the extra user's role is set (card 3, then back), and remember the list is on the user's own page, in the links at the top.

## Where is Grant Access Using Hierarchies in the metadata?

- **Why:** it isn't in the object's metadata files, so no deploy here sets or reads it. It is a Setup-only setting.
- **Fix:** nothing to fix. Sharing Settings, Organization-Wide Defaults, **Edit**, only to look, then **Cancel**.

## I set the Manager field and nothing changed

- **Why:** the **Manager** field on a user (Setup, Users, Edit, under Approver Settings) opens **no records**. It names a user's manager for approval processes. Sharing deals upward is the **role hierarchy's** job, so Diane still can't see Danny's deal until both of them sit in roles and Diane's role is above Danny's. The video leaves Danny's Manager set to Diane on purpose, and this folder does too.
- **Fix:** nothing to fix. Put Diane in **Chief Revenue Officer** and Danny in **Sales Rep, Chicago**.

## Diane still can't see Danny's deal

- **Why:** both people need a role. A user with no role isn't on the stairs: nobody above them, and nobody they sit above. Diane's role must also be **above** Danny's, on the same branch. It shows within seconds of the second save, with no banner.
- **Fix:** Setup, **Roles**, **Set Up Roles**: Diane under **Chief Revenue Officer**, Danny under **Sales Rep, Chicago**, and Sales Rep, Chicago under Sales Manager, Chicago under Chief Revenue Officer. Check by the query in the README (`UserRecordAccess`), never by logging in as her.

## The role form shows Opportunity Access and Case Access

- **Why:** they are settings for the people who **own accounts** in the role (can they also see or edit the deals and cases on those accounts?). They don't open deals owned by people below them: the hierarchy does that. The next episode's.
- **Fix:** leave both at the form's defaults. The three roles in this folder use the form's defaults too (Opportunity Edit, Case None). If your own deals are Public Read/Write, the form may not show Opportunity Access at all (Salesforce Help, "Role Fields").

## My new role's page says "This role reports to: None"

- **Why:** that's a **top role**. On the form the field shows your company's name (Kestrel Industrial), which is the company itself, and Salesforce shows it as **None** once the role is saved. The page also says `Hierarchy: Kestrel Industrial » Chief Revenue Officer`. Nothing is wrong.
- **Fix:** nothing to fix.

## There's already a role called SVP Customer Experience

- **Why:** a sample role Salesforce puts in a new org. Nobody sits in it, and nothing here uses it. A Trailhead hands-on org has a whole sample tree of 18 roles under CEO instead.
- **Fix:** leave it. Build the three roles beside it. The Roles page then shows four (in a scratch org).

## There's no Add Role link under my new role

- **Why:** the tree is collapsed. After you save a role, Setup lands on that role's own page, which has no Add Role link and no link back to the tree.
- **Fix:** Setup, **Roles**, **Set Up Roles** (every visit opens on **Understanding Roles**), then **Expand All**, and the link is under each role.

## I can't delete a role

- **Why:** a role that still has users in it, or roles below it, can't be deleted. Setup says so when you try; we haven't walked the exact words in a browser, so they aren't quoted here.
- **Fix:** move the users out first (their Edit page, **Role**), delete from the bottom up, or leave the roles alone.

## "The roles are missing" (the script)

- **Why:** you ran `put-danny-diane-in-roles.apex` before the deploy that brings the three roles.
- **Fix:** `sf project deploy start --ignore-conflicts` from this folder, then the script again.

## "There is no Danny Reyes or no Diane Foster" (the script)

- **Why:** the script found no such user, so it changed nothing. A hands-on org has neither, and a new org gets them from `add-danny-diane.apex`.
- **Fix:** in a new org, run the README's list in order; in a hands-on org, use the By clicks cards.

## The script says a user is "already in another role"

- **Why:** someone put Diane or Danny in a different role, so the script left them alone rather than move them.
- **Fix:** move them by clicks (Setup, Users, Edit, **Role**), or clear the role there and run the script again.

## Installed Unit isn't on the Edit page

- **Why:** an Installed Unit is the child of an account in a **master-detail** relationship, so it is **Controlled by Parent**: it follows its account, and Salesforce doesn't let you change it. It shows in the table at the bottom of the page (Covered Unit too) and never on **Edit**.
- **Fix:** nothing to fix. To change who sees pumps, change Account's setting (a different episode), or a permission.

## The external list offers Public Read/Write, but Save says no

- **Why:** every row's outside list offers the same levels as its inside one, and Setup only checks when you click **Save**: the outside default must be **more restrictive or equal** to the inside one. Account's inside default is **Public Read Only**, so an outside **Public Read/Write** is refused.
- **Fix:** **Cancel**. Nothing was saved. (In a hands-on org whose Account is Public Read/Write, that save **would** go through: Cancel anyway.)

## I set accounts to Private and my deals and cases changed too

- **Why:** Setup's own rule: when Account is Private, Opportunity must be Private too (Salesforce's Help says the same for Case). Setup warns you with an alert, then switches deals and cases to Private together with accounts. The follow-on is a recalculation.
- **Fix:** if you didn't mean it, **Cancel** before saving. If you saved, set the rows back one by one, one change at a time, waiting for each recalculation. Part 2 never saves that change.

## Edit says Invalid Data

- **Why:** the last change you saved is still being recalculated, and Setup refuses a second change meanwhile. The text we saw in the script's walk: `Error: Invalid Data. Review all error messages below to correct your data.`
- **Fix:** **Cancel**, wait a minute, refresh the Sharing Settings page, try again.

## Setup won't take my second change

- **Why:** Setup says you can submit changes after the operation completes. The first one is still being recalculated.
- **Fix:** wait, refresh until the yellow banner is gone, then change the next row.

## I lowered deals and the page still shows the old value

- **Why:** lowering a default keeps the old value on the page, with a yellow banner, until the recalculation finishes (about 30 to 55 seconds in this small org). Raising shows the new value at once.
- **Fix:** refresh after a minute.

## My Opportunity row says Public Read Only after part 2

- **Why:** you raised it in card 1 and didn't put it back, or the lower-again save is still being recalculated.
- **Fix:** card 1's second half: **Edit**, **Opportunity**: **Private**, **Save**, **OK**, wait a minute, refresh. Or run `sf project deploy start --ignore-conflicts` from this folder.

## My rep sees no deals at all

- **Why:** you took Opportunities off the rep's **profile** (the bust). A profile is a key to a whole object: with Read off, the rep has no Opportunity row at all, not even for their own deals. Private doesn't do this; it still lets an owner see their own deals.
- **Fix:** Setup, **Profiles**, **Kestrel Sales Rep**, **Edit**, tick **Delete** (Read and Edit tick with it), tick **Create**, **Save**. Then the org-wide default is the tool for "only their own".

## I chose Private and it still says Public Read Only

- **Why:** lowering a default makes Salesforce work through every deal. Setup keeps showing the old value, with a yellow banner, until it is done (about 30 to 55 seconds in this small org).
- **Fix:** wait a minute, then refresh the Sharing Settings page. If you used the CLI, run the `owdUpdateFinished` check from the README until it shows a row timed after your deploy.

## Setup says I can't change it now

- **Why:** the last change is still being recalculated, and Setup refuses a second change meanwhile. The error we saw in the script's walk: `Error: Invalid Data. Review all error messages below to correct your data.`
- **Fix:** **Cancel**, wait a minute, refresh, and try again. Change only the Opportunity row.

## I can't find Change Owner

- **Why:** it isn't a button on the page. It sits in the deal's menu.
- **Fix:** open the deal, then **Show more actions** (the arrow at the right of the buttons), **Change Owner**. If your org has no Danny or Diane (a hands-on org), give the deal to Tom, and keep Lakeside as yours.

## The admin still sees every deal

- **Why:** that's right. **System Administrator** has **View All Data** and **Modify All Data**, which sit above every default, so Private never hides a deal from the admin. It also means the Sharing Hierarchy can't show you what Danny can't see.
- **Fix:** nothing to fix. Don't take those permissions off System Administrator. To check what Danny sees without logging in as him, use the `UserRecordAccess` query in the README.

## My user isn't in the Sharing Hierarchy

- **Why:** the Sharing Hierarchy lists only people who get **more** than the default: the owner, and users with View All Records or View All Data. At Private, someone who only has the floor isn't listed. In a hands-on org the 18 sample roles can also add people (next episode's).
- **Fix:** nothing to fix. Danny isn't on **Lakeside's** list, which is the point.

## "There is no Danny Reyes or no Diane Foster" (the script)

- **Why:** the script found no such user, so it changed nothing. A hands-on org has neither, and a new org gets them from `add-danny-diane.apex`.
- **Fix:** run `ep-08a`'s `scripts/add-danny-diane.apex` (a new-org path does it already), then run `give-deals-their-owners.apex` again. In a hands-on org, use clicks (the README's cards).

## "Opportunity has no Direct Deal record type yet" or "No deal called Brookfield Water - pumps" (the script)

- **Why:** you ran `give-deals-their-owners.apex` before the deploy (record types), or before `add-deals.apex`.
- **Fix:** `sf project deploy start --ignore-conflicts` from `ep-10a`, and in a new org the earlier scripts in the README's order, then the script again.

## Brookfield Water's Lakeside deal has the wrong owner or is there twice

- **Why:** you made Lakeside by clicks and the script found it by name; or you made it twice.
- **Fix:** the script finds the first one called `Brookfield Water - Lakeside plant` and gives it to Diane. Delete the extra by hand.




## I muted Edit and the user can still edit

- **Why:** a muting permission set mutes only the permission sets **inside its own group**. A permission set the user has **directly**, a **profile**, or another group still gives Edit.
- **Fix:** on the user's page, **View Summary**, **Object Permissions**, the row's menu, **Access Granted By** shows which one gives it. Take that set off the user (here: **Installed Unit Access**, if it is still on Danny directly).

## I muted Edit and Delete got muted too

- **Why:** Delete and Modify All Records depend on Edit, so muting Edit mutes them with it. Through a deploy it works the other way: muting Delete alone is refused (`To mute Delete, first mute Modify All Records.`), so this folder's file mutes all four.
- **Fix:** nothing to fix. Mute Edit by clicks and the dependants tick themselves.

## The group says Outdated or Updating

- **Why:** Salesforce recalculates a group after you change it. For a few seconds the group's **Status** reads **Outdated** or **Updating**, and assignments can't change meanwhile.
- **Fix:** wait, and refresh the group's page, until it says **Updated**. If it stays stuck, click **Recalculate** on the group's page. Then run `give-danny-contract-reps.apex` again (it says so itself if it finds the group not yet Updated).

## I can't find where to mute

- **Why:** a muting permission set is made **inside a group**, never on its own: one per group.
- **Fix:** Permission Set Groups, your group, **Muting Permission Set in Group**, **New**. The label is pre-filled `Kestrel Contract Reps Muted`: type over it.

## "There is no Kestrel Contract Reps group yet" (the script)

- **Why:** you ran `give-danny-contract-reps.apex` before deploying this folder.
- **Fix:** `sf project deploy start --ignore-conflicts` from `ep-09b`, then run the script again. It also says `There is no Danny Reyes in this org` if Danny was never added: run `ep-08a`'s `scripts/add-danny-diane.apex`, then `ep-09a`'s `move-danny-to-sales-rep.apex`.

## The deploy says the group can't be deployed, or the muting set is missing

- **Why:** the group lists the muting set by its API Name (`No_Pump_Edits`), so both must go in the same deploy.
- **Fix:** deploy the whole folder (`sf project deploy start`), not one file.

## "Add Assignment" says the list view was deleted

- **Why:** a permission set's own **Manage Assignments**, **Add Assignments** page failed in our scratch org.
- **Fix:** assign from the **user's** page: **Permission Set Group Assignments** (or **Permission Set Assignments**), **Edit Assignments**.

## The Delete box on Standard User won't change

- **Why:** Setup won't let you edit the object permissions of Salesforce's own profiles: on **Standard User**'s Edit page they are fixed ticks, not boxes. (Salesforce Help: "You can't edit object or user permissions in standard profiles.")
- **Fix:** **Clone** it (Profiles, **Standard User**, **Clone**), and change the copy. This folder never deploys object permissions onto Standard User either.

## My permission set has Delete off, and the user can still delete

- **Why:** a permission set only **adds**. "Delete: disabled" in a set means "nothing from me", never "no". The user keeps everything their profile gives.
- **Fix:** take the permission away on the **profile**. On the user's page, **View Summary**, **Object Permissions**, the Account row's menu, **Access Granted By** shows which profile or set gives it.

## "Not changed yet?" View Summary still shows the old answer

- **Why:** the summary doesn't update at once after you change a profile or an assignment.
- **Fix:** refresh the page.

## Ticking Modify All Records ticked Delete too

- **Why:** Modify All Records needs Read, Edit, Delete and View All Records, so Salesforce ticks them for you. Via the API the same rule reads: `Permission Modify All Account depends on permission(s): Delete Account`.
- **Fix:** **Cancel**, don't Save, if you only looked. To take Delete off, untick **Modify All Records** first.

## My clone lost Contracts and Assets

- **Why:** **Read** on Accounts was unticked and saved. The clone loses the objects that depend on it (Assets, Contracts, Entitlements) and ticking Read again doesn't bring them back.
- **Fix:** delete the clone and clone **Standard User** again. Untick **only Delete**.

## Danny's phone page disappeared

- **Why:** a Lightning page is activated **by profile**. A new profile has no activation, so Danny on **Kestrel Sales Rep** sees the standard phone page until you add the profile.
- **Fix:** Lightning App Builder, **Dealer Phone Page**, **Activation**, add **Kestrel Sales Rep** and keep Standard User. This folder's deploy already does it.

## "There is no Kestrel Sales Rep profile yet" (the script)

- **Why:** you ran `move-danny-to-sales-rep.apex` before deploying, or deployed another folder.
- **Fix:** from `ep-09a`, `sf project deploy start --ignore-conflicts`, then run the script again. It also says `There is no Danny Reyes in this org` if Danny was never added: run `ep-08a`'s `scripts/add-danny-diane.apex` first.

## I deployed ep-08b and Kestrel Inside Sales can't see Accounts

- **Why:** a deploy can't clone, and `ep-08b`'s profile file carried no object permissions. Only five Read rows came with it.
- **Fix:** deploy this folder (`The org you already have`). Its file carries all 49 of Standard User's object permissions, with Delete off on Accounts.

## I can't delete my permission set

- **Why:** a permission set that's assigned to someone can't be deleted.
- **Fix:** take it off every user first (the user's page, **Permission Set Assignments**, **Edit Assignments**), then **Delete**.

## "Add Assignment" says the list view was deleted

- **Why:** a permission set's own **Manage Assignments**, **Add Assignments** page failed in our scratch org.
- **Fix:** assign from the **user's** page: **Permission Set Assignments**, **Edit Assignments**.

## My weekend is still open

- **Why:** a day left at `--None--` means **all day**, not closed. Saving Monday to Friday only shows **Saturday All Day** and **Sunday All Day**.
- **Fix:** Login Hours, **Edit**, set Saturday and Sunday from **12:00 AM** to **12:00 AM**, **Save**. That is how Salesforce closes a day. (In the deploy, `saturdayStart` and `saturdayEnd` are both `0`.)

## Saving the login IP range says "Error: Invalid Data."

- **Why:** Salesforce is warning you: the range doesn't cover **your own** IP address, so a user on this profile who logs in from your address would be refused. It prints your address in the message.
- **Fix:** if you aren't on this profile, tick **Save this IP Range even though it does not cover my current IP address** and **Save**. Never do that on a profile you are on.

## I locked myself out

- **Why:** you were on a profile with login hours or an IP range, and logged in outside them or from another address.
- **Fix:** Help describes how an admin removes the restriction ("Restrict Login Hours" and "Restrict Login IP Addresses" pages). This folder was never tried locked out, so nothing here is tested. Never put either on the profile you use: Kestrel Inside Sales has nobody on it for that reason.

## Login hours look shifted

- **Why:** the hours are stored as minutes after midnight and shown in the **org's default time zone** (Company Information). A profile's detail page shows them in your own time zone, the edit page in the org's. A scratch org's time zone is set to Chicago by the new-org path's `Organization` update.
- **Fix:** check the org's default time zone in Setup, **Company Information**, and the note on the Login Hours edit page ("All times are in ...").

## The trusted range didn't skip the code

- **Why:** a trusted IP range **skips the new-device check in most cases**, not always. Free and practice orgs ask for the code anyway (Help). It also doesn't touch MFA, which is a different check.
- **Fix:** nothing to fix: treat the range as a convenience, never as security. A **login IP range** on a profile is the one that blocks.

## There is no Login link next to Danny

- **Why:** **Administrators Can Log in as Any User** is off in **Login Access Policies**, or the user is inactive. This folder turns it on (since `ep-02b`).
- **Fix:** Setup, Quick Find `login access`, **Login Access Policies**. Don't click Login in this episode.

## I ticked the org-wide MFA box

- **Why:** Identity Verification's multi-factor box applies to everyone, you included.
- **Fix:** you'll be asked to register a method (an authenticator app, a security key, a passkey) at your next login. Help's "Register" page walks through it. Untick the box only after you have registered.

## The deploy says the profile can't be created

- **Why:** a profile on the **Salesforce** license needs a free license kind in the org. A scratch org from this folder has it. A hands-on org may not.
- **Fix:** by clicks, clone Standard User (card 1); cloning needs no free license.

## A Platform Danny can't take Kestrel Inside Sales

- **Why:** the user license decides which profiles you can pick: a profile made from Standard User is a **Salesforce** license profile.
- **Fix:** card 4 with Tom (Standard User), never your own user.

## Salesforce isn't in the User License list

- **Why:** the org has **no Salesforce licenses left**. Setup, Quick Find `company`, **Company Information**, **User Licenses** shows total, used and remaining. A practice org from this folder has 5, and Danny and Diane take the last two. A Trailhead hands-on org has only 2 and they're used since episode 2, so Salesforce is never in the list there.
- **Fix:** deactivate a practice user you don't need (a deactivated user gives the license back; a frozen one doesn't), or use **Salesforce Platform** if the list offers it. Salesforce Platform users can't open deals.

## `Not enough Salesforce licenses` or `LICENSE_LIMIT_EXCEEDED` from a script

- **Why:** the same thing, from the command line. `add-danny-diane.apex` checks first and prints `Not enough Salesforce licenses: N left, 2 needed`; if something else used the licenses between the check and the insert, Salesforce says `LICENSE_LIMIT_EXCEEDED`.
- **Fix:** free a license (deactivate a user), then run the script again. It skips anyone already added.

## I can't find Delete on a user

- **Why:** there isn't one. A Salesforce user can't be deleted, because records point at them: their deals, their notes, their history.
- **Fix:** **Freeze** to stop a login now; **Deactivate** (untick **Active**) when nothing needs them.

## I froze a user and the license count didn't change

- **Why:** that's right. **Freeze** stops the login and **keeps the license**. Only **Deactivate** gives it back.
- **Fix:** untick **Active** on the user (Users, **Edit**). Company Information can take a while to refresh: Help, "View Your Org's User Licenses in Setup".

## I can't deactivate a user: "default owner of leads"

- **Why:** Salesforce won't deactivate the user named as the **Default Lead Owner**, because new leads from the web would have nobody to belong to. In this org that's you, so it doesn't happen to New Reps, Danny or Diane.
- **Fix:** Setup, Quick Find `lead settings`, **Lead Settings**, **Edit**, pick someone else as **Default Lead Owner**, **Save**, then deactivate. Don't deactivate yourself.

## Add Multiple Users marks Role with an asterisk

- **Why:** the page shows `*` on Role, but a row saves with no role.
- **Fix:** leave Role at `<None Specified>`. Danny and Diane are meant to have no role.

## Add Multiple Users says the username is taken

- **Why:** a username (the **Email (User Name)** box) must be unique across **every** Salesforce org in the world, and `danny.reyes@example.com` is taken in many.
- **Fix:** add a long random number: `danny.reyes.48210937@example.com`. The code does this for you (`danny.reyes.<number>@kestrel.example`).

## The script printed nothing

- **Why:** `sf apex run` prints a program's `System.debug` lines inside the debug log, among many other lines.
- **Fix:** look for the lines that contain `USER_DEBUG`, such as `Added Danny Reyes` or `Already there, skipped: Danny Reyes`.

## I added a field and it isn't on the page

- **Why:** a field added later in the **page layout editor** never reaches a Dynamic Forms page: the page lists its own fields. The **New Field** wizard's page step (step 4, **Installed Unit Record Page**, already ticked) puts a new field at the **bottom of the first section** of the page if the page is ticked.
- **Fix:** open the page (a unit's gear, **Edit Page**), find the field in the **Fields** tab on the left and drag it where you want it, then **Save**. Or move the one the wizard added.

## "Sorry to interrupt" after Upgrade Now's Finish

- **Why:** App Builder sometimes shows this error banner (once, or twice stacked) while the wizard builds the sections. The page is fine.
- **Fix:** click **OK** until it is gone and carry on. Don't copy the error ID anywhere.

## The wizard added a "Record Detail - Mobile" component

- **Why:** the Salesforce mobile app setting **Dynamic Forms and Dynamic Highlights Panel on Mobile** is off in your org, so Upgrade Now keeps a separate component for phones, and phones keep showing the whole layout (including Purchase Price).
- **Fix:** Setup, Quick Find `Salesforce Mobile App`, turn **Dynamic Forms and Dynamic Highlights Panel on Mobile** on, then remove the **Record Detail - Mobile** component from the page. (A new scratch org has it on.)

## Extended Until never shows

- **Why**, in the order to check:
  - **Extended Warranty** isn't ticked on that unit. The rule says it must be.
  - The page isn't the active one: Setup, Object Manager, Installed Unit, **Lightning Record Pages**, the page's **Activation** should say **Org Default**. Or you opened the unit in a **console app**, which can use its own page.
  - The user can't read **Extended Warranty** (a rule on a field the user can't see counts as false, Help says). A profile needs read access to it; this folder's two profile files give it to System Administrator and Standard User.
  - Reload the page.

## My Desktop rule's field shows on a tablet in the Salesforce app

- **Why:** a rule on **Device** (Form Factor, Equal, Desktop) hides the field on a phone, and a tablet in the **Salesforce mobile app** counts as a phone in activation. If the field still shows there, Dynamic Forms on Mobile is off (see above) or you're looking at a browser on a tablet, which counts as a desktop.
- **Fix:** turn the mobile setting on, close the app and open it again.

## "Edit Page" opened my live page

- **Why:** once a custom page is active, a record's gear, **Edit Page**, opens it, and a saved change goes live. That is what the cards use on purpose.
- **Fix:** nothing to fix. To work on a copy, make a new page from **Lightning Record Pages**, **New**.

## Serial Number won't take a rule

- **Why:** Serial Number is a **required** field, so the video's advice is never to give it a rule: a rule that hides a required field on a page can leave a record that can't be saved. (Not tested here.)
- **Fix:** give the rule to another field (Purchase Price or Extended Until).

## A hidden field is still in my report / API / list view

- **Why:** a visibility rule changes only what the **page** shows. It isn't security: reports, list views and the API still show the field to anyone allowed to read it. **Field-level security** is the lock.
- **Fix:** for a real lock, remove the field from the profile or permission set (Setup, **Profiles**, the profile, **Object Settings**, Installed Unit, **Edit**).

## The deploy says the Extended Until field "doesn't exist" in a profile or the layout

- **Why (described, not copied):** the field and the profiles deploy in one go from this folder. Deploying only a profile or only the layout file into an org that lacks the field stops, because the file names a field the org doesn't have yet.
- **Fix:** deploy the whole folder (`sf project deploy start --ignore-conflicts`), not single files.

## The script says there is no unit with serial number PX60-0388

- **Why:** a new org gets its units from `data/`, and you didn't load it; or you renamed the unit's serial number.
- **Fix:** load `data/` once in a new org, or tick **Extended Warranty** and type **Extended Until** by hand on any unit (card 3).

## The deploy stops on the page: "'{!$Client.formFactor}' is a picklist field ... invalid field value"

- **Why:** a Device rule's value is the form factor's own name: **Large** is a desktop and **Small** a phone. `Desktop`, `DESKTOP` and `Medium` in the file are refused (copied from a real deploy while building this folder).
- **Fix:** copy the folder's page as it is.

---

Episode 7, part 1's traps and every earlier episode's follow, exactly as in `ep-07a`.

## My page doesn't show on the phone

- **Why**, in the order to check:
  - The page isn't **activated**: Lightning Record Pages shows it, but with no assignment. Save is not Activate. Setup, Object Manager, Account, Lightning Record Pages, **Dealer Phone Page**, **Edit**, **Activation...**.
  - You're looking at the wrong **app**: the page is for the **Sales** app. In a console app, or in **Kestrel Service**, you get the usual page. Check with **Look Up an Assignment** (card 4).
  - You're looking at a **desk**: the activation says **Phone**. On a desk nothing changes. That's the point.
  - **You aren't a Standard User.** The activation names the **Standard User** profile. You, as the System Administrator, keep the usual page on your own phone. Look it up as Standard User instead of testing on your phone.
  - The record isn't a **Dealer**: Brookfield Water is a Direct Customer and keeps the usual page.
  - On a real phone the Salesforce app has to be **closed and opened again** after an activation.
  - Reload the page in App Builder or the browser.
- **A phone in a browser doesn't work.** A Mac browser pretending to be a phone lands in Salesforce Classic, not Lightning (found while building this episode). Use **Look Up an Assignment**, or App Builder's **Change Preview Device**, **Phone**.

## The header didn't change on Pennine Pumps

- **Why:** the record isn't a **Dealer** (a compact layout goes by record type), the assignment wasn't saved (**Compact Layout Assignment**, **Edit Assignment**, **Dealer** row, **Dealer Compact**), or the page is cached.
- **Fix:** reload. Check Setup, Object Manager, Account, **Compact Layouts**, **Compact Layout Assignment**. A compact layout is never assigned to a profile or a person.

## There's no tick box for Dealer on Compact Layout Assignment

- **Why:** the Record Type Overrides list has no tick boxes (the page layout assignment grid does).
- **Fix:** click the **Dealer** row, then pick **Dealer Compact** under **Compact Layout to Use**, then **Save**. The row reads `1 Selected`, then `1 Changed`.

## "Edit Page" changed my live page, or made a page I didn't want

- **Why:** a record's gear, **Edit Page**, makes a copy of Account's standard page the first time (named **Account Record Page**, not **Dealer Phone Page**). Once a custom page is active, **Edit Page** opens that live page, and a saved change goes live.
- **Fix:** make a new page from **Lightning Record Pages**, **New** (card 1). To change an active page use **Lightning Record Pages**, the page, **Edit**.

## The Opportunities list says it cannot be displayed

- **Why:** a new **Related List - Single** starts on **Account Brands**, which a plain org has no use for, and App Builder warns until you change it.
- **Fix:** select the component, set **Related List** to **Opportunities**.

## "Save without required fields?" on a page I saved

- **Why:** this org has **multiple currencies**, so Account's **Currency** is required by Salesforce and neither Account layout shows it. Only an upgraded **Dynamic Forms** page (part 2) warns about this; if you see it here, you're on a different page.
- **Fix:** read it, and choose to save anyway.

## My phone shows a different Salesforce seller page

- **Why (not verified):** a new org has **Seller-Focused Sales Mobile Experience** on, with a **Sales Cloud Mobile** app, and a user with the **Native Seller Experience** permission may get Salesforce's own seller pages on a phone instead of ours. This was read in a third-party article and not tested on a real phone.
- **Fix:** none needed for the lesson: the activation is tested with **Look Up an Assignment**.

## The deploy of the Sales app stops

- **Why:** this folder deploys the standard **Sales** app with one block added. The deploy checks every tab in it against your org; an org whose Sales app is different (a tab your org doesn't have, another utility bar) can refuse it. (Described here, not copied: this folder's deploy succeeded in the two test orgs.)
- **Fix:** delete `force-app/main/default/applications/standard__LightningSales.app-meta.xml`, deploy again, and do card 3 by clicks.

## The deploy stops on Dealer_Phone_Page: "property [label] in component [flexipage:tabset]"

- **Why:** a Lightning page with a **Tabs** component only validates at **API version 68.0**; the research for this episode saw `Invalid... property [label] in component [flexipage:tabset]` at 62.0.
- **Fix:** keep `"sourceApiVersion": "68.0"` in `sfdx-project.json`, as this folder has it.

---

Episode 6, part 2's traps and every earlier episode's follow, exactly as in `ep-06b`.


## "Warning: A opportunity record type must be associated with a sales process"

You click **New** on Opportunity's Record Types and Salesforce shows this instead of the form.

- **Why:** an Opportunity record type has to name a sales process, and the org has none yet. (A deploy says the same in another way: a record type file with no `businessProcess` fails.)
- **Fix:** make the sales process first: Setup, Quick Find `Sales Processes`, **New**. The warning page's link may do nothing: use Quick Find.

## There's no choice page when I click New on a deal

- **Why:** you have only one Opportunity record type to pick from, or **your own Set Default Record Types box** for Opportunity (avatar, **Settings**, **Display & Layout**, **Set Default Record Types**) is ticked. A deploy can't change that personal setting.
- **Fix:** untick the box, or check your profile has both types (Setup, **Profiles**, your profile, **Record Type Settings**, Opportunity's **Edit**).

## I changed a deal's record type and its Stage is wrong

- **Why:** Change Record Type saves even when the deal's Stage isn't in the new sales process (a deal at Needs Analysis changed to a Dealer Deal): the stage bar lights no step.
- **Fix:** open the deal, **Edit**, and pick a Stage the new process has.

## "Record Type ID: this ID value isn't valid for the user"

- **Why:** no profile (or permission set) gives that person the record type. A deployed record type is available to nobody until a profile names it: this folder's two profile files do that for System Administrator and Standard User only.
- **Fix:** Setup, **Profiles**, the profile, **Record Type Settings**, Opportunity's **Edit**.

## The deploy says the sales process "can't specify a default" (or a stage name is wrong)

- **Why:** a sales process's values in metadata are only names, with no `default` (Salesforce says `Cannot specify a default on: Opportunity`), and a stage with `/` or `.` in it is written with an escape: `Proposal%2FPrice Quote`, `Negotiation%2FReview`, `Id%2E Decision Makers`.
- **Fix:** copy the folder's files as they are.

## There's no "Select a record type" page when I click New

- **Why:** Salesforce skips the choice when you have only one record type to pick from, or when **your own Set Default Record Types box** (avatar, **Settings**, **Display & Layout**, **Set Default Record Types**) is ticked for Account: it then uses your default without asking. A deploy can't change that personal setting.
- **Fix:** untick the box, or check that your profile has both types available (Setup, **Profiles**, your profile, **Record Type Settings**, Account's **Edit**).

## I made Dealer first, and now every new account is a Dealer

- **Why:** the first record type you make ticks everything, and **Make Default** goes to it for every profile. Direct Customer made second isn't anyone's default.
- **Fix:** Setup, **Profiles**, your profile, **Record Type Settings**, Account's **Edit**, **Default: Direct Customer**, **Save**; do it for each profile you use. (From memory, not walked.)

## The Type list shows ten values, not two

- **Why:** the record has no record type (like Sample Account for Entitlements), or you opened the field's own page. A record with no record type, the **Master** one, offers every Type value.
- **Fix:** give the record a record type (**Change Record Type** on its page), or edit Type under the record type's own Picklists Available for Editing.

## "Record Type ID: this ID value isn't valid for the user"

- **Why:** no profile (or permission set) gives that person the record type, so they can't make or save a record of it. A deploy of a record type gives it to nobody until a profile names it: this folder's two profile files do that for System Administrator and Standard User only.
- **Fix:** Setup, **Profiles**, the profile, **Record Type Settings**, Account's **Edit**, move the type to Selected, **Save**.

## I changed the layout and nothing changed

- **Why:** the page is cached, or the layout isn't assigned to that record type and profile.
- **Fix:** reload. If it hasn't changed, log out and in. Then check Setup, Object Manager, Account, Page Layouts, **Page Layout Assignment**.

## A deploy of a record type or profile stops

- **Why:** the video's research found that a record type with `active` false can't be a profile's default, so a profile file naming it as `default` true is refused. (This folder never does that; the message is from memory, not copied.)
- **Fix:** keep a profile's default record type active and visible in every profile file you deploy.

## The roll-up is empty, or not up to date

Unit Count or Installed Value shows nothing for someone, or an old number.

- **Why:** a deployed field gets no field access. This folder gives the System Administrator and Standard User profiles **read** access to the two roll-ups; any other profile needs it too. Separately, Salesforce says a mass recalculation after a roll-up is made, or after a currency rate changes, can take **up to 30 minutes**.
- **Fix:** Setup, Object Manager, Account, Fields & Relationships, the roll-up, **Set Field-Level Security**; or wait and refresh.

## "This custom field is referenced elsewhere in salesforce.com."

Changing Installed Unit's Account back to a lookup, or deleting Purchase Price, Install Date or the Account field, is refused.

- **Why:** a roll-up summary field uses them. Salesforce locks the master-detail and the fields a roll-up adds up.
- **Fix:** delete the roll-up summary field first (the lock is the point of the exam question).

## "You cannot create this type of field because this object already has two master-detail relationships."

- **Why:** a junction object has exactly two master-detail fields, and Covered Unit has both. A third is refused.

## "You cannot deploy to a required field: Covered_Unit__c.Contract__c" (or `Installed_Unit__c`)

- **Why:** a master-detail field is always required. A profile or permission set that names it is refused.
- **Fix:** remove its `fieldPermissions` block.

## A deploy says "Invalid field ... in related list" on a layout

- **Why:** a related list's columns have to be fields the Metadata API knows by that name. This folder's Contract layout uses `Installed_Unit__c.NAME` (the unit number); names for Contract's own fields (Contract Number and the rest) were all refused when this folder was built, so the Installed Unit layout's Contracts list has no Contract column. Add it by clicks (README card 4).

## A load stops, or a Covered Unit says "required"

- **Why:** a Covered Unit needs its contract and its unit first. `data/plan.json` loads Account, units, Contract and Covered Units in that order.
- **Fix:** keep the order, and load only once.

## I can add the same unit to a contract twice

- **Why:** nothing stops it. A junction object doesn't prevent duplicates (no validation rule or unique field is in this folder). Unit Count counts units, not Covered Units, so it doesn't change.

## There's no Contracts list on Brookfield's page, and no name on a contract

- **Why:** Brookfield's Account Layout has Installed Units, not Contracts: open contracts from the App Launcher (search it if it isn't listed). A contract has no name box on the form: **Contract Name** exists but is hidden by default, so contracts are called by number (00000101).
- **Fix:** none needed; make the Contract Name field visible only if you want it.

## The new contract won't save without a Status

- **Why:** Status has no default on the New Contract form. Pick **Draft**.

## Tom can't see Covered Units

- **Why:** this folder gives Tom's permission set nothing for them. If you add **Read** on Covered Units, Salesforce also needs Read on Contracts, Accounts and Installed Units in the same set; and to add rows he needs the junction's Contract field on **Read Only** (Sharing Setting).

## "Cannot add master-detail relationship due to existing data rows"

Making Account a master-detail field stops with this message (a deploy shows it as a component failure on `Installed_Unit__c.Account__c`).

- **Why:** a master-detail field is required, so Salesforce won't add one while any unit has no Account. One empty unit is enough.
- **Fix:** make Account a **Lookup** first, give **every** unit an account (the paper-clip test unit too: delete it or fill it), then change the field type. By code that is the `lookup-first` folder, `scripts/fill-accounts.apex`, then the real deploy (README, "The org you already have").

## "You cannot deploy to a required field: Installed_Unit__c.Account__c"

- **Why:** a master-detail field is always required, and Salesforce refuses a profile or permission set that names a required field.
- **Fix:** remove the `fieldPermissions` block for `Installed_Unit__c.Account__c` from the file. Nothing else is needed: the field is always visible and editable.

## "Permission Read Installed_Unit__c depends on permission(s): Read Account"

Tom's (or anyone's) permission set refuses to save or deploy Installed Unit permissions.

- **Why:** a unit is now the detail of an account, so reading units needs reading accounts. Changing Account to master-detail also **emptied** the set's Installed Unit boxes without a word.
- **Fix:** by clicks, tick **Read**, **Create**, **Edit** on Installed Units again and Salesforce adds Read on Accounts. By code, deploy this folder: `Installed_Unit_Access` has both.

## Tom can see units but can't add one

- **Why:** either his Installed Unit boxes were emptied by the change (see above), or the master-detail's **Sharing Setting** is **Read/Write**, which needs edit access to the account itself.
- **Fix:** re-tick Read, Create, Edit on the permission set, and set the Sharing Setting to **Read Only** (Fields & Relationships, Account, Edit).

## My unit vanished

- **Why:** its account was deleted, and a master-detail's detail records go with their master.
- **Fix:** **Recycle Bin** (App Launcher, search it), undelete the account: its units come back. It works for up to 15 days.

## "Installed Units isn't on Brookfield's page", or "There's no Owner on my units"

- **Why:** the related list loads when it scrolls into view, and a deployed field doesn't add itself to a layout (this folder's Account Layout does). A unit has no Owner because the account's owner owns it.
- **Fix:** scroll down on **Related**, or add **Installed Units** to the Account page layout. No Owner is right.

## A warning pop-up when I tick Required

A box titled **Warning: Potential Integration Impact** appears.

- **Why:** making a field required can break any outside system or code that creates records without a value for it: *Making this field required may break existing API or Apex requests that do not supply a value for this field.* In this practice org nothing does, so it is safe.
- **Fix:** click **Confirm**, then Save as usual. Click Cancel if you aren't sure.

## "Unique" or "Required" won't save, or an old unit stops me

Saving Serial Number with Required or Unique ticked fails, or a unit refuses to save later.

- **Why:** **Unique** can't be turned on while two units already share a serial number (ABC and abc count as the same when case-insensitive). **Required** is checked on every save: a unit with an empty serial number can't be saved until it has one.
- **Fix:** open the units, give each its own serial number (or delete the extra), then save the field again. Old units with empty serials are fine until you edit them.

## "duplicate value found: Serial_Number__c duplicates value on record with id: ..."

As Tom, saving a new unit with `px90-4471` stops with this message.

- **Why:** that is the Unique rule working. `px90-4471` is the same serial as U-00001's `PX90-4471`, because the rule ignores capital letters. The refused save used up a Unit Number, so the next unit may be U-00003 and not U-00002. That is normal.
- **Fix:** type a serial number no unit has, like `PX60-0388`.

## "Complete this field." on Serial Number

- **Why:** Serial Number is Required now. Salesforce refuses an empty one, and a "We hit a snag" box may stay open over the form until the next Save.
- **Fix:** type a serial number. Save again.

## "Field Name Model already exists", or the deleted field is called Model_del

You made Model again after deleting it and Salesforce complains, or Deleted Fields lists **Model_del__c**.

- **Why:** a deleted field waits **15 days** in Deleted Fields. Salesforce renames it to `Model_del__c` and a field named Model can be made again. If the name is still taken, an older deleted Model is still waiting.
- **Fix:** Object Manager, Installed Unit, **Deleted Fields**, **Erase** the old one (or **Undelete** it), or pick another Field Name. Erase can't be undone.

## "Unable to Complete the Requested Change" when I delete Warranty End

- **Why:** the formula Under Warranty uses Warranty End. *This custom field is referenced elsewhere in salesforce.com.* Salesforce won't delete a field that another field needs.
- **Fix:** click **here** to return. Delete or change the formula field first, then the date. (The video leaves both alone.)

## "Error: Field TODAY does not exist. Check spelling."

- **Why:** the formula is `Warranty_End__c >= TODAY`, without the brackets. TODAY is a function, and a function needs `()`.
- **Fix:** type `TODAY()` and click **Check Syntax** again.

## Under Warranty isn't ticked, or the unit isn't on Tom's list

- **Why:** the unit's Warranty End is in the past (Under Warranty is a comparison with today), or the list view's **NEXT 30 DAYS** starts **tomorrow**: a unit whose warranty ends today is under warranty but isn't on the list.
- **Fix:** set the unit's Warranty End three weeks from today. See the README's "A date to set yourself".

## I can't find "Warranty ending soon" in the code

- **Why:** it is a **private** list view, Tom's own, and an admin can't retrieve or deploy another user's private list view.
- **Fix:** make it by clicks as Tom (the README's card 5).

## "You cannot deploy to a required field: Installed_Unit__c.Serial_Number__c"

A deploy stops on a profile after you made Serial Number Required.

- **Why:** Salesforce doesn't allow a profile file to list a required field's access, because it is always visible and editable. This folder's profile files leave it out.
- **Fix:** delete the Serial Number block from your own profile files and deploy again.

## My Install Date value disappeared

You changed Install Date from Text to Date, and the unit's Install Date is blank.

- **Why:** that is what the warning said: *Changing to the selected datatype will cause you to lose all existing data in this field.* Salesforce can't turn "last spring, roughly" into a date, so it clears the field. It is expected, not a bug.
- **Fix:** type a real date into the unit: Edit, Install Date, pick it from the calendar or type it in your own locale's format, Save.

## There's no Change Field Type button

- **Why:** it isn't on the field's detail page. It is on the field's **Edit** page.
- **Fix:** Setup, Object Manager, Installed Unit, Fields & Relationships, click **Install Date**, click **Edit**. **Change Field Type** is at the top of that page.

## Tom can't see the new fields

Logged in as Tom, Serial Number, Install Date and the others aren't on U-00001.

- **Why:** the wizard's third step, field-level security, had **Visible** unticked for his profile (or his profile isn't in the list: a hands-on org's Tom may be Standard Platform User).
- **Fix:** log out as Tom. Open the field, **Set Field-Level Security**, tick **Visible** for his profile, Save. In a deployed org the trimmed profile files do this.

## "Field Name Install_Date already exists" (or Warranty_End, and so on)

- **Why:** the field exists already, or you deleted one with that name: a deleted field waits **15 days** in **Deleted Fields** and still holds its name. A new org from this folder has the field already, too.
- **Fix:** Object Manager, Installed Unit, **Deleted Fields**, **Erase** the old one (or **Undelete** it), or pick another Field Name. In a new org made from this folder, don't make it again by hand.

## "Invalid date" as Tom

- **Why:** Tom's locale is English (United Kingdom), so dates go **day first**: `03/12/2024` is 3 December. `12/31/2024` is not a date for him.
- **Fix:** type it day first, or pick it from the calendar.

## The date looks different as me

As Owen, U-00001's Install Date reads `12/3/2024`, not `03/12/2024`.

- **Why:** your locale is English (United States), month first. It is the same date. Each person sees dates their own way.
- **Fix:** nothing to fix. Another locale (such as English (India)) shows it day first.

## No pounds in brackets next to Purchase Price

Purchase Price reads `USD 12,000.00` as Tom, with nothing in brackets.

- **Why:** the bracket shows the **viewer's** own currency, converted. Tom's personal currency must be GBP (see "Danny's deal shows dollars" below), and multiple currencies must be on. In a hands-on org without them you see only your symbol, like $12,000.00.
- **Fix:** Setup, Users, Tom Ashworth, Edit, Currency **GBP - British Pound**, Save.

## The Currency step asks for Length and Decimal Places

- **Why:** this is the wizard in an org with multiple currencies off. (With them on, as in the video's org, it still asks for the two; the video leaves them as they are.)
- **Fix:** keep what is there. If yours is empty, **16** and **2** work. Not tested here in a hands-on org.

## I have two units, U-00001 and U-00002

- **Why:** you loaded `data/Installed_Unit__c.json` into an org that already had U-00001.
- **Fix:** nothing breaks. Delete U-00002, or ignore it. To fill in U-00001, use the README's `sf data update record` command, never the load.

## "no CustomField named Installed_Unit__c.CurrencyIsoCode found"

The first deploy in a new org stops with one failure. The note at the top of the New Custom Object form, *Permissions for this object are disabled for all profiles by default*, is the answer to the "Logged in as Tom" trap below. Type Layout, name `Installed_Unit__c-Installed Unit Layout`, problem: `In field: field - no CustomField named Installed_Unit__c.CurrencyIsoCode found` (copied).

- **Why:** the Installed Unit page layout shows the **Currency** field, and Salesforce adds that field to every object only once **multiple currencies** are on. A brand new org doesn't have them on yet, and one deploy can't turn them on and use them in the same go.
- **Fix:** deploy the settings first, then everything: `sf project deploy start --source-dir force-app/main/default/settings`, then `sf project deploy start`. The README's new-org commands already do this. In the org you already have (from `ep-02b`), currencies are on, so one deploy works.

## My first unit is called U-00000

The first record's Unit Number reads `U-00000`, not `U-00001`.

- **Why:** an Auto Number starts at the **Starting Number** you gave. The form's default is **0**. In the by-clicks path, you left it at 0. (In this folder, the object file carries `<startingNumber>1</startingNumber>`.)
- **Fix:** nothing breaks, the record is fine. To match the video, delete the unit, Setup, Object Manager, Installed Unit, Fields & Relationships, **Unit Number**, Edit, Starting Number **1**, Save, and make a new one.

## Logged in as Tom, I can't see Installed Units

Tom has Kestrel Service, the app opens on **Accounts**, and the App Launcher finds nothing for `Installed`.

- **Why:** a new custom object gives profiles **no object permissions**. System Administrator gets them automatically, which is why you can see the object. Standard User, Tom's profile, gets none, and a standard profile's object permissions can't be edited. A tab with **Default On** only means the door isn't hidden; he still has no key.
- **Fix:** give him the key with a permission set. Setup, Quick Find `permission sets`, open **Installed Unit Access**, Object Settings, Installed Units, Edit: Tab Settings **Available** and **Visible**, Object Permissions **Read, Create, Edit**, Save. Then give it to Tom: Users, Tom Ashworth, Permission Set Assignments, Edit Assignments, **Installed Unit Access**, Add, Save. Or run `sf apex run --file scripts/give-tom-access.apex`. Nobody needs to log in as Tom: from episode 10 on, the videos never do. Check without logging in: run the `UserRecordAccess` query in `admin/ep-11a/README.md` with Tom's user Id and an Installed Unit's Id (`HasReadAccess` says whether he can read it), or open the record, **Show more actions**, **Sharing Hierarchy**, **View**.

## I gave Tom the permission set, and the unit list is empty

Tom opens **Installed Units** and sees **Recently Viewed**, 0 items.

- **Why:** Recently Viewed lists only records Tom himself has opened.
- **Fix:** click the list view picker (**Recently Viewed**) and pick **All**. **U-00001** is there.

## "There is no Tom Ashworth yet"

`scripts/give-tom-access.apex` stops with `System.IllegalArgumentException: There is no Tom Ashworth yet. Run scripts/add-users.apex first (or add Tom by hand, as in episode 2).`

- **Why:** the script gives the permission set to a user named Tom Ashworth, and your org has none (or he is deactivated).
- **Fix:** run `sf apex run --file scripts/add-users.apex` first, as the README's order shows, then run the script again.

## "Already there, skipped: Tom Ashworth has Installed Unit Access"

That is not an error. The script found the assignment in place and did nothing. Running it twice is safe.

## Kestrel Service, or Installed Units, isn't in the list of items

On the app wizard's Navigation Items or User Profiles page, the name you want isn't in the Available list.

- **Why:** each list shows only the first 50 items.
- **Fix:** click in the search box above it and type the name, for example `Installed`, then click it and the right arrow. There is no Add button: the arrow moves it.

## The tab isn't in the Kestrel Service bar, or Installed Units isn't first

- **Why:** you added the items in another order, or didn't add the tab. New items land at the bottom. The first navigation item is the page the app opens on.
- **Fix:** App Manager, the row's arrow, **Edit**, **Navigation Items**. Put Installed Units at the top (the up arrow), Save.

## I can't pick Tom's profile, or Tom has a different one

In a free hands-on org, Tom's profile can be **Standard Platform User**, because that org has only 2 Salesforce licenses.

- **Fix:** at the app wizard's User Profiles step, add that profile too. The permission set works the same.

## I can't open Setup to make the permission set

You can't reach Setup to make the permission set.

- **Why:** you are still logged in as Tom, and Setup is out of reach for him.
- **Fix:** click **Log out as Tom Ashworth** at the top first.

## "Insufficient Privileges" when I click New on Installed Unit's fields

Setup, Object Manager, Installed Unit, Fields & Relationships, **New**. Instead of *Step 1. Choose the field type*, the page says (copied from the screen):

> Insufficient Privileges
> You do not have the level of access necessary to perform the operation you requested. Please contact the owner of the record or your administrator if access is necessary.

- **When:** only when the address bar shows the object's API name, `…/lightning/setup/ObjectManager/Installed_Unit__c/…`. That happens when you type, paste or bookmark that address, or open a link someone sent. Clicking your way there never does it. Open Installed Unit from the Object Manager list, from **Search Setup** at the top, or from the gear's **Edit Object** on the Installed Units tab, and the address shows a code starting with `01I` where `Installed_Unit__c` was. Then New opens the wizard.
- **Why:** this is how Salesforce behaves, not something this folder does. An Installed Unit made by clicks, as in the video, does the same. For a custom object, the New Custom Field page needs the object's ID (the `01I` code) and can't find the object from its API name. Your permissions are fine: New on **Account** works, because a standard object's address always uses its name. The same address also breaks **Set History Tracking**, **Deleted Fields** and **New** on Record Types.
- **Fix:** refreshing the page doesn't help. Click **Object Manager** at the top of Setup, type `Installed` in the Quick Find box at the top right, and click **Installed Unit**. Then click **Fields & Relationships**, then **New**. A bookmark of that page works, but only in this org: a new org gives the object a new `01I` code.

## My own time zone still says Los Angeles

You changed the company's Default Time Zone to Chicago, but your picture, Settings, Advanced User Details still says **(GMT-08:00) Pacific Standard Time (America/Los_Angeles)**.

- **Why:** the company's default is only where **new** users start. Changing it later doesn't move anyone who already exists, you included.
- **Fix:** on Advanced User Details, click **Edit**, set Time Zone to **(GMT-06:00) Central Standard Time (America/Chicago)**, Save. Or run `sf apex run --file scripts/add-users.apex`, which sets yours.

## The time zone says Daylight, not Standard

In summer the same choice reads **(GMT-05:00) Central Daylight Time (America/Chicago)**, and London reads British Summer Time. It's the same time zone: the label follows the date. What matters is the name in brackets, **America/Chicago**.

## "Duplicate Username"

Saving Tom on the New User form fails with **Duplicate Username**. Salesforce's message goes on: "The username already exists in this or another Salesforce organization. Usernames must be unique across all Salesforce organizations. To resolve, use a different username (it doesn't need to match the user's email address)."

- **Why:** a username must be unique across **every** Salesforce org in the world, not just yours. `tom.ashworth@example.com`, or the video's `tom.ashworth.4821@kestrel.example`, is taken.
- **Fix:** add a number only you would pick before the `@`, for example `tom.ashworth.73519@kestrel.example`, and save again. The users script does this for you, and tries another number if one is taken.

## There's no Salesforce Platform license in the list

The **User License** list on the New User form offers Chatter External, Chatter Free, Company Communities, Identity, **Salesforce** and Salesforce Integration, and no **Salesforce Platform**.

- **Why:** the list shows only licenses with seats left, and an Enterprise Edition scratch org has no Salesforce Platform licenses at all. The video teaches Salesforce Platform as exam knowledge only.
- **Fix:** none needed. Pick **Salesforce** for Tom and Lena.

## "Not enough Salesforce licenses"

The users script stops, and its message starts with `System.IllegalArgumentException: Not enough Salesforce licenses:`, then how many are left and how many it needs.

- **Why:** your org has 5 Salesforce licenses. You, Tom and Lena use 3. Extra users you made while practising use the rest.
- **Fix:** Setup, Users, open a practice user you don't need, Edit, untick **Active**, Save. A deactivated user frees their license. Then run the script again.

## There's no Login link next to my users

The Users list has no **Login** link next to Tom or Lena.

- **Why:** **Administrators Can Log in as Any User** is off. A new org starts with it off.
- **Fix:** Setup, Quick Find `login access`, Login Access Policies, tick **Administrators Can Log in as Any User**, Save. Or deploy this folder: `settings/Security.settings-meta.xml` turns it on. Then reload the Users list.

## Logged in as Tom, I can't see Danny's deal

As Tom, the Brookfield deals don't all show: Lakeside never does, and the pumps deal may not.

- **Why:** nothing is wrong. Deals and accounts are **Private** on purpose. This part opens three things for Tom: he joins **Brookfield Water**'s account team (he can edit the account), he is on the pumps deal's opportunity team, **Read Only** (the episode's main answer), and Brookfield Water - pumps is also shared with him by hand, **Read Only**. A deal's owner changing deletes a hand-made share by default, which is the episode's point. Brookfield Water - Lakeside plant is Diane's and is never shared with him.
- **Fix:** none needed. Don't set Opportunity to **Public Read Only** to "fix" it: that undoes the season, and deploying this folder sets it back to **Private**. Nobody logs in as Tom in the video. Check access without logging in: the deal's **Show more actions**, **Sharing Hierarchy**, **View**, or run `scripts/check-access.apex` (Tom: **EDIT** on Brookfield, **READ** on the pumps deal, none on Lakeside). If his Read on the pumps deal is gone after you changed its owner, run `scripts/share-pumps-deal-with-tom.apex` again (after `scripts/give-pumps-deal-to-diane.apex`), and run `scripts/add-pumps-deal-team.apex` if the team went with the owner change.

## Danny's deal shows dollars, with no pounds in brackets

As Tom, the deal reads **USD 50,000.00** and nothing in brackets.

- **Why:** Tom's own Currency isn't GBP, so there's nothing to convert to. The brackets show the currency of whoever is looking.
- **Fix:** log out as Tom. Setup, Users, Tom Ashworth, Edit, Currency **GBP - British Pound**, Save.

## The Default business hours still say Pacific

Business Hours lists **Default** with **(GMT-08:00) Pacific Standard Time (America/Los_Angeles)**.

- **Why:** Default is a separate record from Manchester Support Hours. Episode 2 doesn't change it, and neither does changing the company's time zone.
- **Fix:** none needed. Manchester Support Hours has its own time zone, Europe/London.

## I can't delete business hours

There's no Delete for business hours.

- **Why:** Salesforce doesn't let you delete business hours, only deactivate them.
- **Fix:** made one with the wrong name? Edit it and fix the name, or untick **Active**. Check the name before you save a new one. This is why the video tells you to check first.

## The holiday doesn't stop Manchester's clock

Spring Bank Holiday is there, but its **Business Hours** list is empty.

- **Why:** a holiday counts only for the business hours it's linked to. Not linked, not counted.
- **Fix:** open the holiday, under Business Hours click **Add/Remove**, move **Manchester Support Hours** to the selected list, Save.

## Tom and Lena got no welcome email

Nothing arrived, and nothing will.

- **Why:** their emails are made up. `example.com` is reserved for examples, so no mail reaches a real person. The users script also sends no welcome email.
- **Fix:** none needed. Nobody logs in as Tom in this episode. To see what he can open, use the record's **Sharing Hierarchy** (View), or run `scripts/check-access.apex`.

## "No matching record found" when setting the time zone

`sf data update record --sobject Organization ...` fails with:

```
Updating Record... Error
Error (DataRecordGetNoRecord): No matching record found.
```

- **Why:** the command looks for the Organization record whose name is exactly `Kestrel Industrial`, and yours has another name. You renamed the org in Company Information, or typed the name differently.
- **Fix:** check the name on Company Information and put that name between the single quotes. Or do the clicks: Company Information, Edit, Default Time Zone, Save.

## "bad value for restricted picklist field"

`sf data update record --sobject Organization ...` fails with something like:

```
Updating Record... Failed
Error (1): Time Zone: bad value for restricted picklist field: America/Chicag
```

- **Why:** the time zone's name has a typo. Salesforce accepts only its own list of names.
- **Fix:** copy the command again: the value is exactly `TimeZoneSidKey=America/Chicago`.

## "Must have at least one default business hours."

Deploying fails on `BusinessHours` (type `Settings`) with the problem `Must have at least one default business hours.`

- **Why:** you edited `settings/BusinessHours.settings-meta.xml` and removed the **Default** entry. Salesforce wants the default business hours listed in that file whenever it's deployed. We hit this ourselves while building the folder.
- **Fix:** put the Default entry back (it's in this folder on GitHub). Nothing was saved: a failed deploy changes nothing.

## "Invalid field DefaultCurrencyIsoCode for User" or "Invalid field CurrencyIsoCode for Opportunity"

The users script fails with:

```
Error (executeRuntimeFailure): Execution failed at this code:

System.SObjectException: Invalid field DefaultCurrencyIsoCode for User
```

or the deals script with `System.SObjectException: Invalid field CurrencyIsoCode for Opportunity`.

- **Why:** you ran the script before `sf project deploy start`. Those fields exist only once multiple currencies are on, and the deploy turns them on.
- **Fix:** run `sf project deploy start` (with `--ignore-conflicts` in the org you already have), then the script again. Nothing was saved by the failed run: your time zone too is as it was.

## "No account called Brookfield Water"

Running the deals script fails with:

```
Error (executeRuntimeFailure): Execution failed at this code:

System.IllegalArgumentException: No account called Brookfield Water. Load it first: sf data import tree --plan data/plan.json
```

- **Why:** the two deals belong to Brookfield Water, and your org doesn't have an account with that name. In a new org you skipped the load step, or ran the script before it.
- **Fix:** run `sf data import tree --plan data/plan.json` once, then the script again. In the org you already have, check the account's name in **Accounts**: it must be exactly **Brookfield Water**.

## "No default environment found" in the org you already have

In this folder, `sf project deploy start --ignore-conflicts` (or any other command) fails with:

```
Error (NoDefaultEnvError): No default environment found. Use -o or --target-org to specify an environment.
```

- **Why:** `--set-default` saved your `kestrel` org as the default for the folder you created it from (`ep-01` or `ep-02a`, for example), and for that folder only. This folder has no default yet.
- **Fix:** in this folder, run `sf config set target-org kestrel` once. Every command here then uses that org.

## My screen doesn't look like the video's tabs

The tabs along the top change with the **app**. The video uses an app whose name is at the **top left**, next to the grid icon. If your tabs differ, click the grid icon (the App Launcher) and pick the same app, or search for what you need, for example **Accounts**.

## Setup opened in a new tab

Clicking the gear, then **Setup**, opens Setup in a **new browser tab**. That's normal. Your first tab is still there. Close the Setup tab, or click back to the first one.

## My user is called "User User"

A new scratch org names its first user **User User**. Episode 1 renames you to **Owen Hartley** (Setup, Quick Find `Users`, Users, Edit). In a hurry, run the script: from this folder, `sf apex run --file scripts/rename-admin-user.apex`. It renames whoever runs it, so it needs no username.

## Accounts also shows "Sample Account for Entitlements"

Salesforce makes that account itself in every new org, even with sample data off. It's not yours and it's not a mistake. Leave it alone.

## The license numbers don't match the video

Episode 1's video shows **Developer Edition** and **Salesforce: 2 total, 1 used** (Setup, Company Information, User Licenses). Your org is **Enterprise Edition** from this definition file, like episode 2's video, so after episode 2 it shows **Salesforce: 5 total, 3 used**: you, Tom and Lena. Each user you add takes one more.

## The Users list has more users than Tom, Lena and me

Setup, then Users, also lists **Chatter Expert**, **Integration User** and **Security User**. Salesforce makes them itself, and none of them uses one of your Salesforce licenses. Don't deactivate them.

## "There are changes in the org that conflict with the local changes you're trying to deploy"

Deploying a folder into an org you already deployed an **earlier folder** into fails with a table whose State says `Conflict` (for example for `Kestrel_Practice`), then:

```
Error (1): There are changes in the org that conflict with the local changes you're trying to deploy.
```

- **Why:** the CLI tracks changes per folder. This folder has never seen your org, and the org already holds a `Kestrel_Practice` that another folder put there.
- **Fix:** run `sf project deploy start --ignore-conflicts`, which tells the CLI to send this folder's files anyway. In `ep-02b` that's how the fiscal year, the login policy, the business hours and the sharing reach the org you already have.
- A **fresh** scratch org made from this folder doesn't hit this.

## I have two Brookfield Water accounts

You created Brookfield Water by hand and then ran `sf data import tree --plan data/plan.json`, or you ran the import twice. Open **Accounts**, open the extra one, and delete it (the arrow next to Edit, then Delete). Load it only once.

## "command not found: sf"

You type `sf --version` and get:

```
zsh: command not found: sf
```

- **Why:** the terminal was opened before you installed the Salesforce CLI. It still has the old list of places to look for programs (the PATH), so it doesn't know `sf` yet.
- **Fix:** close that terminal and open a new one, then run `sf --version` again. It prints a version, for example `@salesforce/cli/2.158.7 darwin-arm64 node-v26.0.0`. Yours may be newer, and the `node` part may differ.
- **On Windows** you'll see a similar message (a "not recognized" error). The fix is the same: close every PowerShell window, Command Prompt and VS Code, then open them again.
- Still not found? Install the CLI one way only. Installing it with the installer **and** with npm leads to confusing path problems.
- Installed it with npm? The CLI needs **Node.js 22 or newer**. Check with `node --version`, and update Node.js first if it's older.

## The login asks for a verification code

You run `sf org login web --set-default-dev-hub --alias my-devhub`, type the username and password on Salesforce's login page, and instead of the **Allow** page it asks for a **verification code**.

- **Why:** Salesforce checks it's really you when you log in from a browser or network it hasn't seen with that user before. It sends the code by email.
- **Fix:** open the email sent to your org user's address (for a hands-on org, the same address your password-reset email went to), type the code, and verify. Then click **Allow**. The terminal says `Successfully authorized`, with your username and org ID.
- No email? Check spam, and give it a minute before asking for a new code.

## "The specified org ... is not a Dev Hub."

Creating the scratch org fails with a message that ends: `is not a Dev Hub.`

- **Why:** the org you logged in to isn't a Dev Hub. Either you haven't turned Dev Hub on (Setup, Quick Find, **Dev Hub**, turn on **Enable Dev Hub**), or you logged in to a different org.
- **Fix:** turn Dev Hub on in your hands-on org (Setup, Quick Find, **Dev Hub**, the **Enable Dev Hub** toggle), then log in again from your home folder: `sf org login web --set-default-dev-hub --alias my-devhub`.
- No **Dev Hub** in Quick Find? Then you're not in your hands-on org. Salesforce's guide says Dev Hub can't be turned on in a sandbox.
- Once Dev Hub is on, it can't be turned off (the page says so: "You can't disable this setting"). That's fine in a practice org. At work, ask first.

## "No default dev hub found"

Creating the scratch org fails with:

```
Error (NoDefaultDevHubError): No default dev hub found. Use -v or --target-dev-hub to specify an environment.
```

- **Why:** the CLI doesn't know which org is your Dev Hub. You haven't logged in with `--set-default-dev-hub`, or you did it inside a project folder, where it's saved for that one folder only.
- **Fix:** go back to your home folder and connect again: `sf org login web --set-default-dev-hub --alias my-devhub`. Then go into the episode's folder and run the create command again.

## "No file found at config/project-scratch-def.json"

Creating the scratch org fails with:

```
Error (2): Parsing --definition-file
	No file found at config/project-scratch-def.json
```

- **Why:** you're not inside the episode's folder, so there's no `config/` here. (This one fails before any org is made.)
- **Fix:** `cd` into the folder, for example `cd code-along/admin/ep-00`, then run the command again. `ls` (or `dir` on Windows) should list `config`, `force-app` and `sfdx-project.json`.

## "No default environment found"

`sf project deploy start`, `sf org assign permset` or `sf org open` fails with:

```
Error (NoDefaultEnvError): No default environment found. Use -o or --target-org to specify an environment.
```

- **Why:** you're outside the episode's folder. `--set-default` saved your scratch org as the default for **that folder only**, so everywhere else the CLI has no default org.
- **Fix:** go back into the episode's folder and run it again. Or name the org: `sf project deploy start --target-org kestrel`.
- `sf org open --target-org kestrel` works from any folder.

## "reached its active scratch org limit"

Creating the scratch org fails with a message like:

```
The signup request failed because this organization has reached its active scratch org limit
```

- **Why:** your free hands-on org, as a Dev Hub, keeps only a few scratch orgs at a time (Salesforce's guide says a maximum of three active; yours may allow more). An old org of yours is still counting.
- **Fix:** run `sf org list`, then delete one you don't need: `sf org delete scratch --target-org <alias> --no-prompt`. An org that has expired can keep counting for a while. If it still fails, wait a day: the daily allowance is a rolling 24 hours.

## "Duplicate PermissionSetAssignment"

Running `sf org assign permset --name Kestrel_Practice` a second time prints a table called **Failures** with `Duplicate PermissionSetAssignment`.

- **Why:** you already have that permission set. It isn't a problem.
- **Fix:** nothing to do. Carry on.

## "No file found at data/plan.json"

Running `sf data import tree --plan data/plan.json` fails with `No file found at data/plan.json`.

- **Why:** the folder has no records to load. `ep-00` has none. Skip that step.
- **Fix:** none needed. If a later folder does have `data/` and you still see it, you're not in that folder (see "No file found" above).

## There's no "All Accounts" list

In a brand-new scratch org, the **Accounts** tab doesn't let you choose an **All Accounts** list yet, so you can't open **Sample Account for Entitlements** from a list.

- **Fix:** search for it. Click the search box at the top, type `Sample`, press Enter, then click **Accounts** in the results. **Sample Account for Entitlements** is there. Salesforce makes it itself.
- The same works for any record: search for it by name.

## Other things that aren't errors

- **"Warning: @salesforce/cli update available"** is only a hint that a newer CLI exists. Nothing breaks.
- **"No changes to deploy"** means the org already has everything in the folder. Running `sf project deploy start` twice is safe.
- **`sf org open`** prints "Waiting to resolve the Lightning Experience-enabled custom domain..." for a few seconds before the browser opens.
- A new scratch org's first user is named **User User**, and its time zone may say Los Angeles. Both are normal.

## Behind a college or office network

If the browser login never comes back to the terminal on a college or office network, a proxy may be blocking it. Salesforce's install guide says to set the `HTTP_PROXY` and `HTTPS_PROXY` environment variables to your proxy's address. We haven't reproduced this one ourselves. Ask your network admin for the proxy address.

## Your free org: a hands-on org from Trailhead

- **Make it on Trailhead.** Sign up or log in at [trailhead.com](https://trailhead.com) (free). Open any hands-on challenge (every project is hands-on: Learn, then Projects), click the arrow next to **Launch**, and choose **Create Playground** (it may say **Create a Trailhead Playground**). It takes about 3 to 4 minutes. A Trailhead Playground is a hands-on org, and Salesforce Help says it's "actually a Developer Edition".
- **The username:** launch the org and open the **Get Your Login Credentials** tab. Write down the username shown there. No such tab? Open the App Launcher and choose **Playground Starter**, or go to Setup, Quick Find `Users`, Users, and note your username there.
- **The password:** you need one for the CLI login, and a new playground opens from Trailhead without one. On the same tab, click **Reset My Password**, open the email, click its link and set a password. Do it **before** your first `sf org login web`. (No tab? In Setup, Users, tick your name and click **Reset Password(s)**.)
- The username **looks like an email address, but it isn't your inbox**. Log in with that username, not with your Trailhead email.
- **Never change that username.** Trailhead uses it to check your work in challenges.
- Write the username and the password in a password manager, never on a sticky note. Can't find the reset email? Check spam.

## Your free org can be deleted if nobody logs in

Free orgs that nobody logs into get deleted. Salesforce Help says a Developer Edition org that hasn't been logged into for **45 days** is deleted, and a hands-on org is a Developer Edition. Salesforce emails you first, and logging in during the first 14 days after the warning brings the org back. Your Dev Hub is that free org, so log in at least once a month. If it's gone, make a new hands-on org on Trailhead and do steps two to four of the setup video again.
