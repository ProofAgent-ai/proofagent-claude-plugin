# ProofAgent for teams

Extra skills for teams that handle sensitive people, client or money data. They work on top of the **ProofAgent** plugin and use its
connection to your company's guardrail server, so install that first (from your ProofAgent invite link). Nothing is sent to ProofAgent's cloud.

```bash
claude plugin install proofagent-teams@proofagent-enterprise
```

| Skill | Ask | For |
|---|---|---|
| **Anonymise employee data** `anonymise-employee-data` | "Anonymise these CVs" | HR |
| **Anonymise client data** `anonymise-client-data` | "Anonymise my client's details" | Legal, consulting |
| **Anonymise patient data** `anonymise-patient-data` | "Remove patient details from this note" | Healthcare |
| **Check an invoice before paying** `check-an-invoice-before-paying` | "Is this invoice legitimate?" | Finance |
| **Clean meeting notes** `clean-meeting-notes` | "Clean these minutes so I can share them" | Everyone |

Your administrator can turn this plugin on for the teams that need it.
ProofAgent helps you spot risks; it does not guarantee to catch everything, and it is not legal or compliance advice.
