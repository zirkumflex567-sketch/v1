# MCP Operations (Model Context Protocol) — WMA

This is a practical cheat-sheet for using MCP tools safely in this repo.

MCP enables AI clients to call **tools** exposed by MCP servers (filesystem, browser automation, etc.).
Always keep a human in the loop for anything destructive.

---

## 1) Safety rules (non‑negotiable)

- Only grant filesystem access to the **repo folder** (or a dedicated sandbox).
- Never expose secrets folders (password managers, SSH keys, cloud credentials).
- Prefer read-only operations unless you explicitly intend to modify files.
- Treat MCP as “remote hands”: review diffs after any tool-driven edits.

---

## 2) MCP Tools CLI (`mcp`) — local inspector

Install options vary by platform; once installed, the `mcp` command supports:

- `mcp tools …` list tools on the server
- `mcp resources …` list resources
- `mcp prompts …` list prompts
- `mcp call …` call a tool/resource/prompt
- `mcp shell …` interactive session

### Example: filesystem server rooted at repo
```bash
# list tools
mcp tools npx -y @modelcontextprotocol/server-filesystem .

# open interactive shell
mcp shell npx -y @modelcontextprotocol/server-filesystem .
```

### Example: read a file via tool call
```bash
mcp call read_file --params '{"path":"AGENTS.md"}' npx -y @modelcontextprotocol/server-filesystem .
```

---

## 3) Typical MCP server config (JSON)

Many MCP clients use a config shaped like:

```json
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem", "."]
    }
  }
}
```

### Where configs commonly live
Client-specific, but typical patterns:
- Claude Desktop (Windows): `%APPDATA%\Claude\claude_desktop_config.json`
- Claude Desktop (macOS): `~/Library/Application Support/Claude/claude_desktop_config.json`

---

## 4) Filesystem server notes

The filesystem server only has access to the directories you pass as arguments (or Roots, if your client supports it).
Prefer:
- `.` (repo root)
- a dedicated `./_sandbox` for generated artifacts

---

## 5) Troubleshooting checklist

- Server won’t start:
  - verify Node.js is installed (`node --version`)
  - run the server manually with `npx -y @modelcontextprotocol/server-filesystem .`
- Tools missing:
  - list them with `mcp tools …` to confirm server is responding
- Permissions too broad:
  - reduce allowed directories; restart the client/server

