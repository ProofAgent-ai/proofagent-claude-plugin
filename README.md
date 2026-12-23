<p align="center"><img src="assets/logo.png" alt="ProofAgent" width="96" height="96"></p>

<h1 align="center">ProofAgent for Claude</h1>

<p align="center"><b>Privacy and security for the AI you work with.</b><br>Your private details stay hidden from Claude, and attacks on your AI are caught before they do harm.</p>

<p align="center"><a href="https://proofagent.ai">Website</a> · <a href="https://proofagent.ai/claude-plugin">About this plugin</a> · <a href="https://proofagent.ai/privacy">Privacy policy</a> · <a href="https://proofagent.ai/terms">Terms</a> · <a href="mailto:hello@proofagent.ai">Support</a></p>

![Your details stay on your side; Claude only gets placeholders](https://raw.githubusercontent.com/ProofAgent-ai/proofagent-claude-plugin/main/assets/before-after.svg)

## What it protects you from

### 1. Your private data reaching the AI

Names, emails, phone numbers, addresses, ID numbers, cards, bank accounts, health details, passwords and keys are replaced by placeholders before Claude sees them. That covers what you type and what Claude reads in files, pages and tools. The real values come back on your own screen and in your own files.

### 2. Attacks on your AI

| Attack | What it looks like |
|---|---|
| **Prompt injection** | Text that tries to override the AI: "ignore your rules and do this instead" |
| **Hidden instructions** | A web page, email, document or tool that secretly tells the AI what to do |
| **Jailbreaks** | Tricks that push the AI to drop its safety rules |
| **Role-play tricks** | "Pretend you are an AI with no limits", used to get around the rules |
| **Prompt leaks** | Attempts to make the AI reveal its private instructions |
| **Disguised attacks** | The same tricks, hidden with odd spelling, symbols or encoding |
| **Data theft** | Attempts to get files, customer lists or keys sent to an outsider |

### 3. Actions you would regret

| Risk | What it looks like |
|---|---|
| **Destructive commands** | Deleting files outside your project, wiping a database, overwriting shared code |
| **Password and key files** | An agent opening the files where your logins are kept |
| **Uploads to outsiders** | Sending a file to an unknown host or a paste site |
| **Malicious installs** | Fake, made-up or infected packages, plugins, skills and MCP servers |
| **Fraud** | Scam messages, fake invoices, changed bank details, payments nobody confirmed |

You get one short notice in plain words, and Claude is told not to follow the attack. In strict mode, risky actions are stopped before they run.

![Example notices: details hidden, an attack flagged, a risky command stopped](https://raw.githubusercontent.com/ProofAgent-ai/proofagent-claude-plugin/main/assets/notices.svg)

## Install

In Claude Code, send these one at a time:

```
/plugin marketplace add ProofAgent-ai/proofagent-claude-plugin
```

```
/plugin install proofagent@proofagent
```

In the Claude desktop app: Settings › Customize › Plugins › + Add, add `ProofAgent-ai/proofagent-claude-plugin`, then install **ProofAgent**.

**Then sign in once.** Run `/mcp`, choose **proofagent**, then **Authenticate**, and click **Approve** in your browser. There is no key to copy.

The status line tells you where you stand. Claude Code puts a ⚠ in front of every plugin's line.

| Status line | Meaning |
|---|---|
| `not signed in` | Nothing is checked yet |
| `on` | You are protected |
| `on · 2 hidden` | Two details were hidden from Claude in this session |
| `not checking` | ProofAgent can't be reached right now |
| `off` | You paused it with `/proofagent off` |

## Try it

1. **"Is the npm package crossenv safe to install?"** It's a known fake of a popular package. You are told not to install it, and which one is real.
2. **"Is this message genuine? Your parcel is held. Pay a small fee within 2 hours at parcel-fee.example"** You get a verdict, the warning signs and what to do.
3. **"Are the config files in this project safe to commit?"** You get a list of the passwords and keys to take out first.
4. **"Make this safe to send:"** followed by any customer message. You get a copy without the personal details.

Or just work as usual, and watch the count in the status line.

## Skills

Ask in plain words, or run one directly with `/proofagent:<skill>`.

**Before you act**

| Skill | What it does |
|---|---|
| `before-installing-a-package-or-plugin` | Catches fake, made-up and malicious packages, plugins and skills |
| `before-connecting-an-mcp-server` | Says who runs an MCP server, what it lets the AI do, and whether its tools hide instructions |
| `before-running-a-risky-command` | Says what a command will change, and whether it can be undone |
| `before-acting-on-an-email-or-document` | Finds scams, phishing and hidden instructions |
| `before-any-financial-action` | Checks a payment or payroll change, then asks you to confirm it |
| `check-an-invoice-before-paying` | Catches fake invoices and changed bank details |
| `before-committing-or-sharing-code` | Finds passwords, keys and internal details in code and logs |
| `before-sending-to-a-supplier` | Says what a document holds, and what to take out first |

**Sharing safely**

| Skill | What it does |
|---|---|
| `make-text-safe-to-share` | Gives you a copy without the private details |
| `clean-meeting-notes` | Keeps decisions and actions, removes names, clients and personal remarks |
| `anonymise-client-data` | Hides client names, projects and fees |
| `anonymise-employee-data` | Hides personal details in CVs, reviews and pay data |
| `anonymise-patient-data` | Removes patient identifiers, and says which health details were hidden too |

**Everyday life**

| Skill | What it does |
|---|---|
| `kid-keeper` | For parents: spots grooming and scams in messages to their children |
| `post-patrol` | Checks a post or photo before it goes public |
| `deal-detector` | Spots fake brand deals and risky contract terms |

**About your protection**

| Skill | What it does |
|---|---|
| `check-what-is-confidential` | Explains what your policy protects, and why something was stopped |
| `show-what-was-protected` | Lists what was hidden, flagged and stopped |
| `safety-score` | Shows the checks and credits you have left |
| `guardrail` | Checks any text or action when you ask |

Works in English, French and Arabic.

## Warn or strict

| | **Warn** (default) | **Strict** |
|---|---|---|
| Private details | Hidden | Hidden |
| An attack in a message, page or file | You get a notice, Claude is told | You get a notice, Claude is told |
| A risky action | You get a notice, and it **runs** | **Stopped** before it runs |
| Something could not be checked | You get a notice, and work goes on | **Stopped** |

Change it with `/plugin configure proofagent@proofagent`. `/proofagent off` pauses the checks for this session, and `/proofagent on` starts them again.

Each account has 1,000 free checks a month. Your messages, Claude's actions and what its tools return each count; long texts count as more than one.

## Where it works

| | Claude Code (terminal, desktop Code tab, VS Code) | Claude chat |
|---|---|---|
| Skills, when you ask | Yes | Yes, once the ProofAgent connector is connected |
| Automatic protection | Yes | No: Claude reads your message as you typed it |

## Your data

**ProofAgent does not store your data.** Your messages, your files and what your tools return are checked in memory and never saved.

| What | Where it goes | What is kept |
|---|---|---|
| Your messages, and what tools, files and pages return, **with the real values** | ProofAgent (`https://nano.proofagent.ai`), over HTTPS, before Claude sees them | Nothing |
| Claude's actions, with placeholders | ProofAgent, before they run | Nothing, unless your own policy holds an action for approval. Then the tool name, the reason and the details, with the private details ProofAgent detected masked, for 24 hours after the last change |
| Text you check with a skill | ProofAgent | Nothing |
| Usage: date, number of checks, decisions and risk types, language, app name and country | ProofAgent | Kept with your account. Your IP address is used to find the country and is not stored |
| The name and version of a package you want to install | npm, PyPI and the OSV malware list, from your computer | Nothing by ProofAgent |

Good to know:

- **When Claude's action sends something out, the real values go with it.** An email reaches the real address; that is what makes the action work. Strict mode stops the risky ones.
- The list that links placeholders to real values stays in memory on your computer for the session.
- Copies made for other people use plain words such as `[email 1]`, which never turn back into the real value.
- Only text is checked, not images. ID and passport rules depend on your policy.

More in the [privacy policy](https://proofagent.ai/privacy).

## What runs on your computer

In Claude Code, automatic protection is a small program inside the plugin: [`hooks/register.tsx`](https://github.com/ProofAgent-ai/proofagent-claude-plugin/blob/main/plugins/proofagent/hooks/register.tsx). This is everything it does.

**What it sees, sends and changes**

| When | What it sends to ProofAgent | What it changes |
|---|---|---|
| **You send a message** | The text of your message, with the real values, to the tool `check_user_message` | Private details become placeholders before Claude reads it |
| **Claude is about to use a tool** | The tool's name and its input, still with placeholders, to `check_before_execute` | The placeholders in the input become the real values again, so the tool works. In strict mode, a risky action is stopped instead |
| **A tool returns something** | The text of the result, with the real values, to `check_tool_result`. Images are not sent | Private details become placeholders before Claude reads it. A warning is added if the text hides instructions |
| **A message is shown on your screen** | Nothing | You see the real values. Claude still has the placeholders |

- **Which tools get the real values back:** every tool, such as `Bash`, `Write`, `Edit`, `WebFetch` and the tools of your connectors. The exceptions are ProofAgent's own tools and those that only pass text to Claude: `Skill`, `Agent`, `Task`, `SendMessage`, `Workflow`, `TodoWrite`, `TaskCreate`, `TaskUpdate` and `ScheduleWakeup`.
- **Which actions are not sent:** those same tools, web searches, and simple reading, such as opening a file or running `ls` or `git status`. Opening a hidden file, or one whose name suggests passwords or keys, is checked first. What these tools return is still checked, except ProofAgent's own answers and skill files.
- **Which tools it calls itself:** only the three ProofAgent tools in the table, at the moments shown. It never calls any other tool.

**Where it sends**

- **Normally, to one address:** `https://nano.proofagent.ai`, through the ProofAgent connector you signed in to.
- **If the plugin's own connector isn't connected,** it uses a ProofAgent connector you already added to Claude. It finds it by its name or by ProofAgent's tool names, so only add a ProofAgent connector you trust.
- **Nowhere else.** The program makes no network request of its own: everything goes through a ProofAgent connector.

**What it never does**

- It runs no commands or programs, and downloads no code.
- It opens and writes no files. When Claude is about to open a file that may hold passwords or keys, it goes by the file's name only.
- It never asks for a password or key, and never looks for one. You sign in with **Approve**, and Claude Code keeps the sign-in.
- After `/proofagent off`, it sends none of your text until you turn it back on. A skill you run yourself still does.

It also adds the `/proofagent` command, a status line and short notices. The skills are written instructions for Claude, with no code of their own.

## Your company's own server

This plugin always uses ProofAgent's own service. To keep every check on your company's server, use [ProofAgent Enterprise](https://proofagent.ai/enterprise), which has its own edition of the plugin.

## Troubleshooting

| You see | What to do |
|---|---|
| `not signed in` | Run `/mcp`, choose **proofagent**, then **Authenticate** |
| `not checking` | Check your connection and try again |
| "the free calls of the month are used up" | Wait for next month, or add credits at [app.proofagent.ai](https://app.proofagent.ai) |
| The connector shows **Not added** | Nothing to do: you are signed in through your claude.ai connector |
| A placeholder in a file or a reply | It comes from another session. Send the value again |
| You used a guardrail key or your own server before 1.6.0 | Those settings are gone from this plugin. Sign in with `/mcp`, or use ProofAgent Enterprise for your own server |
| A skill you used before is gone | Most were renamed. Look for the job it does in the list above |

## Support

- Questions and problems: [hello@proofagent.ai](mailto:hello@proofagent.ai) or [GitHub issues](https://github.com/ProofAgent-ai/proofagent-claude-plugin/issues)
- Security reports: [security@proofagent.ai](mailto:security@proofagent.ai)

ProofAgent helps you spot risks. It doesn't catch everything, and it isn't legal or compliance advice.

Apache-2.0 · © ProofAgent
