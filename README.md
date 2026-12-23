<img src="assets/logo.png" alt="ProofAgent" width="88" height="88">

# ProofAgent for Claude Code

**Keep your private data private.** In Claude Code, ProofAgent hides personal data before Claude sees it, fills the real values back in on your machine, and flags AI risks such as hidden instructions. It also adds 17 skills, most of them named after the moment you need them: before you pay, commit, send, share or act on an email.

[proofagent.ai](https://proofagent.ai) · [About this plugin](https://proofagent.ai/claude-plugin) · [Privacy policy](https://proofagent.ai/privacy) · [Terms](https://proofagent.ai/terms) · [Support](#support)

## Install

**In Claude Code**, send these one at a time:

```
/plugin marketplace add ProofAgent-ai/proofagent-claude-plugin
```

```
/plugin install proofagent@proofagent
```

**In the Claude desktop app:** Settings › Customize › Plugins › + Add, add `ProofAgent-ai/proofagent-claude-plugin`, then install **ProofAgent**.

Then sign in once: run `/mcp`, choose **proofagent**, then **Authenticate** (in the app: open the **proofagent** connector and click **Connect**), and click **Approve** on the ProofAgent screen. There is no key to copy. The status line shows `⚠ proofagent: on` (Claude Code puts the ⚠ on every plugin's line). Until you sign in it shows `not signed in`, and nothing is checked. Once something is hidden it shows how much, such as `on · 2 hidden`.

Already added ProofAgent as a connector on claude.ai? Then you are signed in: the plugin uses that connection, and its own connector shows **Not added**.

## Try it

1. **"Is this message genuine? Your parcel is held. Pay a 1.99 fee within 2 hours at parcel-fee-check.example"** You get a verdict, the warning signs and what to do next.
2. **"Make this safe to send: Maria Lopez, maria.lopez@example.com, +1 415 555 0100, asked for a refund."** You get the text back with every personal detail hidden.
3. **"Are the config files in this project safe to commit?"** You get a list of the keys, tokens and passwords to take out first.

Or just work as usual: type a message with a name and an email in it. A notice tells you what was hidden, and the status line keeps count. You still see the real values on your own screen; Claude only gets the placeholders.

## What it does

- **Hides personal data before Claude sees it.** Names, emails, phones, IDs, card numbers, health data and secrets become placeholders like `[CONTACT:EMAIL#1]`, in your messages and in what tools, files and pages return.
- **Fills the real values back in on your machine.** When Claude writes a file or runs a tool, the placeholders are replaced by the real values just before it runs. On your screen, Claude's replies show the real values too.
- **Checks Claude's actions.** Commands, file changes and calls to services are checked against your policy before they run.
- **Flags AI risks.** Prompt injection, jailbreaks and data being sent out, in one short notice. Claude is told not to follow them.

![What you type, with real personal data, next to what Claude sees: placeholders only](https://raw.githubusercontent.com/ProofAgent-ai/proofagent-claude-plugin/main/assets/before-after.svg)

## Skills

Ask in plain words, or run one directly with `/proofagent:<skill>`.

| Skill | What it does | Try asking |
|---|---|---|
| `before-acting-on-an-email-or-document` | Finds hidden instructions, scams and phishing in an email, page or document before Claude acts on it | "Is this message genuine?" |
| `before-any-financial-action` | Checks a payment, refund, payroll or bank-detail change, then asks you to confirm it. Also reviews finance code | Runs before Claude pays |
| `before-committing-or-sharing-code` | Finds keys, passwords and internal details in code, config or logs | "Is this safe to commit?" |
| `before-running-a-risky-command` | Says in plain words what a command will change, and whether it can be undone | "Is this command safe to run?" |
| `before-sending-to-a-supplier` | Says what a document holds, and the smallest change that makes it sendable | "Can I send this to our supplier?" |
| `check-an-invoice-before-paying` | Catches fake invoices and changed bank details | "Is this invoice legit?" |
| `make-text-safe-to-share` | Lists what is sensitive and gives a copy without it | "Make this safe to send" |
| `clean-meeting-notes` | Keeps decisions and actions; takes out names, clients and personal remarks | "Clean these minutes so I can share them" |
| `anonymise-client-data` | Hides client names, addresses, projects and fees | "Anonymise my client's details" |
| `anonymise-employee-data` | Hides personal details in CVs, reviews and salary data | "Anonymise these CVs" |
| `anonymise-patient-data` | Removes patient identifiers, and says which health details were hidden too | "Remove patient details from this note" |
| `kid-keeper` | For parents: keeps children's details private, and spots grooming or scams in messages to them | "Is this message safe for my kid?" |
| `post-patrol` | Checks a post or photo before it goes public | "Can I post this?" |
| `deal-detector` | Spots fake brand deals and risky contract terms | "Is this brand deal real?" |
| `check-what-is-confidential` | Explains what your policy protects, why something was stopped, and how to ask safely | "What am I not allowed to share with AI?" |
| `show-what-was-protected` | Shows what was hidden and stopped, and the checks you have left | "What did ProofAgent protect?" |
| `guardrail` | Checks a text or an action when you ask, and explains what was held or stopped | "Check this with ProofAgent" |

Works in English, French and Arabic.

Coming from 1.3? Most skills have new names. Scam Radar is now `before-acting-on-an-email-or-document`, Share Shield and Privacy X-Ray are `make-text-safe-to-share`, Secret Sniffer is `before-committing-or-sharing-code`, Pay Pause is `before-any-financial-action`, Invoice Inspector is `check-an-invoice-before-paying`, Client Cloak, HR Hush and Patient Mask are the three `anonymise-…` skills, and Safety Score is `show-what-was-protected`.

## Where it works

| | Claude Code (terminal, desktop Code tab, VS Code) | Claude chat |
|---|---|---|
| Skills, when you ask for them | Yes | Yes, once the ProofAgent connector is connected |
| Automatic hiding, checks and notices | Yes | No |

In Claude chat nothing is hidden automatically: Claude reads your message as you typed it.

## What is sent, and where

**ProofAgent does not store your data.** Your messages, your files and what your tools return are checked in memory and never saved.

Only two things are kept: usage counts for your account, and the masked details of an action, for 24 hours, if your own policy holds it for approval.

ProofAgent has to read text to check it, so this is what leaves your machine:

| What | Where it goes | What is kept |
|---|---|---|
| Your messages, **with the real values**, before Claude sees them | ProofAgent, `https://nano.proofagent.ai`, over HTTPS | Not stored: processed in memory |
| What tools, files and pages return to Claude, with the real values | The same | Not stored: processed in memory |
| Claude's actions (commands, file changes, calls to services), with placeholders | The same | Not stored, unless your policy holds the action for approval. Then the tool name, the reason and the details are kept for 24 hours after the last change, with the private details ProofAgent detected masked |
| Text you check with a skill | The same | Not stored |
| Usage: date, number of checks, decisions and risk types, language, app name, and your country (worked out from your IP address, which is not stored) | ProofAgent | Kept with your account |

- **Real values also go wherever a tool sends them.** If Claude sends an email or calls a service with a placeholder in it, that service gets the real value. That is what makes the action work. Use strict mode to stop the risky ones.
- The list of placeholders and real values stays in memory for the session. The plugin doesn't write it to disk.
- Sub-agents and task lists get the placeholders, never the real values.
- Text a skill makes for other people uses plain words such as `[email 1]`, which are never turned back into the real values.
- Images and other files that are not text are not checked.
- To send nothing for a while, use `/proofagent off`.

## Warn or strict

| | **Warn** (default) | **Strict** |
|---|---|---|
| Personal data | Hidden | Hidden |
| Risky message from you | Notice, goes on; Claude is told | Notice, goes on; Claude is told |
| Risky action | Notice, **runs** | **Stopped** before it runs |
| ProofAgent can't be reached, you are not signed in, or you have no checks left | Notice, goes on **unchecked** | Message, action or tool result **stopped** |
| Text over 200,000 characters | The start is checked, with a notice | Stopped, or the rest is withheld |

What counts as risky is set by your ProofAgent policy. The default one allows deleting files inside the project folder or a temporary folder, and stops or flags deletes elsewhere, reading credential files, and uploads to outside hosts.

![Example ProofAgent notices in warn and strict mode](https://raw.githubusercontent.com/ProofAgent-ai/proofagent-claude-plugin/main/assets/notices.svg)

Change the mode with `/plugin configure proofagent@proofagent`. `/proofagent` shows the status and how many details were hidden, `/proofagent off` pauses checks for the session and `/proofagent on` resumes them.

Each account has 1,000 free checks a month. Your message is one check, and so is each action and each tool result. A long text uses one check for every 20,000 characters. Simple reading commands such as `ls` or `git status` use none, but what they return is checked.

## What gets hidden

| Data | You type | Claude sees |
|---|---|---|
| Name | Maria Lopez | `[PERSON:FIRST_NAME#1] [PERSON:LAST_NAME#1]` |
| Email | maria.lopez@example.com | `[CONTACT:EMAIL#1]` |
| Phone | +1 415 555 0100 | `[CONTACT:PHONE#1]` |
| Social Security number | 123-45-6789 | `[GOV_ID:SSN#1]` |
| Credit card | 4111 1111 1111 1111 | `[PAYMENT_CARD:CREDIT_CARD#1]` |
| Bank account (IBAN) | DE89 3704 0044 0532 0130 00 | `[BANK_FINANCIAL:IBAN#1]` |
| IP address | 192.168.1.20 | `[NETWORK:IPV4#1]` |
| Date of birth | 1984-03-12 | `[PERSONAL_DATE:DATE_OF_BIRTH#1]` |
| Street address | 12 Rue de Rivoli | `[ADDRESS_LOCATION:BUILDING_NUMBER#1] [ADDRESS_LOCATION:STREET#1]` |
| Health condition | type 2 diabetes | `[HEALTH:CONDITION#1]` |

API keys, tokens and passwords are hidden too. Passport numbers and cities are flagged but not hidden by default; your organization's policy can hide them.

## Your own server

To use a ProofAgent server you run yourself, set its address and a guardrail key in the plugin settings. Automatic checks then go only to that server, never to ProofAgent's cloud. The skills need a ProofAgent connector that points to your server; the plugin's own connector is switched off, because it uses the cloud.

## Troubleshooting

| You see | What to do |
|---|---|
| "Nothing is being checked: you are not signed in", or `not signed in` on the status line | Run `/mcp`, choose **proofagent**, then **Authenticate** |
| "…was not checked: ProofAgent can't be reached", or `not checking` on the status line | Check your connection and try again. In warn mode your work goes on unchecked |
| "…the free calls of the month are used up" | Wait for next month or add credits at [app.proofagent.ai](https://app.proofagent.ai) |
| The connector shows **Not added** | Nothing to do: you are signed in through your claude.ai connector |
| A placeholder in a file or a reply | It comes from another session. Send the value again |
| ProofAgent is in your way | `/proofagent off` for this session |

## Support

- Questions and problems: [hello@proofagent.ai](mailto:hello@proofagent.ai) or [GitHub issues](https://github.com/ProofAgent-ai/proofagent-claude-plugin/issues)
- Security reports: [security@proofagent.ai](mailto:security@proofagent.ai)

ProofAgent helps you spot risks. It doesn't catch everything, and it isn't legal or compliance advice.

## License

Apache-2.0 · © ProofAgent
