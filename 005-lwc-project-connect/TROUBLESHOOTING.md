# Troubleshooting · video 5

Find what you see below. Each section says what you see, why, and what to do. Steps are for Windows first, then Mac, where they differ.

## No gear after the install

**What you see:** you pressed Install on the Salesforce Extension Pack, and the button never turns into a small gear (Manage).

**Why:** the pack is large, so it can take longer than ours, which took under a minute. We haven't tested what to do when it never finishes, so these are plain things to try, in order.

**Try this:**
1. Wait a few more minutes. Wi-Fi speed decides this.
2. Check you picked the right pack: **Salesforce Extension Pack**, from Salesforce. Not the one called "(Expanded)".
3. Close VS Code and open it again. Look at the pack's row in the Extensions view (Windows Ctrl+Shift+X, Mac Shift+Cmd+X).
4. If it still says Install, press Install again.
5. Still no gear? Ask in a comment (see "Still stuck?" at the end).

## Restricted Mode: "Authorize an Org" is missing

**What you see:** you type `SFDX` in the command palette and **SFDX: Authorize an Org** isn't in the list, or you see "No matching commands". "Restricted Mode" shows at the bottom left. A banner may say "Restricted Mode is intended for safe code browsing. Trust this folder to enable all features."

**Why:** Restricted Mode is a safe mode with fewer features. The Salesforce extension needs to run commands on your laptop, so VS Code switches it off until you trust the folder.

**Fix:**
1. Click **Restricted Mode** at the bottom left. A page opens with the heading "You are in Restricted Mode".
2. Click **Trust**. (The banner's **Manage** button gets you to the same page.)
3. The badge and banner go away. Open the command palette again (Windows Ctrl+Shift+P, Mac Shift+Cmd+P) and try again.

If VS Code asks "Do you trust the authors of the files in this folder?" instead, click **Yes, I trust the authors**. If you clicked "No, I don't trust the authors" by mistake, use the badge steps above.

## The red code-checker error comes back every time

**What you see:** after you trust the project, a red box says "To use this extension, first install the `code-analyzer` Salesforce CLI plugin…". It comes back each time the project opens.

**Why:** the pack includes a code checker that needs one extra plugin for the Salesforce CLI. It isn't installed yet. You don't need the checker for this playlist, so the error is harmless. It only means that checker's scans won't run.

**Fix (to stop it):**
1. Open a terminal in VS Code: Terminal › New Terminal.
2. Run this one command and wait for it to finish:

```bash
sf plugins install @salesforce/plugin-code-analyzer
```

3. Quit VS Code and open your project again. The red box should be gone.

Or just close the box each time with its ✕.

## A message about Java

**What you see:** a message saying "Unable to activate the Apex Language Server - Java runtime could not be located. Set one using the salesforcedx-vscode-apex.java.home VS Code setting." It shows after the project opens, not after the install. (A too-old Java says "Unsupported Java version". A Java without its tools says "Java binary javac not found at <folder>. Please check your Java installation.")

**Why:** the Apex part of the pack needs a JDK, version 11 or higher (we use 17 or higher, from video 4). It can't find yours. The folder must hold both `bin/java` and `bin/javac`, so a JRE alone doesn't work.

**Fix: tell VS Code where your JDK is.**
1. Find your JDK folder: the folder you installed Java into in video 4. Open it and check that it has a `bin` folder with `java` and `javac` inside. This is the path to use (the folder itself, not the `bin` folder).
2. Open Settings. Windows: File › Preferences › Settings (or Ctrl+,). Mac: Code › Settings › Settings (or Cmd+,).
3. In the search box at the top, type `salesforcedx-vscode-apex.java.home`.
4. Paste the JDK folder's path into the box.
   - On Windows, every backslash must be doubled. `C:\Folder\jdk` is written `C:\\Folder\\jdk`.
   - On a Mac, give the full path, starting with `/`. A short path that starts from the current folder is refused.
5. Reload VS Code: open the command palette (Windows Ctrl+Shift+P, Mac Shift+Cmd+P), type `Developer: Reload Window` and press Enter. Quitting and reopening VS Code works too.

If the message stays, comment under the video (see "Still stuck?").

## The time-out

**What you see:** after a wait, the terminal or Output panel says "The authentication session timed out. Please try again."

**Why:** the login only waits two minutes. The clock starts when you press Enter on the alias, not when the browser opens. Pausing the video doesn't stop it. Waiting for the emailed code can use it all up.

**Fix:**
1. Open your notes app first, with the username and password ready.
2. Run **SFDX: Authorize an Org** again (Windows Ctrl+Shift+P, Mac Shift+Cmd+P).
3. Choose **Project Default**, type `desk-org`, press Enter, and finish in the browser.

If the browser shows an error after Allow, such as "localhost refused to connect", the time ran out too. Run Authorize again.

## Port 1717

**What you see:** VS Code shows an error: "Could not authorize your org because local port 1717 is already in use. Close the process using that port, then try again." The CLI says "Cannot start the OAuth redirect server on port 1717."

**Why:** an earlier login is still waiting, or another program is using that port.

**Fix:**
1. Wait two minutes. A stuck login gives up by itself.
2. Quit VS Code, open it again and run **SFDX: Authorize an Org** once more.
3. Still the same? Free the port in a terminal.
   - Windows: run `netstat -ano | findstr :1717`. The last number on the line is the PID. Then run `taskkill /PID <PID> /F`, putting that number where `<PID>` is.
   - Mac: run `lsof -i :1717`. Find the number under PID. Then run `kill -9 <PID>`, putting that number where `<PID>` is.
4. Run **SFDX: Authorize an Org** again.

The error box has a **Show Output** button if you want more detail.

## Sandbox chosen by mistake

**What you see:** you chose **Sandbox** in the first list. The browser goes to test.salesforce.com, and your playground's username doesn't work there.

**Why:** Sandbox logs in at test.salesforce.com. Your Trailhead Playground logs in at login.salesforce.com. That's what **Project Default** uses.

**Fix:**
1. Close the browser tab.
2. Wait two minutes, or quit VS Code and open it again. The first try may still be waiting (see "Port 1717").
3. Run **SFDX: Authorize an Org** again. Choose **Project Default**.
4. Type `desk-org` as the alias.

We haven't seen the exact error that page shows. If you see one, comment under the video with its words.

## "No Orgs found"

**What you see:** you run `sf org list` and it says "No Orgs found."

**Why:** no org is connected on this laptop yet. The login failed, timed out or was cancelled.

**Fix:**
1. Look at the bottom of VS Code. If it says "No Default Org Set", the connection isn't made.
2. Run **SFDX: Authorize an Org** again, as in the README. Choose **Project Default** and type `desk-org`.
3. Make sure VS Code is open on your `miller-desk` folder and that you trusted it (see "Restricted Mode"). If the bar still says "No Default Org Set" after a good login, click it and pick `desk-org`.
4. Run `sf org list` again. You should see `desk-org` with Connected.

## The Overwrite question

**What you see:** while making the project, VS Code asks if you want to overwrite a folder that already exists, with an **Overwrite** button. The question names the folder `miller-desk`.

**Why:** you're making the project inside a folder that already has a `miller-desk` in it. Often it's because you ran Create Project twice.

**Fix:** choose **Cancel** and keep the first project. Open it with File › Open Recent › `miller-desk`. If you really want a fresh start, make the project inside a different, empty folder. Only choose Overwrite if you're sure nothing in the old folder matters.

## College Wi-Fi

**What you see:** you click Allow, and then the browser shows an error page headed "AuthCodeExchangeError". The terminal or VS Code may say "Invalid client credentials. Verify the OAuth client secret and ID. Error authenticating with auth code due to: …". Nothing about client credentials is actually wrong.

**Why:** the browser may reach Salesforce through your college's Wi-Fi settings while the Salesforce tool on your laptop cannot. We haven't tested this on a college network, so this is something to try, not a sure fix.

**Try this:**
1. Connect your laptop to your phone's hotspot.
2. Run **SFDX: Authorize an Org** again.
3. Commands that talk to your org later (like `sf org list`) may fail the same way on college Wi-Fi. Use the hotspot for those too.

Installing the pack takes several hundred MB, so use Wi-Fi for that if you can, not mobile data.

## Still stuck?

Comment under the video with:
- the exact error, copied word for word (or a screenshot);
- the video number (5);
- whether you use Windows or a Mac.

Never post your password or your username.
