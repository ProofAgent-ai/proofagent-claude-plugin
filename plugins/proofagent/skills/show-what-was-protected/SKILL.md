---
name: show-what-was-protected
description: "Summarises what ProofAgent hid, flagged and stopped in this conversation, and the checks and credits you have left. Use when the user asks what ProofAgent protected them from, what it checked or stopped, or how many checks are left."
---

# Show what was protected

Show what ProofAgent did for this person.

## Steps
1. Count what this conversation shows: personal details hidden (the different placeholders such as [CONTACT:EMAIL#1]), warnings on messages, pages or files, and actions that were stopped or held.
2. Call `get_usage` (free, uses no check) for the checks and credits left this month.
   On a company's own server that tool may not exist: skip it, and point to their own ProofAgent page (the invite link from their company), which lists every check.
3. In Claude Code, mention that `/proofagent` shows how many details were hidden in this session.

## Answer format
**Show what was protected**
- Hidden, flagged, stopped: one line each, plain numbers.
- Free checks left this month, and credits.

## Rules
- One check per item is enough. Don't call `check_reply` on your own answer.
- Never invent counts. If the conversation shows nothing, say so.
- If the ProofAgent tools are not available, give the counts from the conversation, and say how to connect: in Claude Code run `/mcp`, choose proofagent, then Authenticate (on claude.ai: Settings > Connectors > ProofAgent > Connect).
- Use plain words, no security jargon. Say "ProofAgent helps you spot", never "guarantees".
