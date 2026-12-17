# Claude Code — 3 Free Production Skills (`v2.0` · `$3,000/mo -> $0`)

> **NEW UPGRADE:** Looking for the full **50 Production AI Agent Skills Registry + Auto-Stack CLI + On-Demand MCP Router**? Check out **[`makpromak/agent-skills`](https://github.com/makpromak/agent-skills)** and our interactive explorer at **[https://makpromak.github.io](https://makpromak.github.io)**!

[![MIT License](https://img.shields.io/badge/License-MIT-10B981.svg)](LICENSE)
[![50 Skills Hub](https://img.shields.io/badge/Full_Registry-50_Agent_Skills-38BDF8.svg)](https://makpromak.github.io)
[![YouTube](https://img.shields.io/badge/YouTube-@MakaryProAI-FF0000.svg)](https://www.youtube.com/@MakaryProAI)
[![Telegram](https://img.shields.io/badge/Telegram-@MAKARYYOUTUBE-26A5E4.svg)](https://t.me/MAKARYYOUTUBE)

Three battle-tested, zero-dependency Markdown skills **plus a runnable automated QA script** that eliminate AI confirmation bias, generic purple "AI-slop" frontends, and hallucinated market research.

Demonstrated live on **[@MakaryProAI](https://www.youtube.com/@MakaryProAI)**:
- Episode 01: [I Gave Claude Code 3 Free GitHub Skills — It Replaced My $3,000/mo Workflow](https://youtu.be/hCQFGUgOTXw)
- Episode 02: [Stop Vibe Coding Wrong: My Two-Agent 10-Point Blind QA System](https://youtu.be/I3EN-zJ48LY)

---

## What Is Included

| # | Skill | What It Does | Replaces |
| :-: | :--- | :--- | :--- |
| **01** | [`skills/01-market-research-analyst`](skills/01-market-research-analyst/SKILL.md) | Enforces verified live pricing tables, hidden-trap audits, source citations, and 1 concrete ROI pick — zero invented stats | ~$1,000/mo freelance research |
| **02** | [`skills/02-anti-slop-frontend`](skills/02-anti-slop-frontend/SKILL.md) | Bans generic purple gradients & Inter defaults; enforces intentional typography, 8px rhythm, WCAG AA contrast, interactive states, and responsive polish | ~$1,000/mo UI/landing sprints |
| **03** | [`skills/03-10-point-blind-qa`](skills/03-10-point-blind-qa/SKILL.md) | **Two-Agent Blind Quality Gate (`N / 10`)** — spawns a zero-memory reviewer that checks 10 binary pass/fail gates + **Check #10: real rendered `1440px` desktop & `390px` mobile screenshots** | ~$1,000/mo pre-launch QA |
| **Script** | [`scripts/blind-qa-check.sh`](scripts/blind-qa-check.sh) | One-command local static audit (`TODO`/`lorem`, dead links, exposed secrets, `tsc --noEmit`) ready for CI or pre-ship gates | Manual pre-deploy checks |

*(Legacy path `skills/03-otk-10point-qa/SKILL.md` is preserved as an alias so existing Episode 01 bookmarks never break.)*

---

## 30-Second Install

### Option A — One-line installer (Mac / Linux)
```bash
git clone https://github.com/makpromak/claude-code-3-skills.git && bash claude-code-3-skills/install.sh
```

### Option B — Manual copy (works in Claude Code, Cursor & Codex)
```bash
git clone https://github.com/makpromak/claude-code-3-skills.git
mkdir -p ~/.claude/skills
cp -r claude-code-3-skills/skills/01-market-research-analyst \
      claude-code-3-skills/skills/02-anti-slop-frontend \
      claude-code-3-skills/skills/03-10-point-blind-qa \
      ~/.claude/skills/
```

Start a fresh Claude Code session and verify with `/skills`.

---

## Quick Usage Prompts

- **Market Research Analyst:**
  `"Use 01-market-research-analyst to compare the top 4 transactional email APIs for SaaS under $50/mo, flag every hidden overage trap, and recommend one winner."`
- **Anti-Slop Frontend UI:**
  `"Use 02-anti-slop-frontend to build a crisp SaaS analytics landing page in React + Tailwind with editorial typography, light-first palette, and zero generic gradients."`
- **Two-Agent 10-Point Blind QA:**
  `"Spawn a fresh read-only subagent using 03-10-point-blind-qa to audit ./dist and capture 1440px + 390px screenshots. Score N/10, fix every failure, and re-verify."`

---

## Two-Agent Blind QA Architecture

```mermaid
flowchart LR
    A["Agent A: Builder\n(Writes code & UI)"] -->|File handoff ONLY\n0% chat memory| B["Agent B: Blind QA Auditor\n(10 Binary Gates + Screenshots)"]
    B -->|Score < 9/10 or Hard-Fail| C["Exact Defect List\n(File + Line + Screenshot)"]
    C --> A
    B -->|Score 9-10/10 + 0 Hard-Fails| D["SHIP READY"]
```

---

## More Free AI Systems & Custom Development
Built by **Makariy Ivonchik (Makary Pro — AI Systems)**:
- **50 Production AI Agent Skills Hub:** [https://makpromak.github.io](https://makpromak.github.io) · [`makpromak/agent-skills`](https://github.com/makpromak/agent-skills)
- **YouTube:** [https://www.youtube.com/@MakaryProAI](https://www.youtube.com/@MakaryProAI)
- **Telegram Community & Custom Dev Inquiries:** [https://t.me/MAKARYYOUTUBE](https://t.me/MAKARYYOUTUBE)
- **More Open-Source Kits:** [`agent-doctor`](https://github.com/makpromak/agent-doctor) · [`remotion-agent-factory`](https://github.com/makpromak/remotion-agent-factory) · [`telegram-ai-agent-starter`](https://github.com/makpromak/telegram-ai-agent-starter) · [`claude-code-pro-stack`](https://github.com/makpromak/claude-code-pro-stack) · [`claude-5-agent-debate-team`](https://github.com/makpromak/claude-5-agent-debate-team) · [`ai-dev-security-kit`](https://github.com/makpromak/ai-dev-security-kit)
