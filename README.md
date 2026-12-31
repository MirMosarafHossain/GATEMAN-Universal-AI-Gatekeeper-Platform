<<<<<<< HEAD
# GATEMAN — Laptop + GitHub Development Starter

**Release:** 0.2.0 starter scaffold  
**Status:** Runnable local demo scaffold + architecture blueprint + seven Claude Code subagent definitions. Not a production GATEMAN release.

## Run locally

Requirements: Node.js 20+ and npm. No npm package installation is required for the current minimal scaffold.

```bash
npm start
```

Open `http://127.0.0.1:3000`. Health endpoint: `http://127.0.0.1:3000/api/health`.

Run checks:

```bash
npm test
npm run check
```

Optional container run:

```bash
docker compose up --build
```

## Claude Code agents

Seven project subagents are in `.claude/agents/`: `ceo`, `product-manager`, `designer`, `developer`, `tester`, `marketer`, and `support`. They are invoked by Claude Code; they are not independent hosted AI accounts. Read `CLAUDE.md` and `START_HERE_BENGALI.md` first.

## GitHub

See `docs/15-github-workflow.md` and `START_HERE_BENGALI.md`. `.gitignore` excludes `.env`; commit `.env.example`, never real secrets.

## What actually runs in this ZIP

- A small Node.js HTTP server.
- A static GATEMAN landing/dashboard starter page.
- `/api/health` and `/api/status` demo endpoints.
- A Node built-in test for the health endpoint.
- Dockerfile and compose file for the same minimal starter.

## What does not run yet

No production authentication, tenant/RLS database, real AI API adapters, camera/NVR, ANPR, visitor workflows, payment gateway, cloud storage, notification provider, physical gate/lock driver, Edge Node, or independent Safety MCU is implemented or connected. The architecture documents describe the target system; they are not proof of implementation.

## Safety

Never connect this starter directly to a live gate or lock. AI must not directly actuate hardware. Production access control requires deterministic local policy, independent Safety MCU, safety interlocks, telemetry, secure commissioning, manual release and emergency egress.

## Documentation

Start with `PROJECT_CONTEXT.md`, `PROJECT_STATUS.md`, `docs/00-12-PROBLEM-RESOLUTION.md`, and `docs/deep-specs/`. Open decisions are listed in `docs/deep-specs/11-open-decisions-register.md`.
=======
# GATEMAN-Universal-AI-Gatekeeper-Platform
GATEMAN is a Universal AI Gatekeeper Platform for smart access control, AI visitor management, security monitoring, family management, gate and lock automation, vehicle recognition, and parcel management, powered by cloud AI, edge computing, and independent hardware safety.
>>>>>>> eb0077f422a2388091eac0af8247e15e31e812e2
