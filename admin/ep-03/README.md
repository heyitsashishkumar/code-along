# ep-03 · Where does a pump live?

The finished org for **The Accidental Admin, episode 3**. Start the episode from [`ep-02b`](../ep-02b/); this folder is what your org looks like at the end of episode 3. Episode 4 starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Edition note:** like `ep-02b`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, 3 used (you, Tom and Lena). This episode adds **no user**: it gives Tom a permission set.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`), which can never be switched off. That's fine in a scratch org. Never deploy this folder to a work org.

> **Why a new org needs two deploys:** the Installed Unit page layout shows the **Currency** field, and that field exists only once multiple currencies are on. A new org gets currencies from `settings/`, so deploy `settings/` first, then everything. One deploy would stop on the layout with `no CustomField named Installed_Unit__c.CurrencyIsoCode found`. The commands below do it in that order. The org you already have (from `ep-02b`) has currencies on, so it needs one deploy.

## What's in this folder

```
ep-03/
  sfdx-project.json
  config/project-scratch-def.json       the same blueprint as ep-02b
  force-app/main/default/
    objects/Installed_Unit__c/          NEW: the object, with its "All" list view
    tabs/Installed_Unit__c.tab-meta.xml NEW: its tab (Gears)
    applications/Kestrel_Service.app-meta.xml            NEW: the Lightning app
    flexipages/Kestrel_Service_UtilityBar.flexipage-meta.xml   NEW: the app's (empty) utility bar
    layouts/Installed_Unit__c-Installed Unit Layout.layout-meta.xml   NEW: the page layout Salesforce made
    permissionsets/Installed_Unit_Access.permissionset-meta.xml       NEW: Tom's key
    profiles/Admin.profile-meta.xml     NEW (trimmed): what the new things add to System Administrator
    profiles/Standard.profile-meta.xml  NEW (trimmed): what the new things add to Standard User
    permissionsets/Kestrel_Practice.permissionset-meta.xml    from ep-01
    settings/ objects/Account/ objects/Opportunity/            from ep-02a and ep-02b
  data/plan.json  data/Account.json     Brookfield Water (from ep-01)
  data/Installed_Unit__c.json           NEW: the first unit, U-00001
  data/plan-installed-unit.json         NEW: loads only that unit (for the org you already have)
  scripts/rename-admin-user.apex        from ep-01
  scripts/add-deals.apex                from ep-02a
  scripts/add-users.apex                from ep-02b
  scripts/give-tom-access.apex          NEW: gives Tom the permission set
  README.md  TROUBLESHOOTING.md
```

## What changed in EP 3

- **A custom object, Installed Unit** (Setup, Object Manager, Create, Custom Object): Label **Installed Unit**, Plural Label **Installed Units**, API Name **`Installed_Unit__c`** (Salesforce fills in `Installed_Unit` and adds `__c`, which marks a custom object), Record Name **Unit Number**, Data Type **Auto Number**, Display Format **`U-{00000}`**, Starting Number **1**, **Allow Reports** ticked. In `objects/Installed_Unit__c/`. Salesforce adds five fields by itself: Unit Number, Owner, Currency (because multiple currencies are on), Created By and Last Modified By.
- **Its tab:** Tab Style **Gears**, visibility **Default On** for all profiles, **added to no app** (the tab wizard starts with every app ticked; the video unticks them all). In `tabs/`, and as `tabVisibilities` in the two profile files.
- **A Lightning app, Kestrel Service** (Setup, Quick Find `app`, App Manager, New Lightning App): Primary Color **`#1F3A5F`** (navy); navigation items **Installed Units** (first, so the app opens on it), **Accounts**, **Cases**, **Reports**; visible to the **Standard User** and **System Administrator** profiles. "Use the app's image and color instead of the org's custom theme" is **not** ticked. In `applications/`; the profile files carry the app's visibility. The empty `flexipages/` file is the app's utility bar, which Salesforce makes for every Lightning app.
- **The first record, U-00001**, owned by you (Owen Hartley), currency USD. It is data, so it is in `data/`.
- **A permission set, Installed Unit Access** (License **None**): object permissions on Installed Units **Read, Create, Edit** (Delete, View All Records, Modify All Records and View All Fields stay clear), and the **Installed Units** tab **Available and Visible**. In `permissionsets/`.
- **Tom has that permission set.** An assignment is a record, so `scripts/give-tom-access.apex` does it, like Setup, Users, Tom Ashworth, Permission Set Assignments, Edit Assignments.
- **Why Tom needs it:** a new custom object gives profiles **no** object permissions. System Administrator gets them automatically (that is why you can open the object); Standard User, Tom's profile, gets none. So the profile files add the tab and the app, and **no** `objectPermissions` for Standard User. The first "Log in as Tom" shows the app but no Installed Units, until Tom has the permission set.
- **Not changed:** currencies, time zones, Tom and Lena, login access, fiscal year, business hours, holiday and sharing from `ep-02a` and `ep-02b`; the `Kestrel_Practice` permission set.

The profile files are **trimmed on purpose**: a full profile is thousands of lines of every permission in the org, and deploying all of it back into a new org would overwrite things this episode never touched. These two files keep only what episode 3 adds.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-02b` (`copy ep-02b to ep-03`), then the episode's changes. Open [EP 3: Installed Unit, its tab, Kestrel Service, Installed Unit Access for Tom](https://github.com/heyitsashishkumar/code-along/commit/aa0492162b4b474c0939e9ad4d7bd995cf83947c): its page shows exactly what episode 3 added, green lines added. Everything in `force-app/` that the episode adds is new, so those lines are green.

To compare on your own computer: `git diff --no-index admin/ep-02b admin/ep-03`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-02b`](../ep-02b/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 3's four "Try it now" cards, in order. Open Setup from the gear at the top right.

1. **Look first.** Click the App Launcher (nine dots), type `Accounts`, open **Accounts**: each **row** is a record, each **column** a field. (List empty? Search for `Brookfield`.) Then Setup, **Object Manager**, Quick Find at the top right (not the one on the left) `Asset`: look at its **Type** column, **Standard Object**.
2. **Create Installed Unit and its tab.** Setup, **Object Manager**, **Create**, **Custom Object**. Label **Installed Unit**, Plural Label **Installed Units**. Click out of Label and Object Name fills itself `Installed_Unit`. Record Name **Unit Number**, Data Type **Auto Number**, Display Format **`U-{00000}`**, Starting Number **1**. Tick **Allow Reports** and **Launch New Custom Tab Wizard**, then **Save**. Read the note near the top of the form: *Permissions for this object are disabled for all profiles by default.* The wizard opens: Tab Style, click the magnifier, pick any style (the video uses **Gears**), **Next**; choose **Default On**, **Next**; **untick every app**, **Save**. On the object's **Details** page you can see the API Name, `Installed_Unit__c`.
3. **Build Kestrel Service.** Quick Find `app`, **App Manager**, **New Lightning App**. App Name **Kestrel Service**, Primary Color Hex Value **`#1F3A5F`**, then **Next, Next, Next** (App Options, Utility Items, Navigation Items; leave the first two as they are, and leave "Use the app's image and color..." unticked). Navigation Items: click the search box, type a name, click it, then the **right arrow**: **Installed Units** first, then **Accounts**, **Cases**, **Reports**. **Next**. User Profiles: **Standard User** and **System Administrator**, right arrow each, **Save & Finish**. Open the App Launcher, type `Kestrel`, open **Kestrel Service**: it opens on **Installed Units** because it is the top item. Click **New**, leave Unit Number empty, check Owner is you and Currency is USD, **Save**. You should see the toast `Installed Unit "U-00001" was created.`
4. **Log in as Tom, fail, fix, and log in again.** Quick Find `users`, **Users**, **Login** next to **Tom Ashworth**. Tom lands on **Sales**. App Launcher, `Kestrel`, **Kestrel Service**: it opens on **Accounts**, and the App Launcher finds no Installed Units. Click **Log out as Tom Ashworth** at the top. Now Quick Find `permission sets`, **New**: Label **Installed Unit Access**, License **--None--**, **Save**. Under Apps, click **Object Settings**, **Installed Units**, **Edit**: Tab Settings **Available** and **Visible**; Object Permissions **Read**, **Create**, **Edit** (leave Delete, View All Records and Modify All Records clear), **Save**. Then Quick Find `users`, **Users**, **Tom Ashworth**, scroll to **Permission Set Assignments**, **Edit Assignments**, pick **Installed Unit Access**, **Add**, **Save**. Log in as Tom again, open **Kestrel Service**: it opens on **Installed Units**. The list may say 0 items under Recently Viewed: open the list view picker (**Recently Viewed**) and pick **All**. **U-00001** is there. Click **Log out as Tom Ashworth**.

   *You should see:* Tom sees the unit only after step 4's permission set, and your own login never needed one.

**What a hands-on org does differently**

- **Licenses.** A hands-on org has **2 Salesforce licenses** and Tom's profile may be **Standard Platform User**, not Standard User. If so, at step 3's User Profiles page add **Standard Platform User** too, so the app reaches Tom, and give the permission set the same way.
- **Not in the list?** On the Navigation Items and User Profiles pages the list shows only 50 names. Type in the search box to find the one you want.
- **Currency field.** Currency shows on the New Installed Unit form only if you turned on multiple currencies in episode 2. Without it, skip that check.
- **Permanent things.** Creating a custom object and an app can be undone later (you can delete them); multiple currencies can't.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder, then deploy in two steps, assign, load, run the four scripts and set the time zone, as below.
- **The org you already have** (your `kestrel` org from `ep-02b`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-03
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

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-03`.) In order:

1. **Create** the org.
2. **Deploy the settings first**: multiple currencies with GBP and EUR, the fiscal year, the login policy, the business hours and the holiday.
3. **Deploy everything**: the new object, tab, app, layout and permission set, the two profile changes, and the settings again (unchanged). It lists 16 components.
4. **Assign** the `Kestrel_Practice` permission set to yourself.
5. **Load** Brookfield Water **and** the first unit, U-00001. Only once, or you'll get a second of each.
6. **Rename** yourself to Owen Hartley.
7. **Add the deals**: Brookfield Water - pumps and Pennine Pumps - Manchester.
8. **Add the users**: Tom and Lena, and your own time zone.
9. **Set the company's default time zone** to Chicago.
10. **Give Tom the permission set.** It prints `Gave Tom Ashworth the Installed Unit Access permission set`. Run it again and it says `Already there, skipped`.
11. **Open** the org.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 2 (`ep-02b`). From **this** folder:

```bash
cd code-along/admin/ep-03
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
sf data import tree --plan data/plan-installed-unit.json
sf apex run --file scripts/give-tom-access.apex
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. Your org already has multiple currencies, so one deploy is enough.
- **The unit load** uses `plan-installed-unit.json`, which holds only the unit. Don't use `plan.json` here: it would add a second Brookfield Water.
- **The permission set script** gives Tom the access. Don't run the other scripts: your org already has their work.

Did episode 3 by hand, with the video? Still run the deploy if you want the profile and layout changes; you can skip the unit load (you made U-00001 yourself) and the script (you gave Tom the permission set yourself). The deploy finds the object, tab, app and permission set by name and updates them.

## What you should see

- **Setup, Object Manager:** **Installed Unit**, API Name **`Installed_Unit__c`**, Type **Custom Object**. Open it, Fields & Relationships: **5 items** (Created By, Currency, Last Modified By, Owner, Unit Number). Unit Number is an **Auto Number**.
- **Setup, Tabs:** **Installed Units**, Gears, in no app (the App Launcher's **All Items** finds it; the Kestrel Service bar shows it first).
- **Setup, App Manager:** **Kestrel Service**, a Lightning app, navy header. Open it: the bar reads **Installed Units, Accounts, Cases, Reports**, and it lands on Installed Units.
- **Installed Units, list view All:** one item, **U-00001**, owner Owen Hartley.
- **Setup, Permission Sets, Installed Unit Access:** Object Settings, Installed Units: Read, Create, Edit; the tab **Available and Visible**. Manage Assignments: **Tom Ashworth**.
- **Login, next to Tom Ashworth:** the Kestrel Service app opens on **Installed Units**, and **All** lists **U-00001**. Lena, who has no permission set, would see no Installed Units.
