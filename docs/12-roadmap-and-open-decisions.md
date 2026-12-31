# 12. Roadmap and Open Decisions

## Suggested implementation phases

### Phase 0 – Foundation
- Finalize requirements and threat model.
- Establish repository structure, coding standards, CI, secrets handling.
- Define tenant/site/user/device data model.
- Define access-policy and safety interfaces before UI automation.

### Phase 1 – Software prototype
- Authentication, roles, tenant/site isolation.
- Device registry and simulator.
- Visitor and resident workflows.
- Deterministic Access Policy Engine.
- Audit trail and command lifecycle.

### Phase 2 – Edge and hardware prototype
- Select exact motor/controller, camera, and reader models.
- Build edge-to-controller interface.
- Integrate physical telemetry and safety inputs.
- Conduct supervised hardware-in-the-loop tests.

### Phase 3 – AI integrations
- Implement provider adapters and central router.
- Add voice, conversation, visual analysis, and evidence validation.
- Verify provider capabilities, cost, privacy, and fallback.
- Test prompt injection and unsafe tool-call attempts.

### Phase 4 – Storage, billing, and operations
- Hybrid storage and retention.
- Hosted payment integration and ledger.
- Monitoring, backup, disaster recovery, support workflows.

### Phase 5 – Pilot and scale
- Limited controlled pilot.
- Independent security and safety review.
- Fix defects and document exact compatibility.
- Gradual rollout with rollback.

## Open decisions requiring validation
- Final backend framework and deployment platform.
- Exact AI models and provider contracts.
- Exact camera, motor, lock, reader, and edge hardware models.
- Regional hosting and data residency.
- Applicable legal and safety standards for each deployment country and device type.
- RTO/RPO and disaster-recovery targets.
- Final retention, consent, and deletion policies.
- Production costs, pricing, and service-level commitments.
- Offline permission lease policy and multi-edge consistency model.
- Evidence storage allocation and full-vault behavior.
