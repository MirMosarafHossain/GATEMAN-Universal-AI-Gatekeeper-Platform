# GATEMAN Claude Code project instructions

Read `PROJECT_CONTEXT.md`, `PROJECT_STATUS.md`, `SECURITY.md`, `docs/00-12-PROBLEM-RESOLUTION.md`, and all relevant `docs/deep-specs/` before changing code.

## Current implementation boundary
- The only runnable code currently present is a minimal Node.js local web/API scaffold.
- `/api/health` and `/api/status` are demo endpoints; they do not represent production readiness.
- There is no production database, authentication, tenant isolation, AI provider adapter, billing integration, camera integration, or gate/lock controller in this starter.
- The seven `.claude/agents/*.md` files are Claude Code subagent definitions, not seven separately hosted AI services.

## Mandatory safety rules
- Never let an LLM, agent, browser UI or cloud service directly energize a gate motor or unlock a door.
- Physical actuation requires deterministic local authorization, independent Safety MCU, interlocks, telemetry confirmation, commissioning and explicit owner approval.
- Preserve emergency egress and manual release. Do not bypass photocells, obstruction sensors, limit switches or E-stop.
- Never invent test results, certifications, integrations or compatibility claims.
- Never expose secrets, commit `.env`, deploy, spend money, publish, message customers, or operate hardware without explicit user approval.

## Workflow
CEO -> Product Manager -> Designer -> Developer (one approved feature) -> Tester -> separate security review where relevant. Failed tests return to Developer; after three unsuccessful fix cycles stop and ask the user. Marketer and Support prepare drafts only after approval.
