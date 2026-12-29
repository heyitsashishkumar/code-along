# ep-09b · Look, don't touch

The finished org for **The Accidental Admin, episode 9, part 2**. Start the episode from [`ep-09a`](../ep-09a/); this folder is what your org looks like at the end of part 2. The next episode starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Draft:** the episode's script was approved on 27 Dec 2026 and the video isn't made yet. This folder follows the script; a label or a step may still change when the video is built.

> **Edition note:** like `ep-09a`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, all 5 used (you, Tom, Lena, Danny and Diane). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`) and still adds a **trusted IP range** to the org's Network Access (from `ep-08b`). Fine in a scratch org. Never deploy this folder to a work org.

## What's in this folder

Everything from `ep-09a`, plus the changes marked NEW:

```
ep-09b/
  force-app/main/default/
    permissionsetgroups/Kestrel_Contract_Reps    NEW: a permission set group with Installed Unit Access inside it
    mutingpermissionsets/No_Pump_Edits           NEW: the group's muting permission set: Create, Edit, Delete and Modify All Records on Installed Units muted
    everything else                              as in ep-09a
  scripts/give-danny-contract-reps.apex          NEW: gives Danny Reyes the group (safe to run twice)
  README.md  TROUBLESHOOTING.md
```

## What changed in EP 9b

- **Kestrel Contract Reps**, a **permission set group** with one permission set inside it, **Installed Unit Access** (from episode 3: Accounts Read; Installed Units Read, Create and Edit; the Installed Units tab visible).
- **No Pump Edits**, a **muting permission set** that lives **inside that group** and mutes **Create, Edit, Delete and Modify All Records** on Installed Units for the people who have the group. (Salesforce ticks Delete and Modify All Records with Edit when you mute it by clicks; a deploy doesn't, so the file lists all four, and a deploy that muted only Create and Edit would be refused.)
- **What the group adds up to:** **Accounts: Read** and **Installed Units: Read**. Look, don't touch.
- **Danny Reyes has the group, and nothing else for pumps.** He has no Installed Unit Access of his own: only the group. His profile is still **Kestrel Sales Rep**. **Tom** is unchanged: Standard User, with Installed Unit Access given **directly**, so he can still create and edit pumps. A muting set only mutes inside its own group, so it never touches Tom, and never a profile.
- **Nobody else has the group, and the admin user has no new permission set or group.** Not changed: System Administrator, Standard User, Kestrel Sales Rep, Kestrel Inside Sales, sharing settings and every login setting.

> **Deploy and clicks are two sides of one thing.** The group, the muting set and what it mutes are all in this folder's files and go in by a deploy. **Assigning** the group to a user isn't metadata, so a script adds the assignment record, as the video does by clicks.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-09a` (`copy ep-09a to ep-09b`), then the episode's changes. Open the pull request or the second commit on GitHub: green lines are what episode 9b added. On your own computer: `git diff --no-index admin/ep-09a admin/ep-09b`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-09a`](../ep-09a/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 9b's cards, in order. Open Setup from the gear at the top right. **Never open your own user's page, never change System Administrator, never give a permission set or group to your own user, and never click a Login link.**

1. **See the trap: one more key.** Setup, **Users**, click **Reyes, Danny** (check the page's name first). On **Danny's page**, **Permission Set Assignments**, **Edit Assignments**, add **Installed Unit Access**, **Add**, **Save**. Click **View Summary**, **Object Permissions**, **Installed Unit**: **Read, Create and Edit** say **Enabled**. The row's menu, **Show actions**, **Access Granted By**, shows **Installed Unit Access**. (Danny is on Kestrel Sales Rep, which has no Installed Units at all.) Not changed yet? Refresh the page. Leave it for the moment: card 3 shows why you will take it back.
2. **Make the group.** Quick Find `permission set groups`, **Permission Set Groups**, **New Permission Set Group**. Label `Kestrel Contract Reps` (the API Name fills itself), **Save**. The group's page shows a **Status** (**Updated** after a few seconds). Click **Permission Sets in Group**, **Add Permission Set**, tick **Installed Unit Access**, **Add**, **Done**. Salesforce says the permissions update is complete once the group's **Status** changes to **Updated**: refresh until it does.
3. **Mute the part you don't want, then give Danny the group.** In the group, **Muting Permission Set in Group**, **New**. The label is pre-filled with `Kestrel Contract Reps Muted`: type over it with `No Pump Edits`, and in **API Name** select the text and type `No_Pump_Edits`. **Save**. Open **No Pump Edits**, **Object Settings**, **Installed Units**, **Edit**. The page has two columns, **Enabled** and **Muted**: tick **Muted** on **Edit**. **Delete** and **Modify All Records** tick **Muted** with it (they depend on Edit). Then tick **Muted** on **Create**, **Save**. There's no warning. Check what the group adds up to: back in the group, **Combined Permissions**, **Object Settings**, **Installed Units** reads **Read** (optional). Then Setup, **Users**, click **Reyes, Danny**, **Permission Set Group Assignments**, **Edit Assignments**, **Kestrel Contract Reps**, **Add**, **Save**.
4. **Look, don't touch.** First the trap. Danny still has **Installed Unit Access** on its own, so his **View Summary**, **Object Permissions**, **Installed Unit** still says **Create and Edit Enabled**. **Access Granted By** shows both: Installed Unit Access gives Edit, the group's Edit is **Disabled**. **A muting set mutes only inside its own group.** Now take the direct set off: Danny's page, **Permission Set Assignments**, **Edit Assignments**, remove **Installed Unit Access**, **Save**. Refresh his **View Summary**: **Installed Unit**: **Read Enabled**; **Create, Edit and Delete Disabled**, and **Access Granted By** shows the group. His **Account** row still says **Delete Disabled** (his profile). Then open **Tom Ashworth's** View Summary: **Read, Create and Edit** are **Enabled**, from his own set, and nothing muted it.

**Least access, from Salesforce's own advice:** start from a minimal profile (**Minimum Access - Salesforce**) and add permission sets and groups for each task. This episode doesn't move Kestrel onto it.

*The click paths in this README follow the script's draft 1. They were checked against the plan, not yet walked in a browser by this folder's tests. The group, the muting set and the assignment were deployed and read back (see Tested).*

### A Trailhead hands-on org does differently

**Not walked in a Trailhead Playground.** There is **no free Salesforce license** after episode 2, so there may be no Danny, or a Danny on **Salesforce Platform**, who can't take a profile made from Standard User, and whether a Platform user can take Installed Unit Access or the group isn't checked. **Use Tom** for the cards (he is on Standard User, with Installed Unit Access given directly): give him the group on his user page, **Permission Set Group Assignments**, and see in his **View Summary** that **Create and Edit still say Enabled**, from his own set (the trap, live). Then **take the group off him**. **Never your own user.** If `give-danny-contract-reps.apex` finds no Danny, it says so and changes nothing.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder and run `ep-09a`'s steps, plus this episode's one script, as below.
- **The org you already have** (your `kestrel` org at the end of `ep-09a`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-09b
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
sf org open
```

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-09b`.) Everything up to `move-danny-to-sales-rep.apex` is `ep-09a`'s list ([its README](../ep-09a/README.md#deploy-it)). **This episode adds one line**, the last script: `give-danny-contract-reps.apex` gives Danny the group. The two deploys already carry the group and its muting permission set. Each script says `Already there, skipped` if you run it again.

A group that was just deployed can say **Outdated** or **Updating** for a few seconds, and Salesforce refuses assignments meanwhile. The script then says `The group says ...: wait a few seconds and run this script again`: do exactly that.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 9, part 1 (`ep-09a`). From **this** folder:

```bash
cd code-along/admin/ep-09b
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
sf apex run --file scripts/give-danny-contract-reps.apex
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. It ends with `Status: Succeeded`. It creates the group **Kestrel Contract Reps** and the muting set **No Pump Edits**; everything else is as `ep-09a` left it.
- **The script** gives Danny the group. It needs the group, so it comes **after** the deploy.
- **Never load `data/` into this org**, and don't run any other script: your org already has their work.
- Did the by-clicks cards instead? You have the group and its muting set already. Run the deploy only if you want this folder's exact settings: it finds both by name and **replaces** their contents with this folder's, and it replaces your Network Access list with the one range. If Danny still has **Installed Unit Access** directly from card 1, take it off: this folder's Danny has only the group. The script skips Danny if he already has the group.
- **Not on `ep-09a` yet** (your org is at the end of `ep-08b`)? Do `ep-09a`'s existing-org steps first, then these.

### What a deploy can't do

- **Giving the group to Danny.** Assignments aren't metadata, so a script adds the record, as the clicks do. Nobody has the group after a deploy.
- **Taking Installed Unit Access off Danny**, if you gave it to him by clicks: take the assignment off on his page.
- **Looking at View Summary.** It's a page that shows what happened; a deploy leaves nothing to see.
- **A hands-on org's licenses.** A deploy can't give a Trailhead org more Salesforce licenses.

## What you should see

- **Setup, Permission Set Groups:** **Kestrel Contract Reps**, **Status Updated**, with **Installed Unit Access** in it and **No Pump Edits** as its muting permission set. **No Pump Edits**: Installed Units **Create, Edit, Delete and Modify All Records** muted.
- **Danny Reyes:** profile **Kestrel Sales Rep**, permission set group **Kestrel Contract Reps**, no permission set of his own. His **View Summary**: Account **Read, Create and Edit Enabled, Delete Disabled** (from his profile); Installed Unit **Read** only.
- **Tom Ashworth:** Standard User, **Installed Unit Access** (his own), as before. **Owen:** only the sets he had.
- **Salesforce still 5 · 5 · 0.** Everything else: as `ep-09a`.

> **Tested:** 23 Dec 2026 and again on 27 Dec 2026 with the same results (the 27 Dec run also read the retrieved muting set: Installed Units Create, Edit, Delete and Modify All Records muted), Salesforce CLI 2.138.6, two one-day scratch orgs on a Dev Hub, CLI only (nobody logged in as anyone; nothing was opened in a browser). **A new org** followed the new-org path to the end, then `give-danny-contract-reps.apex` (run twice: the second said `Already there, skipped`). **An org built by `ep-09a`'s new-org path** took this folder's deploy (Succeeded, the group and the muting set created) and then the script. Both ended the same, read back by SOQL: group **Kestrel_Contract_Reps** **Status Updated**; assigned to Danny only, Danny's profile Kestrel Sales Rep and no permission set of his own; Tom has Installed Unit Access, Owen has Kestrel Practice, nobody else has anything new; **combined permissions of the group**: Accounts Read, Installed Units Read, with Create, Edit, Delete and Modify All Records false; **access to one pump** (UserRecordAccess): Danny read true, edit false, delete false; Tom read true, edit true, delete false; Diane no access; the admin read, edit, delete true; no Account No Delete set; Salesforce 5 · 5; `ep-09a`'s end state (the profiles' 49 object permissions with Accounts Delete off, and Delete on one owned account false for Danny and for a test user on Kestrel Inside Sales, true for Diane and Tom) held on the new-org path. **Not tested:** nothing was opened in a browser, so the clicks and labels follow the draft script; the script's `Outdated` branch (the group not yet Updated) wasn't seen (the group was Updated within seconds both times); **no login was tried**; **a Trailhead hands-on org (a Playground) was not walked**.
