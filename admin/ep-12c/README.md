# ep-12c · Who keeps the deal?

The finished org for **The Accidental Admin, episode 12, part 3**. Start the episode from [`ep-12b`](../ep-12b/); this folder is what your org looks like at the end of part 3, **the end of episode 12**. The next episode starts from here. Stuck on an error? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> **Draft:** the episode's script is draft 1 and the owner hasn't approved it yet. This folder follows the draft; a label, a name or a step may change.

> **Edition note:** like `ep-12b`, the video's org and yours are **Enterprise Edition**, with **5 Salesforce licenses**, all 5 used (you, Tom, Lena, Danny and Diane). This episode adds **no user**.

> **One way only:** this folder still turns on **multiple currencies** (from `ep-02a`) and still adds a **trusted IP range** to the org's Network Access (from `ep-08b`). Fine in a scratch org. Never deploy this folder to a work org.

> **Switched on for good:** this folder turns on **Team Selling** (opportunity teams) and **Account Teams**. Salesforce Help says switching either off later **deletes every team** of that kind. Don't switch them off. And **never run an older folder's `give-deals-their-owners.apex` after this one**: it gives the pumps deal back to Danny.

## What's in this folder

**A copy of [`ep-12b`](../ep-12b/) plus two switches, three page layouts, four scripts and this README and TROUBLESHOOTING.**

```
ep-12c/
  force-app/main/default/settings/Opportunity.settings...   NEW: Team Selling on (opportunity teams)
  force-app/main/default/settings/Account.settings...       NEW: Account Teams on
  force-app/main/default/layouts/Opportunity-Opportunity Layout...   NEW: with the Opportunity Team list
  force-app/main/default/layouts/Account-Account Layout, Account-Dealer Account Layout   CHANGED: with the Account Team list
  scripts/give-pumps-deal-to-diane.apex       NEW: the pumps deal's new owner
  scripts/add-pumps-deal-team.apex            NEW: Danny and Tom on the deal's team
  scripts/share-pumps-deal-with-tom.apex      NEW: Tom's manual share, made again
  scripts/add-tom-to-brookfield-team.apex     NEW: Tom on Brookfield's account team
  scripts/give-deals-their-owners.apex        CHANGED: leaves the pumps deal with Diane
  force-app/ (the rest), data/, config/, other scripts   as in ep-12b
  README.md  TROUBLESHOOTING.md               NEW: what part 3 changed and its click cards
```

## What changed in EP 12c

- **Team Selling and Account Teams are on, for good** (a deploy switches them on). The team lists are on three page layouts: **Opportunity Layout** (the **Opportunity Team** list), **Account Layout** and **Dealer Account Layout** (the **Account Team** list). In the video each is a click: **Enable Team Selling**, **Enable Account Teams**, and the **Page Layout Selection** boxes.
- **The pumps deal is Diane's.** **Brookfield Water - pumps** moves from **Danny Reyes** to **Diane Foster** (Short 14's story: "I took the deal from Danny. It's big now."). It is her deal from now on.
- **The deal's team.** **Danny Reyes**: Team Role **Sales Rep**, Opportunity Access **Read/Write**. **Tom Ashworth**: Team Role **Pre-Sales Consultant** (the closest of the seven default team roles), Opportunity Access **Read Only**.
- **Tom's manual share, made again.** The deal is **shared by hand with Tom Ashworth, Read Only** (row cause **Manual**). Danny shared it with Tom the Friday before (story only); by default **changing the owner deletes manual shares**, which is why the script runs after the owner change. A team can stay when the owner changes (pick **Keep Opportunity Team**).
- **Tom on Brookfield's account team.** Team Role **Pre-Sales Consultant**, Account Access **Read/Write**, Case Access **Read Only**, Opportunity Access **Private**. Part 1's rule gave him Read; the team gives him more, and Salesforce "always applies the highest level of access from any source".
- **What it leaves** (the CLI check, below): **Tom** reads and edits **Brookfield Water**, reads **the pumps deal**, still can't see **Midway** or **Lakeside**, and has full access to the queue's case as a member of the queue (the queue owns it, Tom doesn't). **Danny** reads and edits the pumps deal (no delete) through its team and reads Brookfield again. **Diane** owns the deal. **Lena** still sees no Chicago account.
- **Not changed:** every org-wide default, every Grant Access Using Hierarchies box, **Manager Groups**, **Keep manual shares when transferring records** (unticked), the role **Head of Service, Manchester**, the group, the rule, the queue and its case, every profile, permission set and user, **System Administrator**, every login setting. Lakeside and Pennine's deals keep their owners.

## See the changes on GitHub

This folder was added in two commits: a plain copy of `ep-12b` (`copy ep-12b to ep-12c`), then everything above. Open the pull request or the second commit on GitHub to see only what part 3 added. On your own computer: `git diff --no-index admin/ep-12b admin/ep-12c`.

## By clicks (no code, nothing to deploy)

Finished the clicks of [`ep-12b`](../ep-12b/README.md#by-clicks-no-code-nothing-to-deploy)? Then do episode 12c's three cards, in order. Open Setup from the gear at the top right. **Never open your own user's page, never change System Administrator, and never click a Login link.** In the video Owen shares the deal with Tom first (Danny's Friday share), then moves it to Diane and shares it again; **do all three**, in this order, so you see the share go.

1. **Share the pumps deal with Tom, change its owner to Diane, then share it again.**
   - **App Launcher**, **Opportunities**, the list view picker, **All Opportunities**, **Brookfield Water - pumps**. (The Kestrel Service app has no Opportunities tab.)
   - **Show more actions**, **Sharing** (not **Sharing Hierarchy**, just below it). In the **Share** dialog: **User**, **Tom Ashworth**, **Opportunity Access: Read Only**, **Save**. The toast says `Record share data for Tom Ashworth was created.`
   - **Show more actions**, **Change Owner**, **Diane Foster**, leave "Send notification email" unticked, **Submit**. Then **Show more actions**, **Sharing Hierarchy**: Tom is no longer on the list through a manual share (change the owner, and by default, the manual shares go; the Share dialog itself doesn't list who has a share).
   - **Show more actions**, **Sharing**, **User**, **Tom Ashworth**, **Read Only**, **Save**, again.
2. **Switch on Team Selling, then put Danny and Tom on the deal's team.**
   - Setup, Quick Find `Opportunity Team`, **Opportunity Team Settings**, **Enable Team Selling**, **Save**. Under **Page Layout Selection**, tick **Opportunity Layout**, **Save**.
   - **Brookfield Water - pumps**, **Opportunity Team** (the last related list; scroll to it), **Add Opportunity Team Members** (in the list's ▾ menu if you don't see it). Row 1: **Danny Reyes**, Team Role **Sales Rep**, Opportunity Access **Read/Write**. Row 2: **Tom Ashworth**, Team Role **Pre-Sales Consultant**, **Read Only**. **Save**.
3. **Switch on account teams, then add Tom to Brookfield's team.**
   - Setup, Quick Find `Account Teams`, **Account Teams**, **Enable Account Teams**, tick **Account Teams Enabled**, **Save**. Tick **Account Layout** and **Dealer Account Layout**, **Save**.
   - **Brookfield Water**, **Account Team**, **Add Team Members**: **Tom Ashworth**, Team Role **Pre-Sales Consultant**, **Account Access: Read/Write**, **Case Access: Read Only**, **Opportunity Access: Private**, **Save**.
   - Optional: **Show more actions**, **Sharing Hierarchy**, **View** beside Tom: the rule's row and the account team's row.

*The click paths in this README follow the script's draft 1 and a click walk by the script's authors (by command, not by browser). The folder's own tests were CLI only (see Tested).*

### A Trailhead hands-on org does differently

**Not walked in a Trailhead Playground.** What the channel's Playground showed when it was only looked at (not clicked in), and what follows from it:

- **If your accounts aren't Private yet** (part 1's card 1 makes them Private): Account and Opportunity are Public Read/Write in a hands-on org, so a manual share or a team **adds nothing you can see** there (the **Sharing** item still shows). Help: a share or a team member never gives less than the default.
- **Teams are off there** (the same two switches, in cards 2 and 3, should work; not walked), and there is **no public group or queue**.
- **Two Salesforce licenses, one used**, so you have at most the one extra user episode 11's card offered, and **no Danny, Diane or Tom**. Each card runs on that extra user if you made one: share any deal you own with them and read the toast; put them on any deal's team or any account's team. If you made none, watch.
- **Your account layouts may differ** from Account Layout and Dealer Account Layout, so the **Page Layout Selection** list may show other names.

## Deploy it

Do the one-time setup from the setup video first (Dev Hub, the CLI, `sf org login web --set-default-dev-hub --alias my-devhub` in your home folder, and this repo). Then pick a path.

**Two paths. Pick one.**

- **A new org:** create it from this folder and run the steps below (they are `ep-12b`'s, plus four lines at the end).
- **The org you already have** (your `kestrel` org at the end of `ep-12b`): see "The org you already have", further down.

For a **new org**, from this folder:

```bash
cd code-along/admin/ep-12c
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
sf org open
```

(For a ZIP download the first line is `cd Downloads/code-along-main/admin/ep-12c`.) Every line down to `untick-queue-hierarchy` is `ep-12b`'s list ([its README](../ep-12b/README.md#deploy-it)), and the deploy now also switches the two team features on and brings the three layouts. **The last four are new, and their order matters:** the deal changes owner **before** it is shared and before the team is added (an owner change deletes a manual share). Each script says `Already there, skipped` if you run it again. **`give-deals-their-owners.apex` runs once, in the middle of the list; never run it again afterwards.**

If `give-danny-contract-reps` says `Outdated`, wait a few seconds and run it again.

Already have a `kestrel` org? A new one with the same alias takes over the name. Delete the old one first if you don't need it: `sf org delete scratch --target-org kestrel --no-prompt`.

### The org you already have

Your `kestrel` org is at the end of episode 12, part 2 (`ep-12b`). From **this** folder:

```bash
cd code-along/admin/ep-12c
sf config set target-org kestrel
sf project deploy start --ignore-conflicts --source-dir force-app/main/default/settings
sf project deploy start --ignore-conflicts
sf apex run --file scripts/give-pumps-deal-to-diane.apex
sf apex run --file scripts/add-pumps-deal-team.apex
sf apex run --file scripts/share-pumps-deal-with-tom.apex
sf apex run --file scripts/add-tom-to-brookfield-team.apex
```

- **`sf config set target-org kestrel`** tells the CLI which org to use **in this folder**. Without it every command here stops with `No default environment found`. Do it once per folder.
- **Two deploys, in this order, with `--ignore-conflicts`** (each folder is its own project). The first switches Team Selling and Account Teams on (no recalculation to wait for). The second brings the three layouts, which then show the team lists. **Don't do it in one deploy:** with Team Selling still off, Salesforce saves **Opportunity Layout** without its **Opportunity Team** list and says nothing, and deploying again says `Nothing to deploy`. If that happened to you, see TROUBLESHOOTING.
- **The four scripts, in this order.** The owner moves first, then the team, then the share; each finds its people and its deal by name and skips what is already there.
- **Done the cards by clicks already?** Then the deploy says `Succeeded`, and the scripts say `Already there, skipped`. The deploy overwrites those three layouts with this folder's versions, so a layout you changed by hand is replaced.
- **Not on `ep-12b` yet** (your org is at the end of `ep-12a`)? Do `ep-12b`'s existing-org steps first.

### What a deploy can't do

- **Danny's Friday share and Diane taking the deal.** Story: the video's Monday morning. The folder starts at its end: the deal is Diane's, and Tom's share is made again.
- **Team members and the manual share.** They are records, so scripts add them; in the video each is a dialog.
- **Watching the deal vanish from Tom's list.** That needs Tom to look, and nobody logs in as anyone; read his access with `scripts/check-access.apex` instead.
- **The "Keep manual shares when transferring records" box.** It is Setup only (Sharing Settings, Edit), and stays unticked, which is why the owner change deleted the share.
- **A hands-on org's licenses and sample roles.** A deploy can't give a Trailhead org more Salesforce licenses, and this folder can't be deployed there.

## What you should see

- **Setup, Opportunity Team Settings:** **Enable Team Selling** ticked. **Account Teams:** **Account Teams Enabled** ticked.
- **Brookfield Water - pumps:** **Opportunity Owner: Diane Foster**. **Opportunity Team** list: **Danny Reyes** (Sales Rep, Read/Write) and **Tom Ashworth** (Pre-Sales Consultant, Read Only). **Show more actions**, **Sharing Hierarchy**, **View** beside Tom: a team row and a manual share (`OpportunityShare` row cause **Manual**, Read). The **Sharing** dialog itself doesn't list who has a share.
- **Brookfield Water, Account Team:** **Tom Ashworth**, Pre-Sales Consultant, Account Read/Write, Case Read Only, Opportunity Private.
- **Everything else as `ep-12b`:** accounts Private, the group, the field and the one rule (**Manchester-supported accounts**), Midway Cold Storage, the queue **Manchester Cases** and its case, Tom's role at Opportunity Access view, Salesforce 5 · 5 · 0.
- **Who can read what** (`sf apex run --file scripts/check-access.apex`): **Tom** **EDIT** on Brookfield, none on Midway, **READ** on the pumps deal, none on Lakeside, **READ** on Pennine's deal, **EDIT** (All) on the queue's case; **Danny** **READ** on Brookfield, **EDIT** (Edit, not All: no delete) on the pumps deal, none on Lakeside and the case; **Diane** **READ** on Brookfield, **EDIT** (All) on the pumps deal and Lakeside; **Lena** none on everything. In the share rows (`OpportunityShare` on the pumps deal): Diane **Owner**, Tom **Team** and **Manual** (both Read), Danny **Team** (Edit).

> **Tested:** 24 Dec 2026, Salesforce CLI 2.138.6, one-day Enterprise scratch orgs on a Dev Hub, CLI only (nobody logged in as anyone; nothing was opened in a browser). **A new org** followed the new-org path to the end. **An org built new from `ep-12a`, taken through `ep-12b`'s existing-org path** took this folder's existing-org path (round 1 used one deploy; round 2 found that one deploy with Team Selling still off saves Opportunity Layout without its Opportunity Team list, so the path now deploys the settings first, then the folder, then the four scripts). A second run of each script said `Already there, skipped`. The two orgs were compared by `scripts/check-access.apex` and read back by SOQL. Before the scripts, in the `ep-12b` org, Tom had none on the pumps deal and Danny owned it; after them: access (UserRecordAccess) **Tom** EDIT on Brookfield, none on Midway and Lakeside, READ on the pumps deal; **Danny** READ on Brookfield, EDIT (Edit) on the pumps deal; **Diane** EDIT (All) on the pumps deal and Lakeside; **Lena** none on everything; Salesforce 5 · 5. The share rows (AccountShare and OpportunityShare) were as listed above. In a one-day test org the owner change was seen to delete Tom's manual share (the video's Short 14), and the share made again was Read, row cause Manual. **Not tested:** the Setup clicks (Opportunity Team Settings, Account Teams, the Page Layout Selection boxes, the Sharing and Change Owner dialogs, the team dialogs, the Sharing Hierarchy) by browser, a login as anyone (so Tom's own list was never opened), and a Trailhead hands-on org (a Playground).
