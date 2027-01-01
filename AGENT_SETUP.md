# Agent setup guide

How to let an AI agent (Claude Code, Codex, Cursor, or any agent that
can run a terminal command) keep your Mac awake with Onigiri, and let it nap again when
the work is done.

Whenever an agent keeps the Mac awake you are told that it is on, why, and for
how long.

You stay in charge: clicking the menu bar icon, flipping the switch, setting a
Timer or pressing your keyboard shortcut always ends or takes over an agent's
session. Agents can only turn Onigiri on, end their requests, and check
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

**After updating Onigiri, run `onigiri setup` again.** Every request now needs a
reason, and an agent with the older note is refused until it has the new one.

---

## 2. Commands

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

**Every request needs a reason**, from agents, scripts and people alike. It is one
line of up to 80 characters. For `run` the command is the reason (`running npm
test`); `--reason` says it in your own words instead. Only the program name and at
most one plain word are taken from a command, but that cannot rule out showing
something private: use `--reason` for commands that carry secrets.

**Use `run` whenever you can.** The Mac stays awake for exactly as long as the
task runs, and if the task or the agent crashes, Onigiri still goes back to
resting. Nothing is left keeping the Mac awake by accident.

For tasks longer than 4 hours, give a time: `onigiri run --for 8h -- <command>`.

---

## 3. What the answers mean

Results go to stdout, errors to stderr. `run` prints everything of Onigiri's to
stderr, so your command's output stays clean.

| Output | Meaning |
|---|---|
| `resting` | Not being kept awake. |
| `awake, 3h 46m left: running the test suite` | Being kept awake, with the time left and why. `(+1 more)` means there are other requests too. |
| `awake (already on, not changed)` | The user already turned Onigiri on; your request changed nothing. |
| `paused, battery low` | Battery-saving has paused Onigiri. |
| `left on: not started by an agent` | `off` refused: the user (or their schedule or Focus) turned it on, so it stays on. |
| `not started: battery is low` | Refused by battery-saving. `run` does **not** start the command in this case. |
| `not started: ... needs a reason` | Add `--reason` and try again. |
| `not started: you switched Onigiri off for this session` | With `always` on, you switched Onigiri off, so the agent's `on` is refused. |

A switch-on also gets one sentence to pass on to you, such as:

`🍙 Onigiri is on, even with the lid closed: running the test suite. It ends when the command finishes, or after 4h at most.`

| Exit code | Meaning |
|---|---|
| `0` | OK. |
| `1` | Other failure. |
| `2` | Bad usage or no reason (unknown command, bad time, no such process). The message includes an example. |
| `3` | Refused (battery low, a session the user started, or switched off by the user). Not an error in your code: carry on, or tell the user. |
| `4` | Onigiri did not respond. |
| anything else (from `run`) | Your command's own exit code. |

---

## 4. Set up your agent (once, for every project)

Set this up once and it works in every project. You don't need to repeat it per
project or per chat.

### The easy way: paste this into your agent

**You** run `onigiri setup`, not your agent. The command adds the note below to
the global instructions file of Claude Code and Codex (whichever you
have), and the message hook to Claude Code. The prompt asks your agent to have you run it, and to leave those files
alone itself. After that, your agent will use Onigiri when the task needs it.

Any agent that can run commands on your Mac can follow the prompt. `setup`
covers Claude Code and Codex; for others, such as Cursor or GitHub
Copilot, paste the note below into their global instructions.
(Chat assistants in a browser, such as ChatGPT on the web, can't run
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

Codex runs its commands in a sandbox that blocks them from reaching Onigiri. So
for Codex, setup also adds a rule, `~/.codex/rules/onigiri.rules`, that lets only
Onigiri's `on`, `done`, `status` and `help` through. They switch Onigiri on or
off and cannot run anything else: everything else Codex runs stays in its
sandbox, and so does Onigiri's `run`, which Codex skips in favour of `on` and
`done`. Restart Codex after setup.

The section below shows the same note on its own, as a fallback if you'd rather
set it up by hand.

### The note (global instructions file)

This tells the agent Onigiri exists and when to use it. It goes in your
**global** instructions file so every project gets it:

- Claude Code: `~/.claude/CLAUDE.md`
- Codex: `~/.codex/AGENTS.md`
- Cursor: **Settings → Rules → User Rules** (paste it in by hand)
- Other agents: their global rules or instructions file

```markdown
## Keeping the Mac awake
Onigiri (`/Applications/Onigiri.app/Contents/Helpers/onigiri`) keeps this Mac awake.
- At the start of each task that may take more than a few minutes, or if you're
  not sure, run `/Applications/Onigiri.app/Contents/Helpers/onigiri on --reason "<what you are doing>" --while agent`. It
  keeps the Mac awake while you're running, for up to 4 hours (add `--for 8h`
  for longer).
- When the whole task is finished, run `/Applications/Onigiri.app/Contents/Helpers/onigiri done --while agent`. If you are a
  sub-agent, don't; the main agent does it.
- Run long single commands (builds, test suites, downloads) in the background as
  `/Applications/Onigiri.app/Contents/Helpers/onigiri run -- <command>`, and read the first output straight away. In Codex,
  use `on` and `done` instead.
- Every time you switch Onigiri on, you MUST give a reason (for `run`, the command
  is the reason) and tell the user in your next message, before continuing:
  "🍙 Onigiri is on: [why]. It ends [when], or after [time limit] at most." Never
  switch it on silently. This applies to both `on` and `run`. Use the sentence
  Onigiri replies with, even if Onigiri also shows it in the chat.
  One exception: you already told the user the same reason for work that is still
  running.
- If Onigiri replies that it was already on, is not on or is paused, tell the
  user that.
- Don't run `/Applications/Onigiri.app/Contents/Helpers/onigiri off`. Sessions end by themselves, and `off` would also end
  other agents' sessions.
- If Onigiri replies `not started`, it refused. If it asks for a reason, give one
  and try again. Otherwise don't retry Onigiri: tell the user and carry on. If it
  was a `run`, the command did not run, so run it without Onigiri.
- The user runs `/Applications/Onigiri.app/Contents/Helpers/onigiri setup` and `/Applications/Onigiri.app/Contents/Helpers/onigiri always`, never you.
- Run `/Applications/Onigiri.app/Contents/Helpers/onigiri help` for everything else.
```

Pasted the note by hand? Replace your old one with this one, using your own path
to `onigiri` if the app is not in Applications.

### The message hook (Claude Code)

`setup` adds three hooks to `~/.claude/settings.json`. They only report: they
never switch Onigiri on. When this session switches Onigiri on, the sentence is
posted in the chat, once. Where that is not proven to show (including Remote
Control), Claude says it instead. Cloud sessions don't run on your Mac and are not
covered.

### Status bar (optional, Claude Code in a terminal)

```sh
onigiri setup --status-bar
```

Shows `🍙 running the test suite, 3h 46m left` while an agent's request is keeping
the Mac awake, and nothing when resting. If you already have a status bar it is
left as it is; `onigiri setup --status-bar --add` is your permission to add
Onigiri's part to it. It never replaces yours.

### Always on while you use Claude Code (optional)

```sh
onigiri always
```

Run `onigiri setup` first. Then each message you send switches Onigiri on, with no
decision by the agent. It ends when Claude Code closes, 2 hours after Claude
finishes replying with no new message, or 4 hours after your last message,
whichever is first. The same rules end the agent's own `on` requests tied to
Claude Code; a `run` command, a watched job or an explicit `--for` keeps its own
end. It never opens Onigiri: if you quit it, it stays quit.

If you switch Onigiri off (icon, switch, shortcut or `onigiri off`), it stays off
for the Claude Code sessions it was keeping awake. The agent's `run` still runs
your command, without keeping the Mac awake. A new session starts fresh.

`onigiri always --undo` turns it off.

### Agents that run their own background process

If the agent already started a long process, tie Onigiri to it:

```sh
long-job &
onigiri on --reason "running the long job" --while $!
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

It removes everything Onigiri added: the note, the message hook, `always`, its
part of your status bar, the Codex rule and the hook an earlier version added. Your own settings
are left as they are. If you set it up by hand, delete the note from your
instructions file. If you already deleted the app, the hooks and status bar do
nothing.

---

## 5. Good to know

- **Several agents at once:** Onigiri stays awake until every agent's request has
  ended. `onigiri off` ends all of them, which is why the note tells agents to use
  `done` instead.
- **Closing the lid doesn't stop the work** while Onigiri is on, unless the Mac
  gets too hot. With another screen connected the Mac may still sleep, so the
  message then leaves out "even with the lid closed". Pressing the power button still sleeps it.
- **Battery-saving wins:** if the user's Battery Guard is on and the battery is
  low, agent requests are refused (exit 3).
- **Nothing is remembered:** reasons and agent sessions are gone when Onigiri quits, and Onigiri
  always starts resting.
