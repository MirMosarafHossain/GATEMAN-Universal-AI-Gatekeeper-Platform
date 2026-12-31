# Seven-Agent Operating Model for GATEMAN

## Agents
CEO/Strategy; Product Manager; Designer; Developer; Tester; Marketer; Support. Their full role prompts are in `.claude/agents/`.

## Flow
CEO reviews market/MVP -> user chooses -> PM writes NOW/LATER/NO and acceptance checks -> Designer defines screen/flow/states -> Developer implements one feature -> Tester runs real tests -> failed result returns to Developer (max 3 cycles) -> user approves -> Marketer drafts launch content -> Support prepares FAQ and triage.

## Safety/security review
Tester is not the security auditor. Authentication, tenant isolation, payment, media, device commands, firmware and hardware require separate security review and, where appropriate, professional review/HIL testing.

## Stop conditions
Missing product decision, ambiguous safety requirement, missing provider credentials, unsupported device, failed tests after 3 cycles, high-severity security issue, or request to deploy/spend/send/control hardware -> stop and ask user.

## Outputs
`startup/1-decision.md`, `startup/2-features.md`, `startup/3-screens.md`, `startup/4-launch.md`, `startup/5-faq.md`, plus feature implementation/test report. Agents must not overwrite unrelated docs or claim unverified completion.
