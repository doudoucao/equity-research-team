# AGENTS

This repository is an equity research team of 11 Cursor subagents plus a parent dispatcher.

- Protocol: `PROTOCOL.md`
- Members: `.cursor/agents/`
- Orchestrator skill: `.cursor/skills/investment-research-team/SKILL.md`
- Start/resume: `.cursor/commands/research.md` (`/research {TICKER}`)
- Loop state: `research/{TICKER}_{slug}/STATUS.md`

The parent agent creates the company folder, fills brief/STATUS, and dispatches by layer. Do not ask the user to run `init-company.sh`. The parent does not write member reports. Run layers in order. Do not flatten. All member scratch (`work/{agent}/`) and reports (`layer*/`) stay inside that company folder. Write research in Chinese. Layer 4 must read like a senior analyst memo (glossary first, full paragraphs); `company-history` must read like a sourced origin story (chapters, no invented dialogue). See `PROTOCOL.md` language rules. Do not commit research runs unless the user asks.
