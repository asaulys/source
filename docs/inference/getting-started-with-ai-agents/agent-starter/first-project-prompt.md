# Prompts for your first projects

Copy one prompt at a time. They work in Claude Code, Codex and Antigravity, once
superpowers is installed. Part 3 of the guide shows each project in full.

Prompts 1 to 3 cover research only. When it's done, carry on in this order:

1. Run the **source check** in a fresh session.
2. Type: `Use brainstorming to design this from research.md. Ask me one question at a time.`
3. Approve the design. superpowers then writes the plan. If it doesn't, type:
   `Use writing-plans to turn the approved design into a plan.`
4. Run the **plan check** in a fresh session.
5. Approve the plan, and let the agent build it.
6. Run the **final check**, then try the result yourself.

---

## Prompt 1: Hindsight (full route, step 10.3, Example C)

Run it in `projects\hindsight-setup\`. Set your key first.

```
I want to run Hindsight on this Windows PC as shared memory for Claude Code
and Codex. Research only: don't design or install anything yet. Use
Hindsight's official docs and GitHub repo, and open each page. Find out: how
to install and start it on Windows without Docker, which settings it needs
for Anthropic, how to check it's healthy, where it keeps its data, how to back
up and restore, how to connect Claude Code and Codex, and how to remove it
all. Save research.md with one row per claim: the claim, a link, and the
version or date. Mark anything you can't confirm as NOT VERIFIED. My API key
is already in an environment variable. Never print it. Then commit.
```

When you get to the plan, tell the agent:

```
Mark the backup script task "for Codex" and leave it for later. Keep backups
out of git.
```

Using your ChatGPT plan instead of a key? Add this to the prompt:
`Use Hindsight's chatgpt provider, not Anthropic, and no API key.`

---

## Prompt 2: Disk-space check (both routes, Example A)

Make the folder first, then start your agent in it:

```powershell
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\projects\disk-check" | Out-Null
Set-Location -LiteralPath "$env:USERPROFILE\projects\disk-check"
git init -b main
```

```
I want a PowerShell script that shows free space on this PC's local drives
and flags any that are low. Research only: don't design or build anything yet.
Use official Microsoft docs, and open each page. Save research.md with one row
per claim: the claim, a link, and the version or date it applies to. Mark
anything you can't confirm as NOT VERIFIED. Then commit it.
```

---

## Prompt 3: Your own project (section 11)

Replace everything in [brackets].

```
I want [the result you want, not the steps to get there].
It's for [who will use it], on [which computer or system].
It's done when [something you can see or test].
Don't touch [what must stay as it is].

Research only: don't design or build anything yet. Use official docs first,
and open each page. Save research.md with one row per claim: the claim, a
link, and the version or date it applies to. Mark anything you can't confirm
as NOT VERIFIED. If anything I wrote is unclear, ask me before you start.
Then commit it.
```

Example of the first four lines:

```
I want to know each morning whether last night's backups worked.
It's for me, on my home PC, checking the folder D:\Backups.
It's done when a missing or empty backup shows a clear warning.
Don't touch the backups themselves or the backup schedule.
```

---

## Check prompts

Use a fresh session for the first two: `/clear` in Claude Code or Antigravity,
`/new` in Codex.

### Source check

```
Check research.md. Open every link. For each claim, tell me whether the page
really says it, and quote the few words that support it. Mark anything you
can't confirm as NOT VERIFIED. Don't change the file. Give me a table:
claim, link, result.
```

### Plan check

```
Read research.md, the design and the plan in this folder. Don't change
anything. Look for: requirements in the design with no task, tasks with no
check, anything that relies on a NOT VERIFIED claim, anything that could
delete data or expose a secret, and cases nobody has tested. List the
problems, most serious first. If you find none, say what you checked.
```

### Final check

```
Use verification-before-completion. Run every check in the plan again now.
Show me each command and its real output. Then list anything in the design
that isn't done.
```
