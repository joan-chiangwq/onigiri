# Meet Onigiri 🍙

**Stay awake. Use Onigiri.** One-click to caffeinate, one-click to snooze.

Onigiri is the smallest possible macOS utility for keeping a Mac awake. It lives
quietly in the menu bar as a tiny rice ball. When you need your Mac to stay
awake, feed it a coffee. When you're done, let it nap.

🖥️ **Website:** https://joan-chiangwq.github.io/onigiri/

## Perfect for

- Developers running long builds, tests or downloads
- Creatives waiting for exports and renders
- Presenters who can't have their screen dim mid-talk
- Anyone who wants to close the lid and keep working
- Anyone who just wants their Mac to stay awake without fiddling with System Settings

## Install

### Homebrew

1. **Open Terminal.**
2. **Add the Onigiri catalog, trust it, and install.** Paste these into Terminal:

   ```
   brew tap joan-chiangwq/onigiri https://github.com/joan-chiangwq/onigiri
   brew trust joan-chiangwq/onigiri
   brew install --cask onigiri
   ```

   Homebrew asks you to trust catalogs from outside Homebrew, which is what the
   middle line does. If the download fails, run `brew update` and try again.
3. **Open Onigiri.** Find it in your Applications folder.

### Direct download

1. **[Download the latest version](https://github.com/joan-chiangwq/onigiri/releases/latest)**
   (the file under "Assets").
2. **Open the downloaded file** from your Downloads folder.
3. **Drag the Onigiri icon onto the Applications folder** in the window that opens.
4. **Open Onigiri** from your Applications folder. If your Mac asks "Are you sure
   you want to open it?", click Open. Onigiri is signed and checked by Apple. This
   is just a first-time prompt.

**Look up!** An 🍙 appears in your menu bar, at the top right of your screen. Click
it and flip the switch to keep your Mac awake.

Don't see it in your Dock? That's normal. Onigiri lives only in your menu bar.

## AI agents

Let your AI agent keep your Mac awake while it works, then nap when it's done.
Works with Claude Code and Codex, and with any agent that can run commands on
your Mac, such as Cursor. (Chat apps in a browser, such as ChatGPT on the web,
can't use it: they can't run anything on your Mac.)

**Updating from 3.1? Run `onigiri setup` again.** Agents now have to say why
they're keeping your Mac awake, and until you run setup again their requests are
turned down.

### Set it up once (about a minute)

1. In Onigiri, open **Settings → Sessions → Use with AI Agents** and click
   **Copy Setup Prompt**.
2. Paste it into your agent.
3. Your agent asks you to run one command. Run it. (In Claude Code, type it in
   the chat with `!` in front. Anywhere else, paste it into Terminal.)
4. Using Codex? Restart it afterwards.

That's it, for every project and every chat.

### What setup does

| Agent | What setup adds |
|---|---|
| Claude Code | A short note in `~/.claude/CLAUDE.md`, plus a hook that shows you a message in the chat each time Onigiri switches on |
| Codex | A short note in `~/.codex/AGENTS.md`, plus a rule that lets only Onigiri's commands through Codex's safety sandbox |
| Other agents (Cursor and others) | Nothing automatic. Paste the note from the [agent setup guide](AGENT_SETUP.md) into its global rules |

- **It only adds, never replaces.** Everything else in those files stays as it
  is, and it backs up each file first.
- **Running it again is safe.** It says "already up to date" instead of adding a
  second copy.
- **You run it, not your agent.** Changing an agent's own instructions is your
  call.

### What happens after

When a task looks long (a build, a test run, a download), your agent switches
Onigiri on and tells you why and when it ends, for example:

> 🍙 Onigiri is on: running the test suite. It ends when the command finishes, or after 4h at most.

- **It naps by itself** when the task or the agent finishes, so your Mac is never
  left awake by accident.
- **You stay in charge.** Clicking the menu bar icon, the switch or your keyboard
  shortcut always takes over.
- **Several agents at once?** Onigiri stays awake until every one is done.
- **Closing the lid doesn't stop the work.** Your Mac keeps running with the lid
  closed. It still sleeps if it gets too hot. On battery with another screen
  connected, it may still sleep due to macOS restrictions.
- **Battery low?** If Battery Guard is on, agent requests are turned down.

### Optional extras (Claude Code)

- `onigiri always`: keep your Mac awake whenever you're working with Claude Code,
  without the agent deciding. It ends 2 hours after Claude's last reply, or 4
  hours after your last message, at most. `onigiri always --undo` turns it off.
- `onigiri setup --status-bar`: see the reason and time left in Claude Code's
  status bar.

### Commands

Your agent uses most of these. You can too, in Terminal.

| Command | What it does |
|---|---|
| `onigiri run -- <command>` | Run the command, stay awake until it finishes, then nap. The command is the reason. Returns the command's own exit code. |
| `onigiri run --reason "<why>" --for <time> -- <command>` | The same, with your own reason, or a time limit for tasks longer than 4 hours. |
| `onigiri on --reason "<why>"` | Stay awake for up to 4 hours. Every request needs a reason. |
| `onigiri on --reason "<why>" --for <time>` | Stay awake for that long: `90m`, `2h`, `1h30m`. 1m to 8h. |
| `onigiri on --reason "<why>" --while <pid>` | Stay awake while that process runs, for example `$PPID` or `$!` (up to 4h, or `--for`). |
| `onigiri on --reason "<why>" --while agent` | Stay awake only while the agent asking is running. |
| `onigiri done --while agent` | The agent ends its own request when it's finished (or `--while <pid>`). |
| `onigiri off` | End every session agents started. Sessions you started stay on. |
| `onigiri status` | Say whether the Mac is being kept awake, and why. |
| `onigiri setup` | Set up your AI agents. You run this, not the agent. |
| `onigiri setup --status-bar` | Show the reason and time left in Claude Code's status bar (add `--add` if you already have one). |
| `onigiri always` | Stay awake whenever you use Claude Code (`onigiri always --undo` turns it off). |
| `onigiri setup --undo` | Remove everything `setup` added. |
| `onigiri help` | Show every command, with examples. |

Installed with Homebrew? `onigiri` works in Terminal as is. Dragged the app to
Applications? Use the full path, for example
`/Applications/Onigiri.app/Contents/Helpers/onigiri status`.

### Remove it

Run this in Terminal **before** you uninstall Onigiri. It takes out everything
setup added, and leaves your own settings as they are:

```
/Applications/Onigiri.app/Contents/Helpers/onigiri setup --undo
```

Developers: outputs, exit codes and manual setup are in the
[agent setup guide](AGENT_SETUP.md).

## FAQ

**Why did you build this?**
I kept forgetting to keep my Mac awake during downloads, presentations, and
long-running tasks. Every app I found was full of switches, menus, and settings.
So I built one that lives quietly in the menu bar as a tiny rice ball. Click once
when you need it. Click again when you don't.

**Does it use lots of battery?**
No. Onigiri itself uses almost no power. Keeping your screen on does use some
battery, so let it nap when you're done.

**Does it collect data?**
No, we do not collect any data at all. Onigiri only asks macOS to stay awake
while it's on. To keep working with the lid closed, it turns the Mac's lid-sleep
setting off while it's on, and puts it back when it naps, even if it crashes. Once a day it checks
for updates, which sends no personal information.

**How do I update it?**
You don't need to. Onigiri updates itself quietly.

## Installed Onigiri with Homebrew before?

If you installed from the old Homebrew catalog (`joan-chiangwq/homebrew-onigiri`),
it will eventually be deprecated. No date is set, and all updates now come from
`joan-chiangwq/onigiri`. Run this once to switch; your settings are kept:

```
brew update && brew untap --force joan-chiangwq/onigiri && brew tap joan-chiangwq/onigiri https://github.com/joan-chiangwq/onigiri && brew trust joan-chiangwq/onigiri && brew install --cask onigiri
```

Skipping it is safe for now. The app keeps updating itself either way.
