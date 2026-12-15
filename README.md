# fast-ds-check

A skill for AI assistants that checks an Indian resident's foreign holdings (employer RSU, ESPP and ESOP shares, foreign broker and bank accounts) for gaps in Schedule FA and foreign income reporting, and works out what, if anything, belongs in a FAST-DS 2026 Form 1 declaration.

It works in Claude (app, browser and desktop), Claude Code, OpenAI Codex and ChatGPT.

## Not professional advice

**This is not advice from a Chartered Accountant or any tax professional.** It is only a tool to check for possible Black Money Act and FAST-DS misses in documents you provide. The law, rules and FAQs can change, the skill can be wrong, and your facts may differ. Verify everything against the official text on incometaxindia.gov.in and the e-filing portal, and consult a qualified professional before you file or pay anything. Use it at your own risk.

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

### Claude app (browser, desktop, mobile)

1. Download [`dist/fast-ds-check.skill`](https://github.com/chatterbx-in/fast-ds-check/raw/main/dist/fast-ds-check.skill).
2. Add it as a skill where you manage skills in Claude (availability depends on your plan and organization settings).
3. Start a chat, attach your statements and returns, and ask: "Check my foreign assets for FAST-DS."

If you cannot add skills, attach `skills/fast-ds-check/SKILL.md` and `skills/fast-ds-check/references/rules.md` to a chat or a Project and say "follow SKILL.md".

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

### ChatGPT in the browser (custom GPT or Project)

ChatGPT on the web has no one-command install, so set it up once by hand:

1. Open ChatGPT, then **Explore GPTs → Create** (or create a **Project**).
2. Paste the contents of [`chatgpt/gpt-instructions.md`](chatgpt/gpt-instructions.md) into **Instructions**.
3. Under **Knowledge** (or Project files), upload `skills/fast-ds-check/SKILL.md` and `skills/fast-ds-check/references/rules.md`.
4. Turn on **Code Interpreter & Data Analysis** and **Web Search**.
5. Save it as private, or "Only me", unless you mean to share it.

Then start a chat, attach your documents, and ask it to check your foreign assets.

## How to use it

1. Gather: broker statements from your first vest to 31 March 2026, your filed returns for each year, your AIS and the separate Foreign Assets Information report, and Form 16.
2. Unlock any password-protected PDFs before attaching them. Do not share passwords.
3. Ask: "Check my foreign assets for Schedule FA gaps and tell me what belongs in FAST-DS Form 1."
4. Read the report, check it against the official FAQs, and file yourself if you agree with it.

## Repository layout

```
.claude-plugin/        Claude Code plugin and marketplace manifests
skills/fast-ds-check/  The skill: SKILL.md and references/rules.md
chatgpt/               Instructions to paste into a custom GPT or Project
dist/                  Packaged fast-ds-check.skill for the Claude app
scripts/install.sh     One-command installer for Claude Code and Codex
scripts/build.sh       Rebuilds the packaged skill
```

## Privacy

The repository contains no personal data. When you use the skill, your PAN, account numbers and statements stay in your own session with whichever assistant you use; check that provider's data settings, and do not commit your documents here.

## Contributing

The rules in `references/rules.md` are dated December 2026. If an official FAQ, circular or notification changes a point, open an issue or pull request with a link to the official document. After editing the skill, run `scripts/build.sh` so the packaged file matches.

## Licence

MIT. See `LICENSE`.
