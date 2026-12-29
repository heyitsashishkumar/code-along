# ep-08b · Who gets in

The finished org for **The Accidental Admin, episode 8, part 2**. Start the episode from [`ep-08a`](../ep-08a/); this folder is what your org looks like at the end of part 2. The next episode (`ep-09`) starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Edition note:** like `ep-08a`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, all 5 used (you, Tom, Lena, Danny and Diane). This episode adds **no user** and changes no one's license.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`), which can never be switched off. That's fine in a scratch org. Never deploy this folder to a work org: **it also adds a trusted IP range to the org's Network Access.**

## What's in this folder

Everything from `ep-08a`, plus the changes marked NEW or CHANGED:

```
ep-08b/
  force-app/main/default/
    profiles/Kestrel Inside Sales        NEW: a profile for inside sales, with login hours, a login IP range and the MFA permission
    settings/Security.settings           CHANGED: Network Access gains the trusted range 203.0.113.0 to 203.0.113.255, "Chicago office"
    everything else                      as in ep-08a
  scripts/                               as in ep-08a (no new script: users aren't touched)
  README.md  TROUBLESHOOTING.md
```

## What changed in EP 8b

- **Kestrel Inside Sales**, a profile made from **Standard User** (a **Salesforce** license), with three things Standard User doesn't have:
  - **Login hours:** Monday to Friday **8:00 AM to 6:00 PM**. **Saturday and Sunday are 12:00 AM to 12:00 AM**: that is how Salesforce closes a day. A day left blank means **all day**, not closed. Login hours are set on a **profile**, never on a user, and are read in your org's **default time zone**.
  - **A login IP range:** **203.0.113.0** to **203.0.113.255**, described as "Chicago office". Once a profile has one, a login from **any other address is refused**, with no code to type. (203.0.113.x is a range reserved for documentation: it belongs to nobody.)
  - **The MFA permission** (Multi-Factor Authentication for User Interface Logins), so a pilot group can be asked for it without switching it on for everyone.
- **Network Access:** the same range as a **trusted IP range**, "Chicago office". A trusted range only **skips the new-device check** (the emailed code) and **blocks no one**. MFA is a different check, required for every employee login in a real company's org; Identity Verification's org-wide MFA box stays **off** in a practice org.
- **Nobody is on Kestrel Inside Sales.** In the video, Danny is moved onto it for the test and **moved back to Standard User** at the end. In this folder he is on **Standard User** and the profile is empty, so nothing locks you out. **Never put a login IP range or login hours on a profile you are on yourself**: Salesforce warns you for the range, and the hours would shut you out outside them.
- **Not changed:** System Administrator and Standard User, Session Settings, Password Policies, Lead Settings, Login Access Policies and Identity Verification's MFA box. Every user is as `ep-08a` left them.

> **The deployed profile is a trimmed clone.** Clicking **Clone** in Setup copies every permission Standard User has. A deploy can't clone: `Kestrel Inside Sales.profile-meta.xml` is a profile of its own that carries Standard User's trimmed copy in this folder (app visibility, the field permissions, page layouts, record types and the Installed Unit tab) plus the three things above. Use the clicks below if you want the full copy.

> **A deployed Kestrel Inside Sales has no access to Accounts.** A deployed profile starts with only five Read rows (like Minimum Access - Salesforce), and this folder's file carries no object permissions: tested 27 Dec 2026, the deployed profile has **5** object-permission rows where Standard User has **49**, and none for Accounts. Nobody is on the profile in this episode, so the story doesn't need them. If you want a Kestrel Inside Sales that can open Accounts, clone it by clicks (card 1), or deploy [`ep-09a`](../ep-09a/), whose profile files carry Standard User's 49 object permissions (Accounts Delete off).

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-08a` (`copy ep-08a to ep-08b`), then the episode's changes. Open the pull request or the second commit on GitHub: green lines are what episode 8b added. On your own computer: `git diff --no-index admin/ep-08a admin/ep-08b`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-08a`](../ep-08a/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 8b's four "Try it now" cards, in order. Open Setup from the gear at the top right. **Never open your own user's page, never change System Administrator, and never click a Login link.**

1. **Clone Standard User and give the clone its hours.** Setup, Quick Find `profiles`, **Profiles**, **Standard User**, **Clone**. Profile Name `Kestrel Inside Sales`, **Save**. On the new profile's page, **Login Hours** says "No login hours specified" and **Login IP Ranges** says "No login IP ranges specified. Users from any IP address are allowed to log in." Click **Edit** in **Login Hours**: the page says "All times are in" your org's time zone. Set Monday to Friday **8:00 AM** to **6:00 PM** and leave Saturday and Sunday at **--None--**, **Save**. The page now says **Sunday All Day** and **Saturday All Day**: a blank day is all day. **Edit** again and set Saturday and Sunday from **12:00 AM** to **12:00 AM**, **Save**: now "Sunday 12:00 AM ... 12:00 AM" and Saturday the same.
2. **Trust the office, then lock the profile to it.** Quick Find `network`, **Network Access**, **New**: Start IP Address `203.0.113.0`, End IP Address `203.0.113.255`, Description `Chicago office`, **Save**. Then Profiles, **Kestrel Inside Sales**, **Login IP Ranges**, **New**, the same range and description, **Save**: Salesforce says **Error: Invalid Data.** and warns that the range doesn't cover **your** address (it prints your own IP). Tick **Save this IP Range even though it does not cover my current IP address**, **Save**. *This is safe only because you aren't on this profile.*
3. **Look at MFA and the profile's permission.** Quick Find `identity`, **Identity Verification**: the box for multi-factor authentication is **off**. **Don't tick it** (you would be asked to register a method at your next login), and leave by the Setup breadcrumb. Then Profiles, **Kestrel Inside Sales**, **Edit**, find **Multi-Factor Authentication for User Interface Logins** under General User Permissions, tick it, **Save**.
4. **Test it with Danny, then put him back.** Users, **Edit** next to **Reyes, Danny** (check the page's name first), set Profile to **Kestrel Inside Sales**, **Save**. A login as Danny from any other address, or outside 8 to 6 on a weekday, is refused. Quick Find `login history`, **Login History**: every attempt is a row, with a Status that says why it failed (up to 20,000 rows, six months). **Setup Audit Trail** (Quick Find `audit`) lists setup changes instead. Then **Edit** Danny again and set Profile back to **Standard User**, **Save**. The row for Danny in Users still has **Edit | Login**: **don't click Login**.

**More on MFA, from Help:** the methods are passkeys, security keys, Salesforce Authenticator and other authenticator apps. If someone loses their phone, an admin can give them a **Temporary Verification Code** from the user's page (it expires in 1 to 24 hours).

*The click paths were walked in a browser on 22 Dec 2026 as the admin, in one scratch org. The profile and the Network Access range below were deployed and read back on 23 Dec 2026 (see Tested).*

### A Trailhead hands-on org does differently

**Not walked in a Trailhead Playground** (tell us in the video's comments if a label differs on your screen). There is **no free Salesforce license** after episode 2, so there may be no Danny or Diane, or a Danny on **Salesforce Platform**, who can't take a profile made from Standard User (Help: "The user license determines which profiles are available"). For card 4 use Tom (Standard User since episode 2b), **never your own user** (the profile would lock you out). Cloning a profile needs no free license. A new browser still gets the new-device code inside a trusted range there, and MFA isn't required in a Trailhead org, so leave Identity Verification's box unticked. Login History shows only your own logins.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder, deploy in two steps, assign, load, run the scripts and set the time zone, as below.
- **The org you already have** (your `kestrel` org from `ep-08a`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-08b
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

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-08b`.) Everything up to `extend-px60-0388.apex` is `ep-07b`'s list, explained in [`ep-07b`'s README](../ep-07b/README.md#deploy-it). The last two scripts are `ep-08a`'s ([its README](../ep-08a/README.md#deploy-it)): `add-new-reps-inactive.apex` (optional) adds the frozen, inactive shared login, and `add-danny-diane.apex` adds Danny Reyes and Diane Foster; each says `Already there, skipped` if you run it again. **This episode adds no line**: the new profile and the Network Access range are in `force-app/`, so the two deploys in steps 2 and 3 already carry them. The first deploy (`settings/`) brings the trusted range; the second brings the profile.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 8, part 1 (`ep-08a`). From **this** folder:

```bash
cd code-along/admin/ep-08b
sf config set target-org kestrel
sf project deploy start --ignore-conflicts
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Deploy** with `--ignore-conflicts`, because each folder is its own project. It ends with `Status: Succeeded`. The new profile and the Network Access range go in one deploy. **No script this time**: nobody is added or moved.
- **Never load `data/` into this org**, and don't run the scripts: your org already has their work.
- Did the by-clicks cards instead? You have the profile, its hours and range and the Network Access range already. Run the deploy only if you want this folder's exact settings: it finds the profile by name (`Kestrel Inside Sales`) and **replaces** its hours, range and permissions with this folder's, and **replaces your Network Access list** with the one range. Any other trusted range you added is lost. If Danny is still on Kestrel Inside Sales from card 4, move him back to Standard User first or leave him: either way the deploy works.

### What a deploy can't do

- **Cloning.** A deploy can't copy a profile: it creates **Kestrel Inside Sales** with Standard User's *trimmed* copy from this folder, not every permission Standard User has, and **no object permissions** beyond five Read rows (no Accounts). Card 1 clones the real one.
- **Moving Danny** (or anyone) to the profile and back, and **trying a login**. Users aren't metadata, and the test is a login that is refused. Card 4 shows the clicks. Nobody is on the new profile after a deploy.
- **Reading Login History and Setup Audit Trail.** They're Setup pages that show what happened. A deploy leaves nothing to see.
- **Ticking Identity Verification's MFA box**, and **the clone's profile page dates.** Neither is in this folder on purpose.
- **A different time zone for the login hours.** The hours are stored as minutes after midnight and read in your org's default time zone: change it and the same hours mean a different hour of the clock.
- **A hands-on org's licenses.** A deploy can't give a Trailhead org more Salesforce licenses.

## What you should see

- **Setup, Profiles:** **Kestrel Inside Sales**, license **Salesforce**. Its page: **Login Hours** Monday to Friday 8:00 AM to 6:00 PM, **Saturday and Sunday 12:00 AM to 12:00 AM**; **Login IP Ranges** 203.0.113.0 to 203.0.113.255, "Chicago office"; **Multi-Factor Authentication for User Interface Logins** ticked. **View Users** is empty.
- **Setup, Network Access:** one trusted range, 203.0.113.0 to 203.0.113.255, "Chicago office".
- **Setup, Users:** Danny Reyes and Diane Foster on **Standard User**, active; New Reps inactive; Salesforce still **5 · 5 · 0**.
- **Setup, Identity Verification:** the org-wide MFA box **off**. **System Administrator:** no login hours, no IP ranges.
- **Everything else:** as `ep-08a`.

> **Tested:** 23 Dec 2026, Salesforce CLI 2.138.6, three one-day scratch orgs on a Dev Hub, CLI only (nobody logged in as anyone; nothing was opened in a browser). **A new org** followed the new-org path to the end, including `ep-08a`'s two scripts. **Two orgs at the end of `ep-08a`** (one built by `ep-08a`'s new-org path, one by `ep-07b`'s path and then `ep-08a`'s existing-org path) took this folder's deploy. All three ended the same, checked by metadata retrieve and queries: the profile exists with license Salesforce and the MFA permission; its hours (Monday to Friday 480 to 1080 minutes after midnight, Saturday and Sunday 0 to 0, which the retrieve gives back as written) and its range 203.0.113.0 to 203.0.113.255; Network Access holds that one range; Danny and Diane on Standard User; Salesforce 5 · 5 · 0. Danny was moved onto Kestrel Inside Sales by an Apex update and back to Standard User, with no login. **Not tested:** nothing was opened in a browser, so the click paths, the warning on saving the range and what the hours look like on screen aren't checked here; **no login was tried**, so that the range and the hours refuse a user is Salesforce's Help, not seen here; **a Trailhead hands-on org (a Playground) was not walked**.
