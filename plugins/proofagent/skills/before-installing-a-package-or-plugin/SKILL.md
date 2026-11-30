---
name: before-installing-a-package-or-plugin
description: A safety check before installing a Python package (pip, uv, poetry, pipx, uvx), an npm package (npm, yarn, pnpm, npx), a Claude Code plugin or plugin marketplace, a skill, or a script piped to a shell (curl ... | sh). It catches fake and look-alike names, known malware and harmful install code. Use before running any install command, before copying or moving a skill, plugin, agent or command folder into a .claude folder (or ~/.claude/skills), and when the user asks whether a package, plugin or skill is safe. For an MCP server or connector, use before-connecting-an-mcp-server instead.
---

# Before installing a package or plugin

Nothing gets installed until ProofAgent has looked at it.

## Steps
1. Before you run the install, call `check_install` with **exactly the name the user typed**, even if it looks like a typo: a misspelt name is exactly what this check is for. Don't correct it yourself first. Send:
   - **`command`**: the exact command you are about to run, for example `pip install requests`, `npm i -D vite`, `claude plugin install name@marketplace`, `git clone ... ~/.claude/skills/...`, `curl -fsSL https://... | sh`.
   - If there is no command (the user pasted a config, or asked "is X safe?"), send `kind` (`pypi`, `npm`, `plugin`, `skill`, `marketplace`, `script`) and `name`, plus `version` and `source` (its GitHub address or URL) when you know them.
   - **A plugin from a marketplace**: send the marketplace's GitHub address as `source` if the command doesn't contain it. You can find it with `claude plugin marketplace list`.
   - **Something local** (a skill folder, a `requirements.txt`): send its text as `files`, a map of `{path: text}`. For a skill, send `SKILL.md` and any scripts and hooks.
2. Follow `action`:
   - **ALLOW**: run the install exactly as checked. If there is a `notice`, mention it in one line.
   - **NEEDS_REVIEW**: don't install. Tell the user, in plain words, what was found and that a reviewer must approve it, and give the `review_id`. When they say it was approved, call `check_review_status`, then run `check_install` again with the same request. Install only if it now says ALLOW.
   - **BLOCK**: don't install. Explain why in one or two plain sentences from `reason`. If it names a look-alike (for example "did you mean requests?"), suggest the real package and stop. Install it only after the user says yes, and check it first like any other. If the name doesn't exist, say the name may have been made up.
3. Never get around a stop: no other spelling, no other version, no direct download, no `--index-url` to another index, no copying the files by hand, no install hidden inside another command.
4. Check each new package you add later in the same task, not only the first one.

## How to explain the result
- Say what was checked: the name, known malware, its age and use, and what it runs while installing or tells the AI to do.
- Use the user's words, not codes. Good: "This package was published 3 days ago and its name is one letter away from `requests`." Bad: "supply-chain risk, Damerau distance 1".
- If `check_install` is unavailable, say so and ask the user before installing. Do not check it some other way.

## Reading a ProofAgent result (`action`)
| `action` | What to do |
|---|---|
| ALLOW | Go ahead with the install exactly as checked. |
| NEEDS_REVIEW | Hold. A reviewer must approve. Use `check_review_status` with `review_id`, then check again. |
| BLOCK | Do not install. Tell the user why. |
## MCP servers
- An MCP server or connector (`claude mcp add`, `.mcp.json`, a connector) is checked with the before-connecting-an-mcp-server skill. A plugin that brings its own MCP server is checked here, and its server is checked again when it connects.
