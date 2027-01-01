# Connect Hindsight by hand

Use this only if the official installer fails:

```
npx @vectorize-io/hindsight-coding-agents install claude-code --server self-hosted --api-url http://localhost:8888
```

**What you give up:** the installer also adds hooks that save and recall memories
automatically. By hand, an agent uses Hindsight only when you ask it to, or when
your rules file tells it to.

**Use the same method for every agent.** The installer makes one memory bank per
project. The commands below use one bank, called `shared`, for everything. If you
mix the two methods, your agents won't see each other's memories.

Start the server first (`start-hindsight.ps1`).

## Claude Code

```powershell
claude mcp add --transport http hindsight --scope user http://localhost:8888/mcp/shared/
claude mcp list
```

`hindsight` should be listed as connected.

## Codex

```powershell
codex mcp add hindsight --url http://localhost:8888/mcp/shared/
codex mcp list
```

## Antigravity

```powershell
agy mcp add --type http hindsight http://localhost:8888/mcp/shared/
agy mcp list
```

## Tell the agents to use it

Add this to `%USERPROFILE%\.claude\CLAUDE.md`, `%USERPROFILE%\.codex\AGENTS.md`
and, if you use Antigravity, `%USERPROFILE%\.gemini\AGENTS.md`:

```
## Memory
- At the start of a task, use Hindsight's recall tool to look for relevant memories.
- When we make a decision worth keeping, use its retain tool to save it, with the reason.
- Treat a recalled memory as a lead to check, not as a fact.
- Never save passwords, keys or client data.
```

## Test it

1. In one session: "Use Hindsight to remember that my test phrase is 'blue lantern'."
2. In a new session: "Check Hindsight: what's my test phrase?"

Look for a Hindsight tool call before the answer. Saving can take a moment, so if
nothing comes back, wait a minute and ask again.

## Undo

```powershell
claude mcp remove hindsight --scope user
codex mcp remove hindsight
agy mcp remove hindsight
```

Sources: [Hindsight MCP server](https://hindsight.ai/oss/1.0/developer/mcp-server),
[Claude Code MCP](https://code.claude.com/docs/en/mcp),
[Codex MCP](https://learn.chatgpt.com/docs/extend/mcp.md),
[Antigravity MCP](https://antigravity.google/docs/mcp)
