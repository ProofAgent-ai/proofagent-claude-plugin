---
name: safety-score
description: "Shows how many ProofAgent checks and credits are left this month, with a short score of what it caught. Use when the user asks for their safety score, their ProofAgent usage, checks or credits left, or a weekly or monthly summary. For the details of what was hidden or stopped, use show-what-was-protected instead."
---

# Safety Score

Your ProofAgent numbers at a glance.

## Steps
1. Call `get_usage` (free, uses no check). On a company's own server that tool may not exist: skip it, and point to their own ProofAgent page (the invite link from their company).
2. Count what ProofAgent caught in this conversation: details hidden, scams or attacks flagged, actions held or stopped.

## Answer format
**Safety Score**
- Checks left this month, checks used, and credits.
- Caught in this conversation: hidden, flagged, stopped.
- One tip that fits what was caught.

## Rules
- Don't call `check_reply` on your own answer.
- Never invent numbers, and never turn them into a grade. If nothing was caught, say so.
- If the ProofAgent tools are not available, say so and stop. On ProofAgent's cloud: in Claude Code run `/mcp`, choose proofagent, then Authenticate (on claude.ai: Settings > Connectors > ProofAgent > Connect). On your company's own server: reconnect from your ProofAgent invite link.
- Use plain words, no security jargon.
