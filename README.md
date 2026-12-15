# fast-ds-check

A Claude skill that checks an Indian resident's foreign holdings (employer RSU, ESPP and ESOP shares, foreign broker and bank accounts) for gaps in Schedule FA and foreign income reporting, and works out what, if anything, belongs in a FAST-DS 2026 Form 1 declaration.

## Not professional advice

**This is not advice from a Chartered Accountant or any tax professional.** It is only a tool to check for possible Black Money Act and FAST-DS misses in documents you provide. The law, rules and FAQs can change, the skill can be wrong, and your facts may differ. Verify everything against the official text on incometaxindia.gov.in and the e-filing portal, and consult a qualified professional before you file or pay anything. Use it at your own risk.

## What it does

- Builds a ledger of vests, purchases, sales (including sell-to-cover), cash and income from your broker statements.
- Compares each year against your filed returns and the department's Foreign Assets Information report.
- Sorts each gap into: nothing needed, revised return, or a FAST-DS category.
- Computes the amount payable and the rows for Form 1, with a reconciliation.
- Never files, submits or pays. Those steps stay with you.

## Install

Copy the `fast-ds-check` folder into your Claude skills directory, or zip that folder as `fast-ds-check.skill` and add it wherever you manage skills.

## Contents

- `fast-ds-check/SKILL.md`: the workflow.
- `fast-ds-check/references/rules.md`: scheme rules as understood in December 2026, with open points.

## Privacy

The repository contains no personal data. When you use the skill, your PAN, account numbers and statements stay in your own session; do not commit them here.

## Licence

MIT. See `LICENSE`.
