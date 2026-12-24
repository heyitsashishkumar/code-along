# ep-13b · Why can't Anita see it?

The finished org for **The Accidental Admin, episode 13, part 2**. Start the episode from [`ep-13a`](../ep-13a/); this folder is what your org looks like at the end of part 2, **the end of episode 13**. The next episode starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Draft:** the episode's script is a draft for the owner's review, not approved. This folder follows the draft; a label, a name or a step may change.

> **Edition note:** like `ep-13a`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**. They are all used until this folder **deactivates Lena Vogel in your practice org** to free one for **Anita Rao**. At the end it is **5 used again**, and Lena is inactive. (At Kestrel, in the story, Lena keeps her login. Only this practice org's copy goes.)

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`), a **trusted IP range** (from `ep-08b`), and **Team Selling** and **Account Teams** (from `ep-12c`, for good). Fine in a scratch org. Never deploy this folder to a work org.

> **Made-up numbers:** Kestrel is a made-up company and so are HR's salary bands. Never type a real salary into a practice org.

## What's in this folder

**A copy of [`ep-13a`](../ep-13a/) plus two changed files, four scripts and this README and TROUBLESHOOTING.**

```
ep-13b/
  force-app/main/default/permissionsets/Salary_Bands_Read...        CHANGED: Read on Job Grades and its tab, as well as Salary Band
  force-app/main/default/layouts/Job_Grade__c-Job Grade Layout...   CHANGED: Salary Band on the page
  scripts/deactivate-lena.apex          NEW: Lena Vogel's login off, to free a Salesforce license
  scripts/add-anita.apex                NEW: Anita Rao, Minimum Access - Salesforce, no role
  scripts/give-anita-salary-bands.apex  NEW: Anita gets the permission set Salary Bands Read
  scripts/check-three-locks.apex        NEW: object, record, field for four people (it only reads)
  force-app/ (the rest), data/, config/, other scripts   as in ep-13a
  README.md  TROUBLESHOOTING.md         NEW: what part 2 changed and its click cards
```

## What changed in EP 13b

- **Lena Vogel is deactivated** (this practice org only). **Salesforce licenses: 5 used of 5**, as before: Anita holds Lena's seat.
- **Anita Rao** is a new user: **Minimum Access - Salesforce** profile, **no role**, alias `arao`, email `anita.rao@example.com` (made up), a username like `anita.rao.<a number>@kestrel.example` (unique across all of Salesforce, made up by the script). **No password was set and no email was sent.** She has the permission set **Salary Bands Read**. Nobody logs in as her.
- **Salary Bands Read** now gives **Salary Band: Read Access** (no Edit Access), **Read** on **Job Grades**, and the **Job Grades** tab **Available and Visible**. Never Edit, Create or Delete.
- **Job Grade Layout** now has **Salary Band** in **Information**. Its **Field Properties** (Read-Only, Required) are left empty.
- **From `ep-13a`, unchanged:** Job Grade's **All** list view (it shows the **Salary Band** column, so Anita's page and the list fill in together) and the **Job Grades** tab on the **Kestrel Service** and **Sales** apps.
- **Job Grade's sharing model is unchanged**: **Public Read/Write** inside, **Private** outside.
- **What the video's test leaves** (`scripts/check-three-locks.apex`, below): **Anita** opens a job grade (object, record and field Salary Band: read, not edit); **Diane** is stopped by the **object** (she has no permission on Job Grades); **Tom** is stopped by the **record** (he can open deals but not Lakeside's); **Danny** is stopped by the **field** (he opens the pumps deal, but Max Discount is hidden from his profile).
- **REQ-005** (Hide salary bands) is **done** in the story's board. The org has no record of the board: nothing in this folder stands for it.
- **Not changed:** every org-wide default, role, group, queue, team, share and sharing rule, every other user, every other permission set, **System Administrator**, Max Discount's field-level security, Installed Value, the four job grades.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-13a` (`copy ep-13a to ep-13b`), then everything above. Open the pull request or the second commit on GitHub to see only what part 2 added. On your own computer: `git diff --no-index admin/ep-13a admin/ep-13b`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-13a`](../ep-13a/README.md#by-clicks-no-code-nothing-to-deploy)? Then do these two cards. Open Setup from the gear at the top right. **Never open your own user's page, never untick anything on System Administrator, and never click a Login link.** The video's two Try it now cards are the same steps.

1. **Make Anita's login, read her View Summary, and give her set Read on Job Grades.**
   - **Deactivate only Lena, never your own user.** Setup, **Users**, **Edit** next to **Vogel, Lena**, untick **Active**, **OK** in the small dialog, **Save**, then **Save** on the **User Deactivation** page. **Leave "Generate new password and notify user immediately" unticked** (the video checks it every time). **Setup, Company Information, User Licenses** now says Salesforce 5 · 4 · 1.
   - **Users**, **New User**: **First Name** `Anita`, **Last Name** `Rao`, **Email** `anita.rao@example.com`. **Username:** `anita.rao.<any number>@kestrel.example` (**it must be unique in all of Salesforce**: if it says Duplicate Username, add another number). **User License:** **Salesforce** (it starts on another one). **Profile:** **Minimum Access - Salesforce**. **Role:** none. **Untick "Generate new password and notify user immediately"** (it starts ticked). **Save**.
   - Her user page, **Permission Set Assignments**, **Edit Assignments**, **Salary Bands Read**, **Add**, **Save**.
   - **View Summary** (the button on her user page), **Object Permissions**: **no Job Grade row**. Her key opens the field, but not the door.
   - **Setup**, **Permission Sets**, the letter **S**, **Salary Bands Read**, **Object Settings**, **Job Grades**, **Edit**: tick **Read** under **Object Permissions**, and **Available** and **Visible** under **Tab Settings** (**Available** ticks itself), **Save**. Then **View Summary** again: **Job Grade** is there, **Read** ticked. (Never **Edit Access**, never **View All Fields**.)
2. **Put Salary Band on the page, then look at Field Accessibility.**
   - **Object Manager**, **Job Grade**, **Page Layouts**, **Job Grade Layout**: drag **Salary Band** into **Information**, **Save**. It can take some minutes (Help says up to an hour) to show for others.
   - Open **Job Grade Layout** again, hover **Salary Band**, click the wrench: **Field Properties** shows **Read-Only** and **Required**, both empty. Look, then **Cancel**, and **Cancel** the editor.
   - **Fields & Relationships**, **Salary Band**, **View Field Accessibility**, **Field:** pick **Salary Band**: one column, **Field Access**. Hover the **Minimum Access - Salesforce** cell: `Field is hidden because of Field Security`. That page shows **profiles only**, never permission sets, so it says hidden for Anita's profile while her set gives her the field.
   - Optional: once Salary Band shows on a grade's page, **App Launcher**, **Job Grades**, your grade, **Edit**, type a band, **Save**. It fills part 1's empty column, if you made your own grade by clicks.

*The click paths in this README follow the script's draft and a click walk by the script's authors in a one-day org. Nothing was clicked in a Trailhead Playground.*

### A Trailhead hands-on org does differently

**Not walked in a Trailhead Playground.** What the channel's Playground showed when it was only looked at (not clicked in), and what follows from it:

- **No Lena.** Skip the deactivation. A hands-on org has **2 Salesforce licenses** (and **3 Salesforce Platform**), so Anita can take a free **Salesforce** license, unless episode 11's optional extra user took the second one. Look at **Setup, Company Information, User Licenses**. **If none is free, skip the user steps and watch them.**
- **Minimum Access - Salesforce** is among its profiles. **Salary Bands Read** is the permission set you made in part 1 (or make it now: Salary Band, Read Access only).
- **Card 2 works there too**, on the Job Grades you made in part 1, with its one layout, **Job Grade Layout**.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder and run the steps below (they are `ep-13a`'s, plus three lines at the end).
- **The org you already have** (your `kestrel` org at the end of `ep-13a`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash


cd code-along/admin/ep-13b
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
sf apex run --file scripts/deactivate-lena.apex
sf apex run --file scripts/add-anita.apex
sf apex run --file scripts/give-anita-salary-bands.apex
sf org open
```

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-13b`.) Every line down to `add-job-grades` is `ep-13a`'s list ([its README](../ep-13a/README.md#deploy-it)); the deploy now also brings the changed permission set and layout. **The last three are new, and their order matters:** Lena goes first, to free the license, then Anita takes it, then she gets her set. Each script says `Already there, skipped` if you run it again.

If `give-danny-contract-reps` says `Outdated`, wait a few seconds and run it again.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 13, part 1 (`ep-13a`). From **this** folder:

```bash
cd code-along/admin/ep-13b
sf config set target-org kestrel
sf apex run --file scripts/deactivate-lena.apex
sf apex run --file scripts/add-anita.apex
sf project deploy start --ignore-conflicts
sf apex run --file scripts/give-anita-salary-bands.apex
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **The order matters.** Lena is deactivated before Anita is made (all 5 licenses are used until she goes: a new user fails with `License Limit Exceeded - Salesforce`), and the deploy comes before Anita's set (the set needs the new object permission first).
- **The deploy overwrites** the permission set Salary Bands Read and Job Grade Layout with this folder's versions. **Done the cards by clicks already?** Then the scripts say `Already there, skipped` and the deploy says `Succeeded`.
- **Not on `ep-13a` yet** (your org is at the end of `ep-12c`)? Do `ep-13a`'s existing-org steps first.
- **Never run an older folder's `add-users.apex` after this one expecting Lena back**: it skips any user that already exists, so it won't. To bring her back, tick **Active** on her user page (it needs a free license, so Anita would have to go).

### What a deploy can't do

- **Deactivating or adding a user by metadata.** Users aren't metadata. Two scripts do it, and in the video each is a form. Lena is deactivated, never deleted: a user can't be deleted.
- **A password or a login for Anita.** The script sets none and sends no email. Nobody logs in as her; her access is read with `scripts/check-three-locks.apex`.
- **How long a layout change takes to reach someone.** Salesforce Help says up to an hour. A deploy can't speed it up.
- **A hands-on org's licenses.** A deploy can't give a Trailhead org more Salesforce licenses, and this folder can't be deployed there.

## What you should see

- **Setup, Users:** **Lena Vogel** inactive; **Anita Rao**, **Minimum Access - Salesforce**, no role, active. **Company Information, User Licenses:** Salesforce **5 · 5**.
- **Anita, Permission Set Assignments:** **Salary Bands Read**. **View Summary** (it can take a minute to be right): **Object Permissions** has a **Job Grade** row, **Read** ticked; **Field Permissions**, **Job Grade**, **Salary Band**: **Read Access** ticked, **Edit Access** not, **Access Granted By**: **Salary Bands Read**.
- **Salary Bands Read, Object Settings, Job Grades:** **Read** only under **Object Permissions**; **Salary Band: Read Access** only; the **Job Grades** tab **Available and Visible**.
- **Job Grade Layout:** **Salary Band** in **Information**; **Field Properties** empty.
- **Who can open what** (`sf apex run --file scripts/check-three-locks.apex`): **Anita**: object open, the job grade open (read), Salary Band open (read only). **Diane**: object **SHUT**. **Tom**: object open, **Lakeside plant** **SHUT** at the record. **Danny**: the object and the pumps deal open, **Max Discount** **SHUT**.
- **Everything else as `ep-13a`.**

> **Tested:** 24 Dec 2026, Salesforce CLI 2.138.6, one-day Enterprise scratch orgs on a Dev Hub, CLI only (nobody logged in as anyone; nothing was opened in a browser). **A new org** followed the new-org path to the end. **An org built new from `ep-13a`** took this folder's existing-org path (the two user scripts, one deploy, then the set's script); a second run of each of the three scripts said `Already there, skipped`. Before the user scripts all 5 Salesforce licenses were used; after them Lena was inactive and Salesforce read 5 of 5 again. The two orgs were read back by SOQL and gave **identical answers**: the users (Lena inactive; Anita active on Minimum Access - Salesforce, no role, an example.com email), `PermissionSetAssignment` (Salary Bands Read: Anita only), the set's `ObjectPermissions` (Job Grade: Read only), `FieldPermissions` (Salary Band: Read, not Edit) and tab setting (Job Grades: Visible), Max Discount's and Salary Band's `FieldPermissions` on the profiles (as `ep-13a`), the four job grades, and the Job Grade object's sharing model by a metadata retrieve (ReadWrite inside, Private outside). `scripts/check-three-locks.apex` (Salesforce's own checks: UserEntityAccess, UserRecordAccess, UserFieldAccess) read the same lines in both: **Anita** object open, a job grade open (read), Salary Band open (read only); **Diane** object SHUT; **Tom** the object open and Lakeside plant SHUT; **Danny** the object and the pumps deal open (read and edit) and Max Discount SHUT. `scripts/check-field-access.apex` and `scripts/check-access.apex` read as in `ep-13a` and `ep-12c`, except Lena: she is inactive now, so each prints `not active in this org, skipped` for her. **Not tested:** the Setup clicks (deactivation dialog, New User, Edit Assignments, the layout editor, Field Properties, Field Accessibility) by browser, a login as anyone (so Anita's own page was never opened), how long a layout change takes to reach her, a deploy over clicks you had already done, and a Trailhead hands-on org (a Playground).
>
> **Re-tested 24 Dec 2026 after review:** the existing-org path ran on top of a fresh `ep-13a` org (see `ep-13a`'s re-test); Job Grade's All list and the two app tabs came from `ep-13a`'s files and read back by SOQL and retrieve.
