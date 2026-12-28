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

**Look up!** A 🍙 appears in your menu bar, at the top right of your screen. Click
it and flip the switch to keep your Mac awake.

Don't see it in your Dock? That's normal. Onigiri lives only in your menu bar.

## AI agents

Let your AI agent keep your Mac awake while it works, and let it nap again when
it's done. Works with Claude Code, Codex, Gemini CLI and other agents that run on
your Mac. (Chat apps in a browser, such as ChatGPT on the web, can't use it: they
can't run anything on your Mac.)

### Set it up once (about a minute)

1. In Onigiri, open **Settings → Sessions → Use with AI Agents** and click
   **Copy Setup Prompt**.
2. Paste it into your agent.
3. Your agent asks you to run one command. Run it. (In Claude Code, type it in
   the chat with `!` in front. Anywhere else, paste it into Terminal.)

That's it, for every project and every chat. You don't repeat it.

### What setup does

Setup adds a short note, "Keeping the Mac awake", to each agent's global
instructions file: the file your agent reads at the start of every session.

| Agent | File setup writes to |
|---|---|
| Claude Code | `~/.claude/CLAUDE.md` |
| Codex | `~/.codex/AGENTS.md` |
| Gemini CLI | `~/.gemini/GEMINI.md` |

- **It only adds the note.** Everything else in those files stays as it is, and
  it backs up each file before changing it.
- **It tells you what it did,** for example `found Codex: added note to
  ~/.codex/AGENTS.md`.
- **Running it again is safe.** It says "already up to date" instead of adding a
  second note.
- **You run it, not your agent.** Changing an agent's own instructions is your
  call, so the setup prompt asks your agent to hand the command to you.
- **Using another agent** (Cursor, for example)? Paste the note from the
  [agent setup guide](AGENT_SETUP.md) into its global rules.

### What happens after

When a task looks long (a build, a test run, a download), your agent switches
Onigiri on. Onigiri naps again by itself when the task or the agent finishes, so
your Mac is never left awake by accident.

- **You stay in charge.** Clicking the menu bar icon, the switch or your keyboard
  shortcut always takes over.
- **Several agents at once?** Onigiri stays awake until every one is done.
- **Battery low?** If Battery Guard is on, agent requests are turned down.
- **Closing the lid** still sleeps the Mac, as usual.

### Agent commands

Your agent uses these. You can too, in Terminal.

| Command | What it does |
|---|---|
| `onigiri run -- <command>` | Run the command and stay awake until it finishes, then nap. Best for long tasks. |
| `onigiri on --while <pid>` | Stay awake while that process runs (up to 4 hours). |
| `onigiri on` | Stay awake for up to 4 hours. |
| `onigiri on --for <time>` | Stay awake for that long: `90m`, `2h`, `1h30m` (1 minute to 8 hours). |
| `onigiri status` | Say whether the Mac is being kept awake. |
| `onigiri setup` | Set up your AI agents. |
| `onigiri setup --undo` | Remove what setup added. |
| `onigiri help` | Show every command, with examples. |

Installed with Homebrew? `onigiri` works in Terminal as is. Dragged the app to
Applications? Use the full path, for example
`/Applications/Onigiri.app/Contents/Helpers/onigiri status`.

### Remove it

Run this in Terminal. It takes out only the note setup added:

```
/Applications/Onigiri.app/Contents/Helpers/onigiri setup --undo
```

Developers: exit codes, outputs and manual setup are in the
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
No, we do not collect any data at all. Onigiri doesn't change any of your
settings. It only asks macOS to stay awake while it's on. Once a day it checks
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
