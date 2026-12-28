# Agent setup guide

How to let an AI agent (Claude Code, Codex, Gemini CLI, Cursor, or any agent that
can run a terminal command) keep your Mac awake with Onigiri, and let it nap again when
the work is done.

You stay in charge: clicking the menu bar icon, flipping the switch, setting a
Timer or pressing your keyboard shortcut always ends or takes over an agent's
session. Agents can only turn Onigiri on, turn their own session off, and check
status. They cannot change settings, and nothing is exposed to the network.

---

## 1. Install the `onigiri` command

Onigiri 3.1 or later includes the `onigiri` command.

- **Homebrew:** `brew install --cask onigiri`. The command is on your PATH
  automatically.
- **Downloaded the app and dragged it to Applications:** add it to your PATH once:

  ```sh
  sudo mkdir -p /usr/local/bin && sudo ln -sf /Applications/Onigiri.app/Contents/Helpers/onigiri /usr/local/bin/onigiri
  ```

Check it works:

```sh
onigiri status
```

You should see `resting`, or `resting (Onigiri is not running)`. Both are fine:
`on` and `run` start Onigiri in the background if it isn't running.

---

## 2. Commands

| Command | What it does |
|---|---|
| `onigiri on` | Stay awake for up to 4 hours (the default cap). |
| `onigiri on --for <time>` | Stay awake for that long: `90m`, `2h`, `1h30m`. 1m to 8h. |
| `onigiri on --while <pid>` | Stay awake until that process exits (up to 4h, or `--for`). |
| `onigiri run [--for <time>] -- <command>` | Run the command, stay awake until it finishes, then nap. Returns the command's own exit code. |
| `onigiri off` | End the session an agent started. |
| `onigiri status` | Say whether the Mac is being kept awake. |
| `onigiri setup` | Add the Onigiri note to your AI agents. You run this, not the agent. |
| `onigiri setup --undo` | Remove what `setup` added. |
| `onigiri help` | Show usage and examples. |

**Use `run` whenever you can.** The Mac stays awake for exactly as long as the
task runs, and if the task or the agent crashes, Onigiri still goes back to
resting. Nothing is left keeping the Mac awake by accident.

For tasks longer than 4 hours, give a time: `onigiri run --for 8h -- <command>`.

---

## 3. What the answers mean

Answers are one line. Results go to stdout, errors to stderr.

| Output | Meaning |
|---|---|
| `resting` | Not being kept awake. |
| `awake` / `awake, 1h 12m left` | Being kept awake (with time left, if there is an end). |
| `awake (already on, not changed)` | The user already turned Onigiri on; your request changed nothing. |
| `paused, battery low` | Battery-saving has paused Onigiri. |
| `left on: not started by an agent` | `off` refused: the user (or their schedule or Focus) turned it on, so it stays on. |
| `not started: battery is low` | Refused by battery-saving. `run` does **not** start the command in this case. |

| Exit code | Meaning |
|---|---|
| `0` | OK. |
| `1` | Other failure. |
| `2` | Bad usage (unknown command, bad time, no such process). The message includes an example. |
| `3` | Refused (battery low, or a session the user started). Not an error in your code: carry on, or tell the user. |
| `4` | Onigiri did not respond. |
| anything else (from `run`) | Your command's own exit code. |

---

## 4. Set up your agent (once, for every project)

Set this up once and it works in every project. You don't need to repeat it per
project or per chat.

### The easy way: paste this into your agent

**You** run `onigiri setup`, not your agent. The command adds the note below to
the global instructions file of Claude Code, Codex and Gemini CLI (whichever you
have). The prompt asks your agent to have you run it, and to leave those files
alone itself. After that, your agent will use Onigiri when the task needs it.

Any agent that can run commands on your Mac can follow the prompt. `setup`
covers Claude Code, Codex and Gemini CLI; for others, such as Cursor or GitHub
Copilot, paste the note below into their global instructions.
(Chat assistants in a browser, such as ChatGPT or Gemini on the web, can't run
commands on your Mac, so they can't use Onigiri. The prompt makes them say so
instead of pretending.)

In Onigiri, open **Settings → Sessions → Use with AI Agents → Copy Setup Prompt**,
or copy this, then paste it into your agent:

```text
Help me set up Onigiri on this Mac so you keep it awake while you work.
Onigiri is a menu bar app with a command-line tool at
/Applications/Onigiri.app/Contents/Helpers/onigiri

1. If you can't run commands on this Mac (for example you're a chat app in a
   browser), stop and tell me Onigiri needs an agent that runs in my terminal
   or code editor.
2. Don't run the setup command yourself, even if you're allowed to, and don't
   make its changes by hand. It adds a note to your global instructions file,
   so I run it.
3. Ask me to run this in my terminal (in Claude Code I can type it here with
   ! in front), then wait for me:
   /Applications/Onigiri.app/Contents/Helpers/onigiri setup
4. When I've run it, tell me in plain words what it printed. If I ran it in a
   terminal, ask me to paste the output.
```

You can also skip the prompt and run the command in your terminal (in Claude
Code, type it with `!` in front):

```sh
/Applications/Onigiri.app/Contents/Helpers/onigiri setup
```

It keeps everything already in your files, makes a `.onigiri-backup` copy before
it first changes one, and prints what it did. Running it again adds nothing
twice. A note you edited by hand is left as it is.

The section below shows the same note on its own, as a fallback if you'd rather
set it up by hand.

### The note (global instructions file)

This tells the agent Onigiri exists and when to use it. It goes in your
**global** instructions file so every project gets it:

- Claude Code: `~/.claude/CLAUDE.md`
- Codex: `~/.codex/AGENTS.md`
- Gemini CLI: `~/.gemini/GEMINI.md`
- Cursor: **Settings → Rules → User Rules** (paste it in by hand)
- Other agents: their global rules or instructions file

```markdown
## Keeping the Mac awake
Onigiri (`/Applications/Onigiri.app/Contents/Helpers/onigiri`) keeps this Mac awake.
- At the start of any task that may take more than a few minutes, run
  `/Applications/Onigiri.app/Contents/Helpers/onigiri on --while $PPID` once. If you're not sure how long it will take,
  switch it on anyway: it costs nothing and ends by itself. It keeps the Mac
  awake while you're running and stops by itself when you exit (up to 4
  hours; add `--for 8h` for longer).
- Wrap long single commands (builds, test suites, downloads) in
  `/Applications/Onigiri.app/Contents/Helpers/onigiri run -- <command>`.
- Don't run `/Applications/Onigiri.app/Contents/Helpers/onigiri off`. Sessions end by themselves, and `off` would also
  end other agents' sessions.
- Exit code 3 means the request was refused (battery low, or the user's own
  session). Carry on and mention it to the user.
- Run `/Applications/Onigiri.app/Contents/Helpers/onigiri help` for everything else.
```

### The hook (removed)

The Claude Code hook was removed. If you added it, delete it from
`~/.claude/settings.json`.

### Agents that run their own background process

If the agent already started a long process, tie Onigiri to it:

```sh
long-job &
onigiri on --while $!
```

### Screen-reading (computer-use) agents

The menu bar icon is labelled **Onigiri**, and its value is the current status:
`Resting... Toggle to wake!` or `Caffeinated! Toggle to snooze.` The switch in the
menu is labelled **Onigiri**. A computer-use agent can find and read these through
macOS accessibility instead of guessing from the emoji icon. Prefer the `onigiri`
command where the agent can run one.

### Turning it off again

Run this yourself, **before** you uninstall Onigiri:

```sh
/Applications/Onigiri.app/Contents/Helpers/onigiri setup --undo
```

It removes the note that `setup` added (and the hook an earlier version added)
and nothing else. If you set it up by hand, delete the note from your
instructions file. Nothing else is installed.

---

## 5. Good to know

- **Several agents at once:** Onigiri stays awake until every agent's session has
  ended. An agent's `onigiri off` ends all of them, which is why the note tells
  agents not to use it.
- **Closing the lid or pressing the power button still sleeps the Mac.** Onigiri
  only stops the Mac from dozing off by itself when it's left idle.
- **Battery-saving wins:** if the user's Battery Guard is on and the battery is
  low, agent requests are refused (exit 3).
- **Nothing is remembered:** agent sessions end if Onigiri quits, and Onigiri
  always starts resting.
