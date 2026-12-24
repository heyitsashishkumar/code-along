# ep-13a · Nobody outside HR

The finished org for **The Accidental Admin, episode 13, part 1**. Start the episode from [`ep-12c`](../ep-12c/); this folder is what your org looks like at the end of part 1. Part 2 (`ep-13b`) starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Draft:** the episode's script is a draft for the owner's review, not approved. This folder follows the draft; a label, a name or a step may change.

> **Edition note:** like `ep-12c`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, all 5 used (you, Tom, Lena, Danny and Diane). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`), a **trusted IP range** (from `ep-08b`), and **Team Selling** and **Account Teams** (from `ep-12c`, for good). Fine in a scratch org. Never deploy this folder to a work org.

> **Made-up numbers:** Kestrel is a made-up company and so are HR's salary bands. They are fake. Never type a real salary into a practice org.

## What's in this folder

**A copy of [`ep-12c`](../ep-12c/) plus one field on deals, one custom object with its tab, layout, All list and one field, the tab in two apps, one permission set, seven profile files, a changed layout, three scripts and this README and TROUBLESHOOTING.**

```
ep-13a/
  force-app/main/default/objects/Opportunity/fields/Max_Discount__c...   NEW: Max Discount (Percent) on deals
  force-app/main/default/layouts/Opportunity-Opportunity Layout...       CHANGED: Max Discount on the page again
  force-app/main/default/objects/Job_Grade__c/                           NEW: Job Grade (the object) and its Salary Band field
  force-app/main/default/tabs/Job_Grade__c...                            NEW: the Job Grades tab
  force-app/main/default/layouts/Job_Grade__c-Job Grade Layout...        NEW: the page, without Salary Band
  force-app/main/default/objects/Job_Grade__c/listViews/All...           NEW: the All list, with Salary Band as a column
  force-app/main/default/applications/                                   CHANGED: Kestrel Service and Sales get the Job Grades tab
  force-app/main/default/permissionsets/Salary_Bands_Read...             NEW: Salary Band, read only, and no more
  force-app/main/default/profiles/                                       CHANGED: Admin, Standard, Kestrel Sales Rep, Kestrel Inside Sales
                                                                         NEW: Contract Manager, Marketing User, Solution Manager (field permissions only)
  scripts/set-max-discount.apex     NEW: the pumps deal's Max Discount, 30 percent
  scripts/add-job-grades.apex       NEW: HR's four job grades and their made-up bands
  scripts/check-field-access.apex   NEW: who can read and edit the two fields (it only reads)
  force-app/ (the rest), data/, config/, other scripts   as in ep-12c
  README.md  TROUBLESHOOTING.md     NEW: what part 1 changed and its click cards
```

## What changed in EP 13a

- **Max Discount** is a new **Percent** field on **Opportunity** (a deal): the most a deal may be discounted. Its **field-level security**: **Visible** (read and edit) on **System Administrator**, **Standard User**, **Contract Manager**, **Marketing User** and **Solution Manager**, and **hidden** on **Kestrel Sales Rep** and **Kestrel Inside Sales**. (By clicks, step three's defaults would also leave it Visible on other profiles, among them **Minimum Access - Salesforce**, the profile Anita gets in part 2; this folder leaves them hidden, which changes nobody's access here because those profiles give no Opportunity access.) No permission set gives it. The field is on **Opportunity Layout**. **The pumps deal** (Diane's) reads **30%**.
- **Job Grade** is a new custom object (**Job Grade**, **Job Grades**, record name **Job Grade Name**) with a **Job Grades** tab (on the **Kestrel Service** and **Sales** apps), an **All** list view that shows **Salary Band**, and **Job Grade Layout**. Its **sharing model** is **Public Read/Write** for people inside the company and **Private** for outside users, which is what the clicks give. Its object permissions go to **System Administrator** (full access); Salesforce also gives a new object to **Service Cloud** (full access) and **Analytics Cloud Integration User** (Read, View All), and **Standard User** and both Kestrel profiles get **none**.
- **Salary Band** is a **Text (40)** field on Job Grade. **Visible only on System Administrator**: every other profile in this folder is unticked. It is on **no page layout**. Hiding a field from a page and hiding it from people are different things, and the episode shows both.
- **Four job grades** with **made-up** bands: **Field Engineer, Manchester** (GBP 36,000-44,000), **Field Service Lead, Manchester** (GBP 46,000-55,000), **Account Executive, Chicago** (USD 58,000-72,000) and **Senior Account Executive, Chicago** (USD 92,000-118,000).
- **Salary Bands Read** is a new **permission set** with **Salary Band: Read Access, no Edit Access**, and **no object permission** on Job Grades. **It is assigned to nobody.** (A field permission opens nothing without its object; part 2 uses that.)
- **Not changed:** every org-wide default, role, group, queue, team, share and sharing rule, every user (Lena is still active; Anita has no login yet), Installed Value and every other field permission, **System Administrator** (except for the two new fields and the new object, which it needs).

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-12c` (`copy ep-12c to ep-13a`), then everything above. Open the pull request or the second commit on GitHub to see only what part 1 added. On your own computer: `git diff --no-index admin/ep-12c admin/ep-13a`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-12c`](../ep-12c/README.md#by-clicks-no-code-nothing-to-deploy)? Then do these two cards. Open Setup from the gear at the top right. **Never open your own user's page, never untick anything on System Administrator, and never click a Login link.** The video's two Try it now cards are the same steps.

1. **Max Discount: take it off the page first (a page layout only arranges the record page), then hide it with field-level security.**
   - Setup, **Object Manager**, **Opportunity**, **Fields & Relationships**, **New**, **Percent**, **Next**. **Field Label:** `Max Discount`. **Next**. Leave the length (18) and the decimal places (0). **Next** (step 3, field-level security): leave it at its defaults, **Visible** ticked on almost every profile. **Next**. Leave **Opportunity Layout** ticked. **Save**.
   - Open the pumps deal (**App Launcher**, **Opportunities**, the list view picker, **All Opportunities**, **Brookfield Water - pumps**, **Edit**), type `30` in **Max Discount**, **Save**. The new field can take a few minutes (the video measured about 7) to show on a page; reload.
   - **Object Manager**, **Opportunity**, **Page Layouts**, **Opportunity Layout**: drag **Max Discount** off the page onto the palette, **Save**. Then **Fields & Relationships**, **Max Discount**, **Set Field-Level Security**: it is still **Visible** for **Kestrel Sales Rep** and **Kestrel Inside Sales**. **Cancel**. The page layout changed nothing about who can see the field.
   - Same page (**Set Field-Level Security**): untick **Visible** for **Kestrel Sales Rep** and **Kestrel Inside Sales**, **Save**. Now it is hidden for them everywhere, not just on a page.
   - **Opportunity Layout**: drag **Max Discount** back into **Opportunity Information**, **Save** (the video puts it back for Diane).
2. **Job Grades and Salary Band: off on the profiles, on in a permission set.**
   - **Object Manager**, **Create**, **Custom Object**. **Label** `Job Grade`, **Plural Label** `Job Grades`, **Record Name** `Job Grade Name` (Text). Tick **Launch New Custom Tab Wizard after saving this custom object** (it starts unticked). **Save**. Pick any **Tab Style** (it opens in a small window), **Next**, **Next**, **Save**.
   - **Fields & Relationships**, **New**, **Text**, **Next**. **Field Label:** `Salary Band`, **Length:** `40`. **Next**. At step 3 every profile starts **Visible**: click the box in the header row to untick them all, then tick **System Administrator** again (**never leave it unticked**). **Next**. Untick **Job Grade Layout** (step 4), **Save**.
   - **App Launcher**, **Job Grades**, **New**: one grade is enough, for example **Field Engineer, Manchester**. **Save**. **Salary Band stays empty**, because a field on no page layout can't be typed into here. (The scripts fill all four bands, below.)
   - **Job Grades**, the list view picker, **All**, the list's gear, **Select Fields to Display**, **Salary Band**, **Move selection to Visible Fields** (the right arrow), **Save**. The column is there, empty for now.
   - **Setup**, **Permission Sets**, **New**: **Label** `Salary Bands Read` (leave **License** on `--None--`), **Save**. **Object Settings**, **Job Grades**, **Edit**. Under **Field Permissions** tick **Read Access** for **Salary Band** (**not** Edit Access), **Save**. **Don't tick anything under Object Permissions.** **Manage Assignments** says `No assignments defined.` and stays that way.

*The click paths in this README follow the script's draft and a click walk by the script's authors in a one-day org (the walk and the field-level security results are described in Tested). Nothing was clicked in a Trailhead Playground.*

### A Trailhead hands-on org does differently

**Not walked in a Trailhead Playground.** What the channel's Playground showed when it was only looked at (not clicked in), and what follows from it:

- **No Kestrel profiles, users or deals.** A hands-on org has **Custom: Sales Profile**, **Custom: Marketing Profile**, **Custom: Support Profile**, **Read Only** and **Standard User**. In card 1, untick **Visible** for **Custom: Sales Profile** (and use any deal you have, or make one) instead of the two Kestrel profiles. A standard profile's field permissions can be edited there too (Salesforce Help, "Standard Profiles").
- **You may have more than one Opportunity layout.** Take the layout your own profile uses (the **Page Layouts** list shows them).
- **Card 2 works on its own**: it needs nothing from card 1. You only have your own user and the standard profiles, so **Salary Bands Read** is simply your first permission set; leave it assigned to nobody.
- **Your Salary Band column stays empty**, as above.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder and run the steps below (they are `ep-12c`'s, plus two lines at the end).
- **The org you already have** (your `kestrel` org at the end of `ep-12c`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash

cd code-along/admin/ep-13a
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
sf apex run --file scripts/give-pumps-deal-to-diane.apex
sf apex run --file scripts/add-pumps-deal-team.apex
sf apex run --file scripts/share-pumps-deal-with-tom.apex
sf apex run --file scripts/add-tom-to-brookfield-team.apex
sf apex run --file scripts/set-max-discount.apex
sf apex run --file scripts/add-job-grades.apex
sf org open
```

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-13a`.) Every line down to `add-pumps-deal-team`, `share-pumps-deal-with-tom` and `add-tom-to-brookfield-team` is `ep-12c`'s list ([its README](../ep-12c/README.md#deploy-it)); the deploy now also brings the field, the object, the tab, the layouts, the permission set and the profiles' field permissions. **The last two are new:** the field must exist before a deal can say `30`, and the object before a grade can be added. Each script says `Already there, skipped` if you run it again.

If `give-danny-contract-reps` says `Outdated`, wait a few seconds and run it again.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 12, part 3 (`ep-12c`). From **this** folder:

```bash
cd code-along/admin/ep-13a
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
sf apex run --file scripts/set-max-discount.apex
sf apex run --file scripts/add-job-grades.apex
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **One deploy, with `--ignore-conflicts`** (each folder is its own project). It adds the field, the object, the tab, the layouts, the permission set and the field permissions on seven profiles. **A field made by metadata with no field permission is hidden from everyone, you too**, so this folder ships the field permissions with the fields. If you deployed your own copy of the fields without them, see TROUBLESHOOTING.
- **The two scripts, in this order.** The deal first (it finds it by name), then the four job grades (each by name; a grade that exists keeps its band, and an empty band is filled).
- **Done the cards by clicks already?** Then the deploy says `Succeeded` and **overwrites** what the clicks made: the Opportunity Layout, Job Grade Layout, the profiles' field permissions on the seven profiles, and the permission set. The two scripts say `Already there, skipped` for a deal at 30 and for a grade that already has its band. **If you made Salary Band or Max Discount with a different name or API name, you now have two fields:** delete yours first.
- **Not on `ep-12c` yet** (your org is at the end of `ep-12b`)? Do `ep-12c`'s existing-org steps first.

### What a deploy can't do

- **The wizard's choices on screen.** In the video Owen picks step three's boxes, the layout and the tab style by clicks. A deploy sets the same results from files, so the files hold what the clicks end with: no step to repeat.
- **Records.** The pumps deal's **30%** and the four job grades are records, so two scripts make them. A deploy doesn't touch records.
- **Waiting for a page.** A new field can take a few minutes to show on a record page for the admin (Help says up to about 15 minutes; the video measured about 7). A deploy can't speed it up; reload.
- **Typing a band by clicks.** Salary Band is on no layout, so its list cell is locked. The script loads the bands.
- **Watching another user.** Whether Danny sees Max Discount is read by `scripts/check-field-access.apex` (Salesforce's own field check), never by logging in as him.
- **A hands-on org's profiles.** This folder can't be deployed there; use the clicks above.

## What you should see

- **Setup, Object Manager, Opportunity, Fields & Relationships:** **Max Discount** (Percent). **Set Field-Level Security** on it: **Visible** on **System Administrator**, **Standard User**, **Contract Manager**, **Marketing User**, **Solution Manager**; **not** Visible on **Kestrel Sales Rep** and **Kestrel Inside Sales**. **Brookfield Water - pumps:** **Max Discount 30%**, on the page.
- **Setup, Object Manager, Job Grade, Fields & Relationships:** **Salary Band** (Text, 40). **Set Field-Level Security**: **Visible** on **System Administrator** only. **Job Grade Layout:** **Job Grade Name** and **Owner**, no Salary Band.
- **Setup, Sharing Settings, Organization-Wide Defaults:** **Job Grade**: **Public Read/Write** (internal), **Private** (external).
- **App Launcher, Job Grades**, list view **All**: four grades with their made-up bands in the **Salary Band** column (the folder ships the list with that column; by clicks you add it from the list's gear, **Select Fields to Display**).
- **Setup, Permission Sets, Salary Bands Read:** **Object Settings**, **Job Grades**: **Field Permissions**, **Salary Band**, **Read Access** only. **Manage Assignments:** `No assignments defined.`
- **Who can read the fields** (`sf apex run --file scripts/check-field-access.apex`): **you** READ+EDIT on both fields; **Danny** hidden on Max Discount; **Diane**, **Tom** and **Lena** READ+EDIT on Max Discount (the check is about the field, not about which deals they can open). Salary Band reads **hidden** for everyone but you, for two reasons at once: no field permission and no object permission on Job Grades.
- **Everything else as `ep-12c`.** Salesforce 5 · 5 · 0.

> **Tested:** 24 Dec 2026, Salesforce CLI 2.138.6, one-day Enterprise scratch orgs on a Dev Hub, CLI only (nobody logged in as anyone; nothing was opened in a browser). **A new org** followed the new-org path to the end. **An org built new from `ep-12c`** took this folder's existing-org path (one deploy, then the two scripts); a second deploy said `No changes to deploy`, and a second run of each script said `Already there, skipped`. The two orgs were read back by SOQL and gave **identical answers**: `FieldPermissions` on Max Discount (System Administrator, Standard User, Solution Manager, Marketing User and Contract Manager read and edit; no row for Kestrel Sales Rep or Kestrel Inside Sales), on Salary Band (System Administrator read and edit, and the permission set Salary Bands Read, read only); `ObjectPermissions` on Job Grade (System Administrator full access, plus the two profiles Salesforce gives a new object to, Service Cloud and Analytics Cloud Integration User; none for Standard User, Kestrel Sales Rep, Kestrel Inside Sales or any permission set); `PermissionSetAssignment` for Salary Bands Read (none); the four job grades with their bands; the pumps deal (Diane's) at 30; Lena, Danny, Diane, Tom and you active, Salesforce licenses 5 · 5; and the Job Grade object's sharing model by a metadata retrieve (`sharingModel` ReadWrite, `externalSharingModel` Private: Public Read/Write and Private). `scripts/check-field-access.apex` (Salesforce's own field check, UserFieldAccess) read: you READ+EDIT on both fields; Danny hidden on both; Diane, Tom and Lena READ+EDIT on Max Discount and hidden on Salary Band. `scripts/check-access.apex` (episode 12's record check) gave the same lines in both orgs. **Not tested:** the Setup clicks by browser, a login as anyone (so Danny's own report was never opened), how long a new field takes to show on a page, the profiles a new field's wizard ticks (the folder ticks the five profiles above on purpose; the wizard ticks 13 of the 15 standard profiles on Opportunity), a deploy over clicks you had already done, and a Trailhead hands-on org (a Playground).

>
> **Re-tested 24 Dec 2026 after review:** a new one-day org took the new-org path again (30 steps, all exit 0); `ListView` by SOQL shows Job Grade's **All**, a retrieve shows the Job Grades tab in **Kestrel Service** and **Sales**, and the four bands read back.
