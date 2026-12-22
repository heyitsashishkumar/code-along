# ep-08a · The new hires start Monday

The finished org for **The Accidental Admin, episode 8, part 1**. Start the episode from [`ep-07b`](../ep-07b/); this folder is what your org looks like at the end of part 1. Part 2 (`ep-08b`) starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Edition note:** like `ep-07b`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, 3 used (you, Tom and Lena). This episode **adds two users, Danny Reyes and Diane Foster, who take the last two**: afterwards Setup, **Company Information**, **User Licenses** shows Salesforce **5 total, 5 used, 0 remaining**. A user you freeze keeps their license; a user you deactivate gives it back.

> **Nothing here changes the org's metadata.** Users aren't metadata, so this folder is `ep-07b`'s project, unchanged, plus two scripts. The folder exists so every episode has the same shape, and so you can start the next one from it.

## What's in this folder

Everything from `ep-07b`, plus the changes marked NEW:

```
ep-08a/
  scripts/add-danny-diane.apex          NEW: adds Danny Reyes and Diane Foster (Standard User, Salesforce license)
  scripts/add-new-reps-inactive.apex    NEW, OPTIONAL: adds the shared login "New Reps", frozen and deactivated
  force-app/  config/  data/  scripts/   as in ep-07b
  README.md  TROUBLESHOOTING.md
```

## What changed in EP 8a

- **Danny Reyes and Diane Foster**, each their own user: **Standard User**, a **Salesforce** license, **no role**, time zone **America/Chicago**, **English (United States)**, **USD**. Their emails are `danny.reyes@example.com` and `diane.foster@example.com`: made up (`example.com` is reserved for examples), so no mail reaches anyone, and no welcome email is sent. Their usernames look like `danny.reyes.<a number>@kestrel.example`, with a number made up at the moment you run the script, because a username must be unique across every Salesforce org in the world.
- **New Reps** (optional script): the wrong first idea, one shared login for thirty people. It is **frozen and inactive**, **Standard User**, and takes no license. Never share a login: Salesforce's agreements don't allow it, and you can't tell who did what. The user exists only so your Users list matches the video's. **There is no Delete for a user**: you freeze, then deactivate.
- **Freeze or deactivate.** **Freeze** stops a user logging in **right now** and keeps their license. **Deactivate** gives the license back, and **can't be done to the default owner of leads** until you pick someone else in Setup, **Lead Settings**, **Default Lead Owner**. In your org that's you (Owen), so New Reps, Danny and Diane never block it.
- **Not changed:** every object, field, layout, page, profile, setting, permission set and record from `ep-07b`. Password Policies, Session Settings, Lead Settings and Login Access Policies stay as they were.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-07b` (`copy ep-07b to ep-08a`), then the episode's changes. Open the pull request or the second commit on GitHub: green lines are what episode 8a added. On your own computer: `git diff --no-index admin/ep-07b admin/ep-08a`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-07b`](../ep-07b/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 8a's three "Try it now" cards, in order. Open Setup from the gear at the top right. **Never click the Login link next to a user, and never open your own user's page.** A hands-on Trailhead org is different: see the note below.

1. **Make the shared login, freeze it, and watch the license count.** Setup, Quick Find `company`, **Company Information**, scroll down to **User Licenses**: **Salesforce** shows 5 · 3 · 2 (total, used, remaining). Then Quick Find `users`, **Users**, **New User**. First Name `New`, Last Name `Reps`, Email `newreps@example.com` (an example address). **Pick User License Salesforce first**: it may start on another license, and the Profile list follows the license. Profile **Standard User**. Change the Username to one nobody else in Salesforce has, for example add a long random number before the `@`. Leave "Generate new password and notify user immediately" ticked (the email goes to the example address), **Save**. Salesforce is now 4 of 5 used. Open **New Reps** (Users, click the name): there are Edit, Sharing, Reset Password, Login, Freeze and View Summary buttons, and **no Delete**. Click **Freeze**: no box appears and the button turns into **Unfreeze**. Company Information still says Salesforce 5 · 4 · 1 (it can take a while to refresh). *Freezing didn't give the license back: that's right.*
2. **Deactivate New Reps and get the license back.** **Users**, **Edit** next to New Reps, untick **Active**, **Save**, and click **OK** in Salesforce's box. New Reps' Active box is unticked in the list; Company Information says Salesforce 5 · 3 · 2 again. *"You cannot deactivate a user who is the default owner of leads"? See TROUBLESHOOTING.* Look at Setup, Quick Find `lead settings`, **Lead Settings**: the Default Lead Owner is you. Don't click Edit, and go back.
3. **Add Danny and Diane at once.** **Users**, **Add Multiple Users**. It says "Number of available Salesforce user licenses: 2". User License **Salesforce**, two rows: First `Danny`, Last `Reyes`, Email (User Name) a made-up unique address ending in `@example.com` that nobody else has, for example `danny.reyes.<a long random number>@example.com`, Profile **Standard User**; and `Diane`, `Foster` the same way. **Leave Role at `<None Specified>`**: Salesforce marks it with an asterisk but it saves empty. Untick "Generate passwords and notify user via email". **Save**. You're back on the Users list with no message. Company Information now says **Salesforce 5 · 5 · 0**. Open **User License** on **New User**: Salesforce is no longer in the list.

Then look at **Setup**, Quick Find `password`, **Password Policies**: the video reads the 90 days, 8 characters, alpha and numeric, 10 tries and 15 minutes aloud. **Cancel**; never Save it, it covers your own password. Don't open **Expire All Passwords**. On Danny's page, **Reset Password** is there; don't click it.

*The click paths were walked in a browser on 22 Dec 2026 as the admin, in one scratch org. The scripts and the folder below were tested on 23 Dec 2026 (see Tested).*

### A Trailhead hands-on org does differently

**Not walked in a Trailhead Playground** (tell us in the video's comments if a label differs on your screen). A hands-on org is a **Developer Edition** with **2 Salesforce licenses and 3 Salesforce Platform licenses** (the numbers shown on Setup, Company Information, User Licenses). Both Salesforce licenses are already used since episode 2 (you, and Tom), so **Salesforce isn't in the User License list at all**. New Reps, Danny and Diane can only be **Salesforce Platform** users, if a Platform seat is left, and Salesforce Platform users **can't open deals**. Add Multiple Users shows one row for each free seat of the license you pick. The scripts here stop with a clear message ("Not enough Salesforce licenses") rather than failing halfway.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder, deploy in two steps, assign, load, run the scripts and set the time zone, as below.
- **The org you already have** (your `kestrel` org from `ep-07b`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-08a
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
sf org open
```

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-08a`.) Everything up to `extend-px60-0388.apex` is `ep-07b`'s list, in the same order, and is explained in [`ep-07b`'s README](../ep-07b/README.md#deploy-it). This episode adds two lines:

- **`add-new-reps-inactive.apex`** (optional: leave it out if you'd rather not have the shared login). It adds New Reps, **frozen and inactive**, and prints `Added New Reps: frozen and inactive (1 login record frozen)`. Run it again and it prints `Already there, skipped: New Reps`.
- **`add-danny-diane.apex`** adds Danny Reyes and Diane Foster and prints `Added Danny Reyes` and `Added Diane Foster`. Run it again and it prints `Already there, skipped: Danny Reyes` and the same for Diane. If fewer than two Salesforce licenses are free, it stops first with `Not enough Salesforce licenses: ...`.

The scripts' messages are `USER_DEBUG` lines in the long log `sf apex run` prints. A script's own message never includes a username or password. Neither user has a password: nobody can log in as them until you reset it in Setup, which this episode doesn't do.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 7, part 2 (`ep-07b`). This episode has **nothing to deploy**: users aren't metadata. From **this** folder:

```bash
cd code-along/admin/ep-08a
sf config set target-org kestrel
sf apex run --file scripts/add-new-reps-inactive.apex
sf apex run --file scripts/add-danny-diane.apex
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **No deploy.** (If you run `sf project deploy start --ignore-conflicts` anyway, it succeeds and changes nothing you care about.)
- **Do the scripts only once, and only if you didn't do the by-clicks cards.** Both skip a user who is already there (same first and last name), so it's safe either way.
- **Never load `data/` into this org**, and don't run the other scripts: your org already has their work.
- If you did the by-clicks cards instead, you already have everything this folder makes.

### What a deploy can't do

- **A user's Freeze, Deactivate, Reset Password and Login.** The script makes New Reps frozen and inactive, but the lesson is the buttons: card 1 and 2 show them by clicks.
- **Add Multiple Users, Password Policies and Lead Settings.** They're Setup pages, not metadata. The script adds the same two users by code; card 3 shows the page.
- **A hands-on org's licenses.** A deploy can't give a Trailhead org more Salesforce licenses.

## What you should see

- **Setup, Company Information, User Licenses:** Salesforce **5 · 5 · 0**.
- **Setup, Users:** Danny Reyes and Diane Foster **active**, **Standard User**; New Reps **not active** (if you added it); Owen Hartley, Tom Ashworth and Lena Vogel as before. Everyone but you is on Standard User.
- **Setup, Lead Settings:** Default Lead Owner is you (Owen Hartley). Nothing else changed.
- **Setup, Users, New User, User License:** Salesforce isn't in the list: the org has none left.
- **Everything else:** as `ep-07b`.

> **Tested:** 23 Dec 2026, Salesforce CLI 2.138.6, two one-day scratch orgs on a Dev Hub, CLI only (nobody logged in as anyone, nothing was opened in a browser). **A new org** followed the new-org path to the end; **an org at the end of `ep-07b`** (built by `ep-07b`'s new-org path) took the existing-org path. Both ended the same, checked by queries: Danny Reyes and Diane Foster **active**, **Standard User**, no role, America/Chicago, `en_US`, USD, `example.com` emails; New Reps **inactive** with its login record frozen; **Salesforce 5 total, 5 used**; each script run a second time said `Already there, skipped`. The scratch org's licenses were read first: Salesforce 5 total, 3 used before the scripts, which is what the new-org path needs. **Not tested:** nothing was opened in a browser, so how Add Multiple Users looks and the click paths aren't checked here; nobody logged in as Danny, Diane or New Reps; **a Trailhead hands-on org (a Playground) was not walked**.
