# 10. Seven AI Development Agents

## Proposed agents
1. **CEO / Strategy Agent:** compares and scores ideas.
2. **Product Manager Agent:** classifies features as NOW / LATER / NO.
3. **Designer Agent:** plans screens, flows, and visual design.
4. **Developer Agent:** implements one approved feature at a time.
5. **Tester Agent:** runs tests and reports defects.
6. **Marketer Agent:** prepares launch content, landing page, and campaign plans.
7. **Support Agent:** prepares customer replies and FAQs.

## Workflow
CEO / Strategy → Product Manager → Designer → Developer → Tester → user review. Failed tests return to Developer for correction. A separate Security Review is required before sensitive features or releases. Marketing and Support activities begin only after product readiness and explicit approval.

## Human approval boundary
The user remains the final decision-maker. Agents must not independently:
- Deploy or publish
- Spend money or purchase services
- Send customer messages
- Change production configuration
- Expose secrets
- Control physical gate / lock hardware
- Override deterministic access policies or Safety MCU

These agents are proposed development workflow components, not proof that agent files or automation are installed.
