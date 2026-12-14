# ep-04b · The big blue one

The finished org for **The Accidental Admin, episode 4, part 2**. Start the episode from [`ep-04a`](../ep-04a/); this folder is what your org looks like at the end of part 2. Episode 5 starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Edition note:** like `ep-04a`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, 3 used (you, Tom and Lena). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`), which can never be switched off. That's fine in a scratch org. Never deploy this folder to a work org.

> **Why a new org needs two deploys:** the Installed Unit page layout shows the **Currency** field, and that field exists only once multiple currencies are on. A new org gets currencies from `settings/`, so deploy `settings/` first, then everything. One deploy would stop on the layout with `no CustomField named Installed_Unit__c.CurrencyIsoCode found`. The commands below do it in that order. The org you already have (from `ep-04a`) has currencies on, so it needs one deploy.

## What's in this folder

Everything from `ep-04a`, plus the changes marked NEW or CHANGED:

```
ep-04b/
  force-app/main/default/
    objects/Installed_Unit__c/fields/   NEW: Model__c, Under_Warranty__c
                                        CHANGED: Serial_Number__c (Required, Unique, External ID)
    layouts/Installed_Unit__c-Installed Unit Layout.layout-meta.xml   CHANGED: Model and Under Warranty added, Serial Number required
    profiles/Admin.profile-meta.xml     CHANGED (trimmed): field access for Model and Under Warranty
    profiles/Standard.profile-meta.xml  CHANGED (trimmed): field access for Model and Under Warranty
    everything else                     as in ep-04a
  data/Installed_Unit__c.json           CHANGED: two units (U-00001 with its Model, and Tom's second unit)
  README.md  TROUBLESHOOTING.md
```

## What changed in EP 4b

- **Model** (`Model__c`, **Picklist**). In the video it starts as a **Text(40)** field, so Owen can type "the big blue one" into U-00001. Then Owen deletes it: it waits **15 days** in **Deleted Fields** as `Model_del__c`. Then he makes Model again as a picklist. This folder has the end result, a picklist with the values **PX-40**, **PX-60** and **PX-90**, **Restrict picklist to the values defined in the value set** ticked, and **PX-40 deactivated**.
- **Under Warranty** (`Under_Warranty__c`, a **Formula** field, output **Checkbox**): `Warranty_End__c >= TODAY()`. It is read-only, because a formula can't be typed into.
- **Serial Number** (`Serial_Number__c`) is now **Required**, **Unique** (ABC and abc count as the same, "case-insensitive") and an **External ID**. Because it is required, the **profile files do not list it**: Salesforce refuses a deploy that names a required field in a profile (`You cannot deploy to a required field`), and a required field is always visible and editable anyway.
- **Field access and layout.** The wizard made Model and Under Warranty **Visible** for every profile and put them on the **Installed Unit Layout** (Model and Under Warranty in the first section, after the earlier fields; Under Warranty read-only). A deploy grants no field access by itself, so the two trimmed profile files carry **read and edit** access to Model and **read only** access to Under Warranty.
- **Two units.** **U-00001** now has **Model PX-90**. **Tom's new unit** has Serial Number **PX60-0388**, Model **PX-60**, Install Date **26 Dec 2023**, Warranty End **26 Dec 2026** and currency **GBP** (Tom's default). In the video it's called U-00003, because the refused duplicate save used up U-00002. In a new org made from this folder it is **U-00002**. It is data, so it is in `data/Installed_Unit__c.json`.
- **Not in this folder:**
  - **The deleted Text field Model.** A deleted field can't be deployed.
  - **Tom's list view, Warranty ending soon.** It is private to Tom, so it can't be deployed. Make it by clicks (card 5, below).
- **Not changed:** the object, its tab, the Kestrel Service app, the permission sets (no field permissions in either), currencies, time zones, Tom and Lena.

## A date to set yourself

Tom's unit has a Warranty End of **26 Dec 2026**, three weeks after the day the video was recorded. The list view "Warranty ending soon" shows units whose Warranty End is in **the next 30 days**, counted from **tomorrow**. If today is later than about 25 Dec 2026, that unit is **not** on the list and its Under Warranty box is **not ticked**. Change its Warranty End to a date **three weeks from today** (open the unit, **Edit**, Warranty End) and the list works as in the video.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-04a` (`copy ep-04a to ep-04b`), then the episode's changes. Open the pull request or the second commit on GitHub: its page shows exactly what episode 4b added, green lines added.

To compare on your own computer: `git diff --no-index admin/ep-04a admin/ep-04b`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-04a`](../ep-04a/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 4b's five "Try it now" cards, in order. Open Setup from the gear at the top right. Reach Installed Unit by clicking **Setup**, **Object Manager**, then typing `Installed` in the Quick Find at the top right and clicking **Installed Unit**; don't type or paste the page's address (see TROUBLESHOOTING, "Insufficient Privileges"). You don't have a Model field yet: the first card makes it.

1. **Make Model a Text field, type into it, then delete it.** **Fields & Relationships**, **New**, **Text**, **Next**. Field Label **Model**, Length **40**, **Next**, **Next**, **Save**. App Launcher (nine dots), `Kestrel`, **Kestrel Service**, **Installed Units**, the list view picker (**Recently Viewed**), **All**, **U-00001**, **Edit**, Model `the big blue one`, **Save**. Back in **Fields & Relationships**, click the little arrow at the end of Model's row, **Delete**, **Delete** again in the box that opens. Then **Deleted Fields** (the link at the top of Fields & Relationships): Model is there. Don't click Erase. (Yes, on purpose: the next card makes the field again.)
2. **Make Model a picklist, pick a model, retire PX-40.** **New**, **Picklist**, **Next**. Field Label **Model**. Values: **Enter values, with each value separated by a new line**: `PX-40`, `PX-60`, `PX-90`, one per line. Leave **Restrict picklist to the values defined in the value set** ticked. **Next**, **Next**, **Save**. Open **U-00001**, **Edit**, Model **PX-90**, **Save**. Back in **Fields & Relationships**, click **Model**, **Deactivate** next to **PX-40**, **OK**.
3. **Make Under Warranty.** **New**, **Formula**, **Next**. Field Label **Under Warranty**, **Checkbox**, **Next**. Click **Advanced Formula**, **Insert Field**, **Installed Unit >**, **Warranty End**, **Insert**. Then type `>= TODAY()` after it (Salesforce adds the spaces around the field name). **Check Syntax**: *No syntax errors*. **Next**, **Next**, **Save**. Open U-00001: **Under Warranty** is ticked. (Forget the brackets and Check Syntax says `Field TODAY does not exist`.)
4. **Make Serial Number required, unique and an External ID.** **Fields & Relationships**, **Serial Number**, **Edit**. Tick **Required**: a warning pop-up appears, click **Confirm**. Tick **Unique**, leave **Treat "ABC" and "abc" as duplicate values (case insensitive)** chosen. Tick **External ID**. **Save**.
5. **Log in as Tom: try both mistakes, add a second unit, make his list view.** Quick Find `users`, **Users**, **Login** next to **Ashworth, Tom** (a new tab opens). App Launcher, `Kestrel`, **Kestrel Service**, **Installed Units**, **New**. Click **Save** with Serial Number empty: `Complete this field.` Type Serial Number `px90-4471`, **Save**: `duplicate value found`. Now fill it in properly: Serial Number `PX60-0388`, Model `PX-60`, Install Date any earlier date, Warranty End **three weeks from today**, day first (Tom's way, like `26/12/2026`), **Save**. Then the list view: on the Installed Units list, the gear (**List View Controls**), **New**, List Name `Warranty ending soon`, **Save**. In the **Filters** panel, **Filter by Owner**: **All installed units**, **Done**. **Add Filter**, Field **Warranty End**, Operator **equals**, Value `NEXT 30 DAYS`, **Save** (the small box), then **Save** at the top of the Filters panel. Click **Log out as Tom Ashworth**.

   *Its number:* the new unit is probably **U-00003**, as in the video: the refused duplicate save uses up U-00002. In an org made from the deploy commands above it is U-00002, because the data load makes no refused save.

   *You should see:* the new unit is on the list ("Warranty ending soon", 1 item). U-00001 is not (its Warranty End is far away). As yourself, both units have Under Warranty ticked.

**What a hands-on org does differently**

- **Every click works there**, with one difference: without multiple currencies, Tom's new unit has no Currency box. This is not tested here.
- **Permanent things.** The deleted Model waits 15 days in Deleted Fields and keeps its name for that time. Erase it there, or make the picklist's Field Name something else if Salesforce says the name is taken.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder, then deploy in two steps, assign, load, run the four scripts and set the time zone, as below.
- **The org you already have** (your `kestrel` org from `ep-04a`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-04b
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

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-04b`.) In order:

1. **Create** the org.
2. **Deploy the settings first**: multiple currencies with GBP and EUR, the fiscal year, the login policy, the business hours and the holiday.
3. **Deploy everything**: the Model and Under Warranty fields, Serial Number's new rules, the layout, the two profile changes, and the settings again (unchanged). It ends with `Status: Succeeded`.
4. **Assign** the `Kestrel_Practice` permission set to yourself.
5. **Load** Brookfield Water **and** the two units. Only once, or you'll get a second of each.
6. **Rename** yourself to Owen Hartley.
7. **Add the deals**: Brookfield Water - pumps and Pennine Pumps - Manchester.
8. **Add the users**: Tom and Lena, and your own time zone.
9. **Set the company's default time zone** to Chicago.
10. **Give Tom the permission set.** It prints `Gave Tom Ashworth the Installed Unit Access permission set`. Run it again and it says `Already there, skipped`.
11. **Open** the org.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 4, part 1 (`ep-04a`). From **this** folder:

```bash
cd code-along/admin/ep-04b
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
sf data update record --sobject Installed_Unit__c --where "Name='U-00001'" --values "Model__c=PX-90"
sf data create record --sobject Installed_Unit__c --values "CurrencyIsoCode=GBP Model__c=PX-60 Serial_Number__c=PX60-0388 Install_Date__c=2023-12-26 Warranty_End__c=2026-12-26"
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. Your org already has multiple currencies, so one deploy is enough.
- **The two record commands** give U-00001 its Model and add Tom's second unit. **Never load `data/Installed_Unit__c.json` into this org**: it holds U-00001 again, and its serial number is now unique, so the load would stop with `duplicate value found`. Don't run the scripts either: your org already has their work.
- **Set the second unit's Warranty End yourself** (see "A date to set yourself"): the date above is already in the past if you're reading this after December 2026.

Did episode 4b by hand, with the video? Still run the deploy if you want the profile and layout changes; the deploy finds the fields by name and updates them. Skip the two record commands.

## What you should see

- **Setup, Object Manager, Installed Unit, Fields & Relationships:** **12 items**: the ten from episode 4a plus **Model** (Picklist) and **Under Warranty** (Formula (Checkbox)). **Serial Number** now shows **Text(20)** with **Required**, **Unique** and **External ID** on its page.
- **Model's values:** PX-60 and PX-90 active, **PX-40 inactive**.
- **Installed Unit Layout:** Model and Under Warranty added; Serial Number has a red bar (required).
- **U-00001 as yourself:** Model **PX-90**, Under Warranty ticked (Warranty End 12/3/2027).
- **The second unit:** Model **PX-60**, Serial Number **PX60-0388**, currency GBP.
- **Installed Units, list view All:** two items.
