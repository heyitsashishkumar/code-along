# 005 · Project and connect

The code at the end of **video 5** of *LWC & Apex from Zero: Code Along*, "Start Here: The Extension Pack, Your Project, and Connecting Your Org". Type it yourself first, then compare your files with these.

Something went wrong? Open [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

## What the video ends with

- The Salesforce Extension Pack is installed.
- The project `miller-desk` is open and trusted.
- Your playground from video 3 is authorized as `desk-org` and set as the project's default org. The bar at the bottom of VS Code shows `desk-org`.
- `sf org list` shows `desk-org` with the 🍁 mark, your username and the status Connected.

## What's in this folder

The project `miller-desk` exactly as `SFDX: Create Project` makes it (the Standard template), before any code of ours. Every video from here on adds to this one project.

`force-app/main/default/` is where your components and classes will go. VS Code makes its folders empty, and git can't keep empty folders, so they aren't shown here. They come back when you make your own project.

## Connect your org

Do this inside your `miller-desk` project. The command only shows once a Salesforce project is open and trusted.

1. Open your notes app first. Have your playground's username and password ready. You have about two minutes from the moment you press Enter on the alias until you press Allow.
2. Open the command palette: **Ctrl+Shift+P** on Windows, **Shift+Cmd+P** on a Mac.
3. Type `authorize an org` and choose **SFDX: Authorize an Org**. It's first in the list.
4. In the list, choose **Project Default**. (Never **Sandbox**.)
5. For the alias, type `desk-org` and press Enter. The two-minute clock starts now. Pausing the video does not stop it.
6. Your browser opens. Log in with your playground's username and password. Salesforce may email you a code. Type it in.
7. Check the username on the page that says "Allow Access?". It must be your playground's. Then click **Allow**.
8. Close the browser tab and go back to VS Code. The Output panel ends with "Successfully authorized org." and the bar at the bottom shows `desk-org`.

Ran out of time? Run **SFDX: Authorize an Org** again. Nothing is broken.

### The terminal way (optional)

You can do the same two steps in the terminal.

Make the project:

```bash
sf template generate project --name miller-desk
```

Then open that folder in VS Code and, in its terminal, connect your org:

```bash
sf org login web --alias desk-org --set-default
```

The terminal prints nothing while it waits for you in the browser. The same two-minute limit applies.

## The small task: try it first

Before video 6, do this yourself:

1. Quit VS Code and open it again. Empty? File › Open Recent › `miller-desk`.
2. Is `desk-org` at the bottom of the window?
3. Terminal › New Terminal. Run `sf org list`. Write down the alias and the status.
4. Open `sfdx-project.json`. What does its name line say?

You should end with: alias = ____, status = ____, name = ____.

Write your answers down before you scroll on. The answers are also at the start of video 6.

### The answers

Only look after you've tried it.

- alias = `desk-org` (with the 🍁 mark: it's your default org)
- status = `Connected`
- name = `miller-desk`

Your `sourceApiVersion` number in `sfdx-project.json` may differ from someone else's. That's fine.
