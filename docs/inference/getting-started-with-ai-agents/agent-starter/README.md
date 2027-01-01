# Agent starter kit

Ready-made files for the guide "Getting started with AI agents".
Built 2026-12-31. Tools change quickly, so if something here disagrees with the
official docs, the docs win.

| File | What it's for | Guide step |
|---|---|---|
| `claude\CLAUDE.md` | Standing rules for Claude Code | 10.2 |
| `claude\settings.json` | Safe starting permissions for Claude Code | 10.2 |
| `codex\AGENTS.md` | The same rules for Codex and Antigravity | 10.4 |
| `codex\config.toml` | Safe starting settings for Codex | 10.4 |
| `first-project-prompt.md` | Prompts 1 to 3, plus three check prompts | 10.3, Part 3, 11 |
| `hindsight\start-hindsight.ps1` | Starts the Hindsight server | 10.3 |
| `hindsight\mcp-fallback.md` | Connects Hindsight by hand | 10.3, 10.4 |
| `hindsight\docker-compose.yml` | Optional: Hindsight in Docker instead of Python | 10.1 |
| `skills\runbook-example\SKILL.md` | An example skill: a disk-space check | 12 |

Open the files and read them before you copy them. They control what an agent
may do on your PC.

## Copy commands

Run these in PowerShell, from inside the `agent-starter` folder:

```powershell
Set-Location -LiteralPath "$env:USERPROFILE\agent-starter"
```

Each block backs up a file that's already there before replacing it. The backup
name includes the date and time.

### Claude Code (step 10.2)

```powershell
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$dest = "$env:USERPROFILE\.claude"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
foreach ($name in 'CLAUDE.md', 'settings.json') {
    $target = Join-Path $dest $name
    if (Test-Path -LiteralPath $target) {
        Copy-Item -LiteralPath $target -Destination "$target.$stamp.bak" -ErrorAction Stop
    }
    Copy-Item -LiteralPath ".\claude\$name" -Destination $target
}
```

If you already had a `settings.json` with your own settings in it, copy the ones
you want to keep back in from the backup.

Check it: start `claude` and type `/status`. "User settings" should be listed.
`/permissions` shows the rules.

### Codex (step 10.4)

The command line and the desktop app use the same folder, so do this for either.

```powershell
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$dest = "$env:USERPROFILE\.codex"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
foreach ($name in 'AGENTS.md', 'config.toml') {
    $target = Join-Path $dest $name
    if (Test-Path -LiteralPath $target) {
        Copy-Item -LiteralPath $target -Destination "$target.$stamp.bak" -ErrorAction Stop
    }
    Copy-Item -LiteralPath ".\codex\$name" -Destination $target
}
```

Do this before you connect Hindsight to Codex. The Hindsight installer adds its
own lines to `config.toml`, and copying the kit's file later would remove them.

Check it: `codex doctor`.

### Example skill (optional, section 12)

Claude Code:

```powershell
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.claude\skills" | Out-Null
Copy-Item -LiteralPath '.\skills\runbook-example' -Destination "$env:USERPROFILE\.claude\skills" -Recurse
```

Codex and Antigravity:

```powershell
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.agents\skills" | Out-Null
Copy-Item -LiteralPath '.\skills\runbook-example' -Destination "$env:USERPROFILE\.agents\skills" -Recurse
```

## What the permission settings do

**Claude Code** starts in Manual mode: it can read files in the project folder,
and it asks before it edits files or runs most commands. Without this file, new
sessions start in auto mode, where a second model checks each action and most run
without asking you. You can switch modes with `Shift+Tab`.

- **Allowed without asking:** a few git commands that only look.
- **Always asks:** installing software, deleting files, pushing code, discarding
  git changes, and restarting the PC. These ask even if you once chose
  "don't ask again".
- **Never:** reading common places for passwords and keys, printing the Hindsight
  or OpenRouter key by name, formatting disks, and force-pushing.

These rules stop ordinary mistakes. They aren't a security wall: a command can be
written in a way that no rule recognizes. Read each request before you approve it.

**Codex** may edit files in the project folder. It asks before it works outside
that folder or uses the network from a command.

## Keys

Keys go in user environment variables, never in a file or a prompt. Type this
yourself in PowerShell, not through an agent:

```powershell
[Environment]::SetEnvironmentVariable('HINDSIGHT_API_LLM_API_KEY', 'paste-your-key-here', 'User')
```

Then open a new terminal. PowerShell keeps a history of what you type, including
this line. To remove it, open the file that `(Get-PSReadLineOption).HistorySavePath`
shows and delete the line.

To remove a key from the PC, revoke it in the provider's console, then:

```powershell
[Environment]::SetEnvironmentVariable('HINDSIGHT_API_LLM_API_KEY', $null, 'User')
```

## Hindsight by hand

In step 10.3 your agent works this out for itself. This is the reference answer,
for comparing with what it built or for when you get stuck. The start script
expects Hindsight to be in this folder:

```powershell
py -3.12 -m venv "$env:USERPROFILE\hindsight-venv"
& "$env:USERPROFILE\hindsight-venv\Scripts\python.exe" -m pip install -U hindsight-api
.\hindsight\start-hindsight.ps1
```

Leave that window open. In a second one:

```powershell
Invoke-RestMethod http://localhost:8888/health
```

`status` should be `healthy`. The first start can take several minutes.

Then connect Claude Code:

```powershell
npx @vectorize-io/hindsight-coding-agents install claude-code --server self-hosted --api-url http://localhost:8888
```

If that fails, use `hindsight\mcp-fallback.md`.

## OpenRouter for one project

This lasts for one terminal window only. First store your OpenRouter key as
`OPENROUTER_API_KEY` (step 10.6) and open a new terminal.

If you're signed in to Claude Code with your Claude account, run `claude`, type
`/logout`, and exit. OpenRouter's guide asks for this. Then, in the project folder:

```powershell
$env:ANTHROPIC_BASE_URL = 'https://openrouter.ai/api'
$env:ANTHROPIC_AUTH_TOKEN = $env:OPENROUTER_API_KEY
$env:ANTHROPIC_API_KEY = ''
$env:ANTHROPIC_DEFAULT_SONNET_MODEL = 'paste-the-model-id'
$env:ANTHROPIC_DEFAULT_HAIKU_MODEL = 'paste-the-model-id'
claude --model sonnet
```

The address must be exactly `https://openrouter.ai/api`, without `/v1`.

Check it: `/status` should show `https://openrouter.ai/api` as the base URL.

When you're done, close that window, open a new one, run `claude`, and use
`/login` to go back to your Claude account.

## Sources

- Claude Code: [settings](https://code.claude.com/docs/en/settings), [permissions](https://code.claude.com/docs/en/permissions), [MCP](https://code.claude.com/docs/en/mcp), [skills](https://code.claude.com/docs/en/skills)
- Codex: [configuration](https://learn.chatgpt.com/docs/config-file/config-reference), [Windows sandbox](https://learn.chatgpt.com/docs/windows/windows-sandbox.md), [MCP](https://learn.chatgpt.com/docs/extend/mcp.md)
- Hindsight: [installation](https://hindsight.ai/oss/developer/installation), [models](https://hindsight.ai/oss/developer/models), [coding agents](https://hindsight.ai/oss/sdks/integrations/coding-agents), [MCP server](https://hindsight.ai/oss/1.0/developer/mcp-server)
- OpenRouter: [Claude Code](https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration)
