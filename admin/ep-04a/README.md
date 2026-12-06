# ep-04a · Fifteen ways to store a date

The finished org for **The Accidental Admin, episode 4, part 1**. Start the episode from [`ep-03`](../ep-03/); this folder is what your org looks like at the end of part 1. Part 2 starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Edition note:** like `ep-03`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, 3 used (you, Tom and Lena). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`), which can never be switched off. That's fine in a scratch org. Never deploy this folder to a work org.

> **Why a new org needs two deploys:** the Installed Unit page layout shows the **Currency** field, and that field exists only once multiple currencies are on. A new org gets currencies from `settings/`, so deploy `settings/` first, then everything. One deploy would stop on the layout with `no CustomField named Installed_Unit__c.CurrencyIsoCode found`. The commands below do it in that order. The org you already have (from `ep-03`) has currencies on, so it needs one deploy.

## What's in this folder

Everything from `ep-03`, plus the five new fields (marked NEW):

```
ep-04a/
  force-app/main/default/
    objects/Installed_Unit__c/fields/   NEW: Install_Date__c, Warranty_End__c, Serial_Number__c, Purchase_Price__c, Extended_Warranty__c
    layouts/Installed_Unit__c-Installed Unit Layout.layout-meta.xml   CHANGED: the five fields added
    profiles/Admin.profile-meta.xml     CHANGED (trimmed): field access for the five fields
    profiles/Standard.profile-meta.xml  CHANGED (trimmed): field access for the five fields
    everything else                     as in ep-03
  data/Installed_Unit__c.json           CHANGED: U-00001 with its serial number, dates and price
  data/plan-installed-unit.json         REMOVED: the org you already have updates U-00001 instead (see below)
  README.md  TROUBLESHOOTING.md
```

## What changed in EP 4a

Every field is made in Setup, Object Manager, **Installed Unit**, **Fields & Relationships**, **New**. They are in `objects/Installed_Unit__c/fields/`.

- **Install Date** (`Install_Date__c`, **Date**). In the video it starts as a **Text(255)** field, so Owen can type "last spring, roughly" into it. Then Owen opens the field, **Edit**, **Change Field Type**, picks **Date** and clicks **OK** on the warning (it says the field's existing data will be lost): the value disappears, on purpose. This folder has the end result, a Date field.
- **Warranty End** (`Warranty_End__c`, **Date**).
- **Serial Number** (`Serial_Number__c`, **Text**, Length **20**; Required, Unique and External ID left off).
- **Purchase Price** (`Purchase_Price__c`, **Currency**, Length **18**, Decimal Places **0**, as the wizard leaves it).
- **Extended Warranty** (`Extended_Warranty__c`, **Checkbox**, Default Value **Unchecked**).
- **Field access and layout.** The wizard's step 3 made each field **Visible** for every profile, and step 4 put it on the **Installed Unit Layout** (the first section, left column, in the order above). A deploy grants no field access by itself, so the two trimmed profile files carry **read and edit** access to the five fields, and the layout file has them.
- **U-00001, filled in by Tom** (as the video does it): Serial Number **PX90-4471**, Install Date **3 Dec 2024**, Warranty End **3 Dec 2027**, Purchase Price **12,000** (USD), Extended Warranty unticked. It is data, so it is in `data/Installed_Unit__c.json`.
- **Not changed:** the object, its tab, the Kestrel Service app, the permission sets (`Installed_Unit_Access` and `Kestrel_Practice` carry no field permissions), currencies, time zones, Tom and Lena.

The profile files are **trimmed on purpose**, as in `ep-03`: a full profile is thousands of lines of every permission in the org, and deploying all of it back into a new org would overwrite things this episode never touched.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-03` (`copy ep-03 to ep-04a`), then the episode's changes. Open the pull request or the second commit on GitHub: its page shows exactly what episode 4a added, green lines added.

To compare on your own computer: `git diff --no-index admin/ep-03 admin/ep-04a`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-03`](../ep-03/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 4a's four "Try it now" cards, in order. Open Setup from the gear at the top right. Reach Installed Unit by clicking **Setup**, **Object Manager**, then typing `Installed` in the Quick Find at the top right and clicking **Installed Unit**; don't type or paste the page's address (see TROUBLESHOOTING, "Insufficient Privileges").

1. **Make Install Date a Text field, on purpose.** **Fields & Relationships**, **New**, **Text**, **Next**. Field Label **Install Date**, Length **255**, **Next**. Field-level security: **Standard User** is **Visible**, **Next**. Add to layout: **Installed Unit Layout** ticked, **Save**. Then App Launcher (nine dots), `Kestrel`, **Kestrel Service**, open **U-00001**, **Edit**, type anything into Install Date (like `ask Gary`), **Save**. (Yes, on purpose: the next card fixes it.)
2. **Change Install Date to a Date field, then add Warranty End.** **Fields & Relationships**, click **Install Date**, **Edit**, **Change Field Type**, pick **Date**. A warning says the existing data will be lost: click **OK**. **Next**, **Next**, **Save**. Then **New**, **Date**, **Next**, Field Label **Warranty End**, **Next**, **Next**, **Save**.
3. **Add Serial Number, Purchase Price and Extended Warranty.** **New**, three times. Each time: pick the type, **Next**, fill in, **Next**, **Next**, **Save**. **Text**, Field Label **Serial Number**, Length **20**. **Currency**, Field Label **Purchase Price**. With multiple currencies on, leave Length and Decimal Places as they are. Without them (a hands-on org), the boxes start at **18** and **0**: type **16** and **2** to see **$12,000.00**. **Checkbox**, Field Label **Extended Warranty**, Default Value **Unchecked**.
4. **Log in as Tom and fill in U-00001. Then look at it as yourself.** Quick Find `users`, **Users**, **Login** next to **Ashworth, Tom**. App Launcher, `Kestrel`, **Kestrel Service**, **Installed Units**, the list view picker (**Recently Viewed**), **All**, **U-00001**, **Edit**. Serial Number `PX90-4471`, Install Date `03/12/2024`, Warranty End `03/12/2027` (day first: Tom's way), Purchase Price `12000`, **Save**. Click **Log out as Tom Ashworth**, then open U-00001 yourself.

   *You should see:* as Tom, Install Date **03/12/2024** and Purchase Price **USD 12,000.00 (GBP 9,480.00)**. As yourself with an English (United States) locale: **12/3/2024** and **USD 12,000.00** with no bracket (another locale shows the date its own way).

**What a hands-on org does differently**

- **Every click works there.** Without multiple currencies (episode 2, part 1), Purchase Price shows your org's currency symbol, like **$12,000.00**: no currency code and no brackets. Checked on 6 Dec 2026: the Currency step starts at 18 and 0, and left there the price shows without cents (**₹12,000** in an org set to India); with Decimal Places **2** it shows cents, like **$12,000.00** in a US-dollar org.
- **The Currency step.** Without multiple currencies the wizard's Currency step starts at Length **18** and Decimal Places **0**. Type **16** and **2** to see cents. With multiple currencies on, a note says decimal places are set per currency instead, so leave both boxes (the video's org does).
- **Licenses.** Tom's profile may be **Standard Platform User**. Step 3's Visible box is ticked by default for it too.
- **Permanent things.** A field can be deleted later (it waits 15 days in Deleted Fields); multiple currencies can't be switched off.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder, then deploy in two steps, assign, load, run the four scripts and set the time zone, as below.
- **The org you already have** (your `kestrel` org from `ep-03`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-04a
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
sf org open
```

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-04a`.) In order:

1. **Create** the org.
2. **Deploy the settings first**: multiple currencies with GBP and EUR, the fiscal year, the login policy, the business hours and the holiday.
3. **Deploy everything**: the five new fields, the layout with them on it, the two profile changes (they carry the field access), and the settings again (unchanged). It ends with `Status: Succeeded`.
4. **Assign** the `Kestrel_Practice` permission set to yourself.
5. **Load** Brookfield Water **and** the first unit, U-00001, with its serial number, dates and price already filled in. Only once, or you'll get a second of each.
6. **Rename** yourself to Owen Hartley.
7. **Add the deals**: Brookfield Water - pumps and Pennine Pumps - Manchester.
8. **Add the users**: Tom and Lena, and your own time zone.
9. **Set the company's default time zone** to Chicago.
10. **Give Tom the permission set.** It prints `Gave Tom Ashworth the Installed Unit Access permission set`. Run it again and it says `Already there, skipped`.
11. **Open** the org.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 3 (`ep-03`). From **this** folder:

```bash
cd code-along/admin/ep-04a
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
sf data update record --sobject Installed_Unit__c --where "Name='U-00001'" --values "Serial_Number__c='PX90-4471' Install_Date__c=2024-12-03 Warranty_End__c=2027-12-03 Purchase_Price__c=12000"
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. Your org already has multiple currencies, so one deploy is enough.
- **The record update** fills in U-00001. **Never load `data/Installed_Unit__c.json` into this org**: that makes a second unit, U-00002. (There is no `plan-installed-unit.json` in this folder for that reason.) Don't run the scripts either: your org already has their work.

Did episode 4a by hand, with the video? Still run the deploy if you want the profile and layout changes; the deploy finds the fields by name and updates them. Skip the record update (you filled in U-00001 as Tom).

## What you should see

- **Setup, Object Manager, Installed Unit, Fields & Relationships:** **10 items**: the five from episode 3 plus **Install Date** (Date), **Purchase Price** (Currency(18, 0)), **Serial Number** (Text(20)), **Warranty End** (Date) and **Extended Warranty** (Checkbox).
- **Installed Unit Layout:** the five new fields, in the first section's left column. On a record they read Install Date, Currency, Warranty End, Serial Number, Purchase Price, Extended Warranty: the Currency field (multiple currencies) sits between the first two.
- **U-00001 as yourself** (English (United States)): Install Date **12/3/2024**, Warranty End **12/3/2027**, Purchase Price **USD 12,000.00**, Serial Number **PX90-4471**, Extended Warranty an empty tick box.
- **U-00001 as Tom** (Login next to Tom Ashworth, English (United Kingdom)): Install Date **03/12/2024**, Warranty End **03/12/2027**, Purchase Price **USD 12,000.00 (GBP 9,480.00)**.
- **Installed Units, list view All:** one item, **U-00001**.
