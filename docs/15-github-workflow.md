# 15. GitHub Workflow

## Repository name
`GATEMAN-Universal-AI-Gatekeeper-Platform`

## Suggested folders
```text
GATEMAN-Universal-AI-Gatekeeper-Platform/
├── README.md
├── docs/
│   ├── 01-project-overview.md
│   ├── 02-master-architecture.md
│   ├── 03-frontend.md
│   ├── 04-backend-and-apis.md
│   ├── 05-ai-integration.md
│   ├── 06-edge-offline-and-hardware.md
│   ├── 07-security-and-privacy.md
│   ├── 08-data-and-storage.md
│   ├── 09-billing-and-business.md
│   ├── 10-development-agent-team.md
│   ├── 11-testing-and-acceptance.md
│   ├── 12-roadmap-and-open-decisions.md
│   ├── 13-device-compatibility.md
│   └── 14-operations-and-global-scale.md
├── diagrams/
├── templates/
├── apps/
├── services/
├── edge/
├── hardware/
└── tests/
```

## Branch and review
- Protect the default branch.
- Use feature branches and pull requests.
- Require review and automated checks before merging.
- Keep architecture decisions in version control.
- Separate secrets and local environment files; commit only `.env.example` with placeholders.
- Never commit real API keys, certificates, private keys, passwords, camera credentials, or customer data.

## Suggested issue labels
`proposed`, `in-progress`, `implemented`, `tested`, `blocked`, `security`, `hardware`, `ai`, `documentation`, `needs-review`.

## Status discipline
Every feature should include owner, scope, dependencies, acceptance criteria, test evidence, and status. Do not describe proposed features as completed.
