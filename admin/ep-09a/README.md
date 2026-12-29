# ep-09a · Profiles are not who you are

The finished org for **The Accidental Admin, episode 9, part 1**. Start the episode from [`ep-08b`](../ep-08b/); this folder is what your org looks like at the end of part 1. Part 2 (`ep-09b`) starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **The video is finished and not public yet.** Its link goes here once it is out.

> **Edition note:** like `ep-08b`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, all 5 used (you, Tom, Lena, Danny and Diane). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`), which can never be switched off, and it still adds a **trusted IP range** to the org's Network Access (from `ep-08b`). Fine in a scratch org. Never deploy this folder to a work org.

## What's in this folder

Everything from `ep-08b`, plus the changes marked NEW or CHANGED:

```
ep-09a/
  force-app/main/default/
    profiles/Kestrel Sales Rep                  NEW: a profile for field reps: Standard User's object permissions with Accounts "Delete" off
    profiles/Kestrel Inside Sales               CHANGED: now has Standard User's object permissions (Accounts "Delete" off) and Standard User's other permissions; its hours, IP range and MFA permission are as in ep-08b
    applications/standard__LightningSales       CHANGED: the Dealer Phone Page is activated for Kestrel Sales Rep as well as Standard User
    everything else                             as in ep-08b
  scripts/move-danny-to-sales-rep.apex          NEW: moves Danny Reyes to Kestrel Sales Rep (safe to run twice)
  README.md  TROUBLESHOOTING.md
```

## What changed in EP 9a

- **Kestrel Sales Rep**, a profile made from **Standard User** (a **Salesforce** license) with **one change**: **Delete** is off on **Accounts**. Read, Create and Edit stay on, and so does every other object permission Standard User has (49 objects). **Danny Reyes** is on it, for good.
- **Kestrel Inside Sales** (from `ep-08b`) now **also has no Delete on Accounts**. Its login hours, its login IP range and the MFA permission are exactly as `ep-08b` left them. Nobody is on it.
- **Dealer Phone Page** (episode 7) is **activated for Kestrel Sales Rep** too: a page is activated **by profile**, so a new profile has no phone page until you add it.
- **No permission set was added.** In the video, Owen first makes a set called **Account No Delete**, gives it to Danny, sees that **Delete is still on** (a permission set only **adds**), and deletes it again. Nothing of that is left in the org.
- **Not changed:** System Administrator, **Standard User** (Salesforce's own profile: Setup won't let you edit its object permissions, and this folder doesn't deploy any either), sharing settings, Network Access, Identity Verification and every login setting. Tom, Lena and Diane stay on Standard User with **Delete on Accounts**: only the reps' profile changes.

> **A deploy can't clone, so the profile files carry the copy.** Clicking **Clone** in Setup copies everything Standard User has. A deploy creates a profile from a file, and a new profile starts almost empty (only five Read rows, like **Minimum Access - Salesforce**). So in `ep-08b`, a deployed **Kestrel Inside Sales** had **no access to Accounts at all**. This folder's two profile files carry Standard User's **49 object permissions**, its **user permissions** (such as Lightning Experience User, API Enabled, Run Reports, View Setup), app visibility, field permissions (for standard fields too, such as a deal's **Amount** and a contact's **Email**), page layouts, record types and the Installed Unit tab, so a profile deployed from this folder matches the one the video clones by clicks. **Kestrel Inside Sales** also keeps its login hours, IP range and the MFA permission.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-08b` (`copy ep-08b to ep-09a`), then the episode's changes. Open the pull request or the second commit on GitHub: green lines are what episode 9a added. On your own computer: `git diff --no-index admin/ep-08b admin/ep-09a`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-08b`](../ep-08b/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 9a's cards, in order. Open Setup from the gear at the top right. **Never open your own user's page, never change System Administrator, never change Standard User, and never click a Login link.**

1. **Look at the four boxes on Accounts.** Setup, Quick Find `profiles`, **Profiles**, **Standard User**. Find **Standard Object Permissions** and the **Accounts** row: **Read, Create, Edit, Delete** are ticked. Nothing to change here. (Optional: click **Edit**. The object permissions are fixed ticks, not boxes: Setup won't let you change a standard profile's. **Cancel**.)
2. **Clone Standard User, then take one box away.** On **Standard User**, **Clone**. Profile Name `Kestrel Sales Rep`, **Save**. On the new profile, **Edit**, find **Accounts** in **Standard Object Permissions** and untick **only Delete**, **Save**. There is no warning. **Never untick Read**, even for a moment: on Save the clone loses Assets, Contracts and Entitlements, and ticking Read again doesn't give them back (if it happens, delete the clone and clone again). Then **Profiles**, **Kestrel Inside Sales**, **Edit**, **Accounts**, untick **only Delete**, **Save**. Leave its login hours, range and MFA alone.
3. **See what "Modify All Records" does, and don't save it.** **Kestrel Sales Rep**, **Edit**, **Accounts**, tick **Modify All Records**: **Delete**, **Read**, **Edit** and **View All Records** tick themselves, because Modify All needs them. Click **Cancel**, never Save.
4. **Move Danny, then look at what he has.** Setup, **Users**, **Edit** next to **Reyes, Danny** (check the page's name first), Profile **Kestrel Sales Rep**, **Save**. Open Danny's user page and click **View Summary** (the **User Access Summary**), **Object Permissions**, **Account**: Read, Create and Edit are **Enabled**, **Delete** is **Disabled**. The row's menu, **Access Granted By**, shows **Profiles (1)**, Kestrel Sales Rep. Changed nothing yet? Refresh the page. Open Diane Foster's summary the same way: her **Delete** is still **Enabled** (she isn't a rep). So is **Tom Ashworth's**: he stays on Standard User, so his **Delete** reads **Enabled**. Don't click **Login** next to anyone.
5. **Give Danny's phone page back.** Setup, **Object Manager**, **Account**, **Lightning Record Pages**, **Dealer Phone Page**, **Edit**, then **Activation...**, **App, Record Type, and Profile**, **Add Assignments**. Choose the **Sales** app, **Next**, **Phone**, **Next**, the record type **Dealer**, **Next**, tick **Kestrel Sales Rep** (keep **Standard User** as it is), **Next**, **Save**.

**A permission set can't take Delete away.** If you try it (a set with Read, Create and Edit and no Delete, given to Danny), his summary still says **Delete Enabled** and **Access Granted By** shows the profile giving it. To remove a set: take it off the user first, **then** delete it. Don't leave a set that does nothing.

*The click paths in this README follow the script's draft 1. They were checked against the plan, not yet walked in a browser by this folder's tests. The profiles, the app and the script were deployed and read back (see Tested).*

### A Trailhead hands-on org does differently

**Not walked in a Trailhead Playground.** There is **no free Salesforce license** after episode 2, so there may be no Danny or Diane, or a Danny on **Salesforce Platform**, who can't take a profile made from Standard User (Help: "The user license determines which profiles are available"). Cards 1, 2, 3 and 5 need no user: do them as written. For card 4, use **Tom** (he stays on Standard User; a View Summary needs no move), **never your own user** (it shows your email, and a profile change could lock you out). Cloning a profile needs no free license. If `move-danny-to-sales-rep.apex` finds no Danny, it says so and changes nothing. You can't deploy this folder into a hands-on org with the code here: deploying to a Playground is not covered in this episode.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder and run `ep-08b`'s steps, plus this episode's one script, as below.
- **The org you already have** (your `kestrel` org at the end of `ep-08b`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-09a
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
sf org open
```

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-09a`.) Everything up to `add-danny-diane.apex` is `ep-08b`'s list ([its README](../ep-08b/README.md#deploy-it)). **This episode adds one line**, the last script: `move-danny-to-sales-rep.apex` puts Danny on **Kestrel Sales Rep**. The two deploys already carry the new profile, the changed one and the phone page's activation. Each script says `Already there, skipped` if you run it again.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 8, part 2 (`ep-08b`). From **this** folder:

```bash
cd code-along/admin/ep-09a
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
sf apex run --file scripts/move-danny-to-sales-rep.apex
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. It ends with `Status: Succeeded`. It creates **Kestrel Sales Rep**, gives **Kestrel Inside Sales** its object permissions (no Delete on Accounts) and activates the phone page for the new profile.
- **The script** moves Danny. It needs the profile, so it comes **after** the deploy.
- **Never load `data/` into this org**, and don't run any other script: your org already has their work.
- Did the by-clicks cards instead? You have **Kestrel Sales Rep** already, and Danny on it. Run the deploy only if you want this folder's exact settings: it finds both profiles by name and **replaces** their permissions with this folder's (Kestrel Sales Rep is replaced, not added to), and it replaces your Network Access list with the one range. The script skips Danny if he is already on Kestrel Sales Rep.
- **Your Kestrel Inside Sales came from `ep-08b`'s deploy** (not from clicks)? Then it has **no access to Accounts at all** until you run this deploy: that's the profile's gap this folder fixes.

### What a deploy can't do

- **Cloning.** A deploy can't copy a profile: it creates **Kestrel Sales Rep** from this folder's file (Standard User's permissions, written out), not by copying Standard User. Card 2 clones the real one.
- **Moving Danny** to the profile. Users aren't metadata, so a script updates the user record, as the clicks do.
- **Changing Standard User.** Not done, on purpose. Setup won't let you edit a standard profile's object permissions, and this folder never deploys any onto it.
- **Looking at View Summary, Modify All Records's ticking, or the permission set that only adds.** They're pages and lessons: a deploy leaves nothing to see.
- **A hands-on org's licenses.** A deploy can't give a Trailhead org more Salesforce licenses.

## What you should see

- **Setup, Profiles:** **Kestrel Sales Rep** and **Kestrel Inside Sales**, license **Salesforce**. In each, **Accounts**: Read, Create, Edit ticked, **Delete not ticked**; every other object as in Standard User. **Kestrel Inside Sales**: login hours Monday to Friday 8:00 AM to 6:00 PM, Saturday and Sunday 12:00 AM to 12:00 AM; login IP range 203.0.113.0 to 203.0.113.255; the MFA permission ticked. **Standard User**: Accounts Delete **ticked**.
- **Setup, Users:** **Danny Reyes** on **Kestrel Sales Rep**. Tom, Lena and Diane on **Standard User**, Tom with **Installed Unit Access**. Salesforce still **5 · 5 · 0**.
- **Setup, Permission Sets:** nothing new (no **Account No Delete**).
- **Lightning App Builder, Dealer Phone Page, Activation:** Standard User and Kestrel Sales Rep.
- **Everything else:** as `ep-08b`.

> **Tested:** 23 Dec 2026 and again on 27 Dec 2026 with the same results (the 27 Dec run also read the retrieved profiles: Kestrel Inside Sales' hours, range and MFA permission, and that a deployed `ep-08b` Kestrel Inside Sales had only 5 object-permission rows before this deploy), Salesforce CLI 2.138.6, two one-day scratch orgs on a Dev Hub, CLI only (nobody logged in as anyone; nothing was opened in a browser). **A new org** followed the new-org path to the end, including `move-danny-to-sales-rep.apex`. **An org built by `ep-08b`'s new-org path** took this folder's deploy and then the script (run twice: the second said `Already there, skipped`). Both ended the same, read back by SOQL and metadata retrieve: **Kestrel Sales Rep** and **Kestrel Inside Sales** each have 49 object-permission rows, identical to Standard User's except Accounts **Delete** (false); **Standard User** still has Accounts Delete true; both profiles carry Lightning Experience User, API Enabled, Run Reports and View Setup like Standard User, and Kestrel Inside Sales keeps its hours, its range and the MFA permission; Danny is on Kestrel Sales Rep, Tom, Lena and Diane on Standard User; no permission set was added; Salesforce is 5 · 5. **Delete on one account each user owns** (UserRecordAccess, `HasDeleteAccess`): Danny on Kestrel Sales Rep false, a test user on Kestrel Inside Sales false, Diane and Tom on Standard User true (the test accounts were deleted and the test user put back on Standard User). The phone page's activation for both profiles is in the retrieved app file. **Not tested:** nothing was opened in a browser, so every click path and label here follows the draft script, not a screen; **no login was tried**; **a Trailhead hands-on org (a Playground) was not walked**. **Fixed and tested again 29 Dec 2026:** until then the two profile files listed only the custom fields, so in an org built by deploy a rep couldn't read many standard fields, a deal's Amount among them. In two new one-day orgs built from `ep-09b` and `ep-10b`, which carry the same two profile files, the field permissions of **Kestrel Sales Rep** and **Kestrel Inside Sales** on Account, Contact, Opportunity, Lead, Case and Contract now match Standard User's, and Accounts **Delete** is still off. **If you deployed this folder before then, pull the latest code and deploy it again.**
