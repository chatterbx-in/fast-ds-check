---
name: fast-ds-check
description: Checks an Indian resident's foreign holdings (employer RSU/ESPP/ESOP shares, foreign broker or bank accounts, foreign funds) for gaps in Schedule FA and foreign income reporting, and works out what, if anything, belongs in a FAST-DS 2026 Form 1 declaration under the Black Money Act. Use it whenever someone mentions FAST-DS, FADS 2026, Schedule FA, Schedule FSI, the Black Money Act, an Income Tax Department email or SMS about "overseas financial interests", the Foreign Assets Information report in AIS, the Rs 20 lakh foreign asset threshold, or asks whether RSUs, ESPP shares or sell-to-cover sales at Fidelity, Schwab, E*TRADE, Morgan Stanley or similar brokers were reported correctly in their Indian tax returns, even if they do not name the scheme.
---

# FAST-DS and Schedule FA gap check

This skill helps a person find out whether their foreign assets and foreign income were fully reported in their Indian income tax returns, and if not, which route closes each gap: nothing, a revised return, or a declaration under the Foreign Assets of Small Taxpayers - Disclosure Scheme, 2026 (FAST-DS).

## Say this first, and again in the final report

State plainly, before any analysis and at the end of every report:

> This is not financial, tax or legal advice, and not advice from a Chartered Accountant or any professional. It is a checking tool that looks for possible Black Money Act and FAST-DS misses in the documents you provide. It can be wrong, and its authors accept no liability for mistakes or for any loss from relying on it. The law, rules and FAQs can change, and your facts may differ. Verify against the official text, and consult a qualified professional before you file or pay anything.

The person may well file without a CA, and that is their choice. The point of the disclaimer is that they should know the output is a computed check, not a professional opinion, so do not bury it or soften it.

## Ground rules

- **Work from documents, not memory.** Every figure in the report must trace to a statement, a return or an official report the person supplied. If a document is missing, say which one and what it would settle. Do not estimate a figure and present it as exact.
- **Re-check the rules before relying on them.** `references/rules.md` records the scheme as understood in December 2026. Deadlines, FAQs and clarifications move. If web access is available, confirm the current FAQs on incometaxindia.gov.in and the e-filing portal before giving a conclusion, and say what you confirmed. Treat blog posts, reels and forwarded emails as leads, not authority; say so when a point rests only on them.
- **Never file, submit, pay or e-verify.** Preparing figures and a draft is fine. Submission, payment, passwords and OTPs are the person's own acts. If driving a browser, stop at "save draft".
- **Protect their data.** PAN, account numbers, addresses and balances stay in the working session. Do not put them in file names, public pages, URLs or shared artifacts unless the person asks.
- **Completeness over cost.** Immunity under the scheme covers only what is declared, and Form 1 carries a verification that the contents are correct and complete. Do not prepare a declaration you know leaves something out. If the person wants to omit an item, explain the consequence and let them decide, but do not present an incomplete form as complete.
- **Do not decide what the law already decides.** Where an official rule or FAQ settles a point (cost basis, exchange rate, valuation method), apply it and cite it. Ask the person only about facts, not about legal choices the text has made.

## What to collect

Ask for these up front, in one list. Explain briefly why each matters.

1. **Broker or bank statements** from the first acquisition up to 31 March 2026 (and later, if sales happened after that), ideally every periodic statement plus year-end summaries. These give lots, sales, cash and income.
2. **Filed income tax returns** (the full ITR form PDF or JSON, not only the acknowledgement) for every year since the first foreign asset. Schedule FA, Schedule FSI, Schedule TR and the capital gains schedule show what was reported.
3. **AIS and the Foreign Assets Information report.** The FAI report is a separate download on the AIS site (Compliance Portal, Reports, Foreign Assets Information), one per calendar year. It shows what foreign institutions reported to the department.
4. **Form 16 or salary perquisite details**, to confirm RSU/ESPP value was taxed as salary.
5. **Any department emails, SMS or notices** about foreign assets.
6. **Residential status** for each year (resident and ordinarily resident, or not).

If statements are password-locked or encrypted, ask the person to provide unlocked copies. Do not ask for the password.

## Workflow

### 1. Build a ledger

From the statements, list every event with date, quantity, price and currency: vests, ESPP purchases, sales (including automatic sell-to-cover), splits, dividends, interest, fund distributions and cash movements. Reconcile against each statement's own year-to-date totals and closing positions; a ledger that does not reconcile is not ready to use. Do the arithmetic in code, not by hand.

Watch for the things people do not know they have:
- **Sell-to-cover sales.** Shares sold automatically at vest to fund tax are still sales, with their own cost, proceeds and small gains or losses.
- **Cash sweep income.** Uninvested cash often sits in a money market fund that pays monthly. Brokers may label it dividend or interest. It is foreign income either way.
- **Stock splits.** Share counts change; cost does not.

### 2. Year-by-year position

Schedule FA follows the **calendar year**. Income and the "previous year" on Form 1 follow the **financial year** (April to March). Keep two tables and do not mix them.

For each calendar year, compute holdings, peak value, closing value, sale proceeds and income credited, in rupees. For each financial year, compute foreign income (interest, dividends, capital gains).

### 3. Compare with what was filed

For each year, set the ledger against the return:

- Was Schedule FA present at all?
- Which assets and accounts does it list (equity table, custodial account table, bank account table)?
- Do the values plausibly cover the whole holding, or only some lots?
- Was the foreign income in Schedule FSI or other income schedules?
- Does the FAI report show income or balances that the return does not?

Record each gap as one of: asset not in Schedule FA, income not offered to tax, or reported but with imperfect particulars.

### 4. Classify each gap

Read `references/rules.md` for the tests, then place each item:

| Finding | Route |
| --- | --- |
| Fully reported in the relevant return | Nothing to do; it stays out of Form 1 |
| Gap only in the FY 2025-26 return | Revised return, if still within time |
| Foreign income never offered to tax, earlier years | FAST-DS category for undisclosed foreign income |
| Asset from already-taxed income, missing from Schedule FA, earlier years | FAST-DS flat-fee category |
| Asset bought wholly or partly from untaxed income | Not the flat-fee category; see rules |
| Value within the Rs 20 lakh relief in every relevant year, source fully taxed | Possibly nothing; state exactly which reading you relied on |
| Reported, but with wrong or incomplete particulars | Flag as an open point; the scheme's FAQs may not cover it |

Apply the Rs 20 lakh test **per year, at any time during the year**, on the aggregate of foreign assets other than immovable property. A single year above the threshold with no Schedule FA is enough to need the flat-fee declaration, and the fee is one amount regardless of how many years or assets it covers.

### 5. Compute what is payable and the Form 1 rows

Use the scheme's fixed exchange rate and valuation rules from `references/rules.md`. Produce:

- Undisclosed income by financial year, in rupees, and the charge on it.
- One row per undeclared asset with quantity, acquisition date, cost, previous year and value. Shares sold before the valuation date get their own rows. Cash or fund units get their own row.
- The total payable, shown as the sum of its parts.
- A reconciliation proving nothing is counted twice and nothing is left out: every share and every rupee of cash in the ledger should be traceable to either a filed return or a Form 1 row.

### 6. Report

Lead with the answer: whether a declaration is needed and the total payable. Then give:

1. The disclaimer above.
2. A year-by-year table: value, Schedule FA status, income, how each gap is covered.
3. The Form 1 figures, ready to enter.
4. What the department already appears to know (from the FAI report), and how it matches.
5. Open points and caveats, each with the rule or FAQ it rests on, and which rest on unofficial sources.
6. The person's own next steps and deadlines.
7. The disclaimer again.

Keep the report plain. The reader is usually a salaried employee, not a tax specialist; explain terms like Schedule FA, sell-to-cover and previous year the first time they appear.

## When the person asks whether they can skip something

Answer directly. Lay out what the documents show, what the department's own data shows, what immunity does and does not cover, and what the downside is if the item surfaces later. Give the honest reading even when it costs money. Do not offer probabilities of detection as a reason to omit an item; the form's verification is a statement of completeness.

## Portal help

If asked how to fill the form on the e-filing portal, see the portal notes at the end of `references/rules.md`. Offer to prepare a draft only; the person reviews and submits.
