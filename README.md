# fast-ds-check

A skill for AI assistants that checks an Indian resident's foreign holdings (employer RSU, ESPP and ESOP shares, foreign broker and bank accounts) for gaps in Schedule FA and foreign income reporting, and works out what, if anything, belongs in a FAST-DS 2026 Form 1 declaration.

It works in Claude (browser, desktop and mobile), Claude Code, OpenAI Codex and ChatGPT (browser and mobile).

## Disclaimer

> [!CAUTION]
> **NOT FINANCIAL, TAX OR LEGAL ADVICE. NO LIABILITY.**
>
> This is not advice from a Chartered Accountant, tax professional, lawyer or financial adviser. It is only a tool to check for possible Black Money Act and FAST-DS misses in documents you provide.
>
> The authors and contributors accept **no liability** for any mistake, omission, wrong figure, missed deadline, tax, interest, penalty, prosecution or other loss that results from using it. The law, rules and FAQs can change, the tool and the AI model running it can be wrong, and your facts may differ.
>
> You alone are responsible for what you file and pay. Verify everything against the official documents linked below, and consult a qualified professional before you act. Use it entirely at your own risk.

$${\color{red}\textbf{Not financial advice. No liability for mistakes. Verify with official sources.}}$$

## Who this is for

- You get RSU, ESPP or ESOP shares from a foreign parent company, held at a broker such as Fidelity, Schwab, E*TRADE or Morgan Stanley.
- You received the Income Tax Department email or SMS saying its records indicate "overseas financial interests".
- You filed Schedule FA in some years but not others, or never reported sell-to-cover sales, cash balances or interest in the broker account.
- You are deciding whether you need FAST-DS 2026 (shown as FADS 2026 on the e-Filing portal) before the 31 December 2026 last date.

Website: https://chatterbx-in.github.io/fast-ds-check/

## What it does

- Builds a ledger of vests, purchases, sales (including sell-to-cover), cash and income from your broker statements.
- Compares each year against your filed returns and the department's Foreign Assets Information report.
- Sorts each gap into: nothing needed, revised return, or a FAST-DS category.
- Computes the amount payable and the rows for Form 1, with a reconciliation.
- Never files, submits or pays. Those steps stay with you.

## Install

Pick the tool you use.

### Claude Code (plugin, recommended)

This repository is a Claude Code plugin marketplace. Inside a Claude Code session, run:

```
/plugin install fast-ds-check --marketplace chatterbx-in/fast-ds-check
```

The one-step form needs Claude Code 2.1.275 or later. On older versions, or from your shell, use two steps:

```bash
claude plugin marketplace add chatterbx-in/fast-ds-check
claude plugin install fast-ds-check@chatterbx
```

The skill then triggers on its own when you ask about FAST-DS or Schedule FA, or you can call it as `/fast-ds-check:fast-ds-check`.

### Claude app in the browser or on desktop

1. Download [`dist/fast-ds-check.zip`](https://github.com/chatterbx-in/fast-ds-check/raw/main/dist/fast-ds-check.zip).
2. In Claude, open **Customize → Skills** (shown as **Plugins** on some accounts), choose to add a skill, and upload the ZIP. On Team and Enterprise plans your organization must allow skill uploads.
3. Start a chat, attach your statements and returns, and ask: "Check my foreign assets for FAST-DS."

Skills you upload are not reviewed by Anthropic, so read `SKILL.md` before you add it. [`dist/fast-ds-check.skill`](https://github.com/chatterbx-in/fast-ds-check/raw/main/dist/fast-ds-check.skill) is the same content in the `.skill` format, for apps that offer to save a skill from a file.

Official help: [Use skills in Claude](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

### Claude Code and Codex together (one command)

```bash
curl -fsSL https://raw.githubusercontent.com/chatterbx-in/fast-ds-check/main/scripts/install.sh | bash
```

This copies the skill to `~/.claude/skills/fast-ds-check` and `~/.agents/skills/fast-ds-check`. Read the script first if you prefer; it only clones this repository and copies one folder.

### OpenAI Codex (CLI, IDE extension, ChatGPT desktop app)

Use the one-command installer above, or copy the folder yourself:

```bash
git clone --depth 1 https://github.com/chatterbx-in/fast-ds-check
mkdir -p ~/.agents/skills
cp -R fast-ds-check/skills/fast-ds-check ~/.agents/skills/
```

For a single project, copy it to `.agents/skills/` in that repository instead. In Codex, run `/skills` or type `$fast-ds-check` to call it.

### Any agent, with the skills CLI

The open [skills CLI](https://github.com/vercel-labs/skills) installs into Claude Code, Codex, Cursor and many others:

```bash
npx skills add chatterbx-in/fast-ds-check
```

Add `-g` for a user-wide install, or `-a claude-code -a codex` to pick agents.

### ChatGPT in the browser (Project)

ChatGPT on the web has no one-command install, so set it up once as a Project:

1. In ChatGPT, create a new **Project** and name it "FAST-DS Check".
2. Paste the contents of [`chatgpt/gpt-instructions.md`](chatgpt/gpt-instructions.md) into the project's instructions.
3. Add `skills/fast-ds-check/SKILL.md` and `skills/fast-ds-check/references/rules.md` to the project's files.
4. Start a chat inside the project, attach your documents, and ask it to check your foreign assets.

Custom GPTs are not the route for most people: OpenAI's help pages say personal ChatGPT accounts can no longer create or publish new GPTs. If your managed workspace still allows it, the same instructions and two files work in a GPT.

Official help: [Projects in ChatGPT](https://help.openai.com/en/articles/10169521-projects-in-chatgpt).

### Mobile apps (iPhone and Android)

Neither mobile app installs a skill from a command, and uploading a skill is documented for Claude on the web and desktop only. Two routes work from a phone:

**Claude mobile app**

1. Easiest: add the skill once from a computer using the browser steps above, signed in to the same account, then use the mobile app as usual. Whether an uploaded skill is picked up in the mobile app is not stated in Anthropic's help pages, so test it with a short question first.
2. Fallback that does not depend on skills: create a **Project**, add `SKILL.md` and `references/rules.md` from this repository to the project's files, and set the project instructions to "Follow SKILL.md for every request in this project." Then chat inside that project from your phone.

**ChatGPT mobile app**

1. Create the Project described above. Projects can be created and opened in the mobile app as well as on the web.
2. Open the project on your phone, attach your documents, and ask it to check your foreign assets.

On a phone, attach PDFs from your Files app or Drive. Long statement sets are easier to upload from a computer.

## How to use it

1. Gather: broker statements from your first vest to 31 March 2026, your filed returns for each year, your AIS and the separate Foreign Assets Information report, and Form 16.
2. Unlock any password-protected PDFs before attaching them. Do not share passwords.
3. Ask: "Check my foreign assets for Schedule FA gaps and tell me what belongs in FAST-DS Form 1."
4. Read the report, check it against the official FAQs, and file yourself if you agree with it.

## Official documents and portals

Always check these before relying on the tool's output. Government links can move; if one is broken, start from the Income Tax Department home page.

| What | Link |
| --- | --- |
| Income Tax Department (law, notifications, FAQs) | https://www.incometaxindia.gov.in |
| e-Filing portal (returns, Form 1 of FADS 2026, payment) | https://www.incometax.gov.in |
| e-Filing portal login | https://eportal.incometax.gov.in/iec/foservices/#/login |
| AIS and the Foreign Assets Information report (opens through the e-Filing portal after login) | https://ais.insight.gov.in |
| FAST-DS FAQs, original set | https://www.incometaxindia.gov.in/documents/81799/15520974/FAST-DS-FAQs.pdf |
| FAST-DS Supplementary FAQs (Q51 to Q93) | https://www.incometaxindia.gov.in/documents/d/guest/supplementary-faqs-fast-ds-pdf |
| FAST-DS Rules and Forms 1 to 4, Notification No. 114/2026 | https://www.incometaxindia.gov.in/documents/d/guest/notification-no-114-2026-pdf |
| Finance Act, 2026, Chapter IV (sections 130 to 144), the scheme | https://www.incometaxindia.gov.in/w/section-130-96 |
| Finance Act, 2026, Gazette copy | https://egazette.gov.in/WriteReadData/2026/269757.pdf |
| Black Money (Undisclosed Foreign Income and Assets) and Imposition of Tax Act, 2015 | https://www.indiacode.nic.in/handle/123456789/2147 |

Where to find things on the portals:

- **Form 1:** e-Filing portal, menu, e-File, Income Tax Forms, File Income Tax Forms, "Forms as per other Acts" tab, Form 1 of FADS 2026.
- **Foreign Assets Information report:** log in to the e-Filing portal, open AIS, then Compliance Portal, Reports, Foreign Assets Information. It is a separate download from the main AIS PDF, one per calendar year.
- **Filed returns:** e-Filing portal, e-File, Income Tax Returns, View Filed Returns, then download the full form.

## Repository layout

```
.claude-plugin/        Claude Code plugin and marketplace manifests
skills/fast-ds-check/  The skill: SKILL.md and references/rules.md
chatgpt/               Instructions to paste into a ChatGPT Project
dist/                  Packaged skill for the Claude app (.zip and .skill)
scripts/install.sh     One-command installer for Claude Code and Codex
scripts/build.sh       Rebuilds the packaged skill
docs/                  Landing page, sitemap and llms.txt for GitHub Pages
```

## Privacy

The repository contains no personal data. When you use the skill, your PAN, account numbers and statements stay in your own session with whichever assistant you use; check that provider's data settings, and do not commit your documents here.

## Contributing

The rules in `references/rules.md` are dated December 2026. If an official FAQ, circular or notification changes a point, open an issue or pull request with a link to the official document. After editing the skill, run `scripts/build.sh` so the packaged file matches.

## Licence

MIT. See `LICENSE`. The software is provided "as is", without warranty of any kind, and the authors are not liable for any claim, damages or other liability arising from its use.
