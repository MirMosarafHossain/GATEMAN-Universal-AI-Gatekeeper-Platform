# 14. Operations and Global Scale

## Regional architecture
- Regional cloud cells handle tenant/site workloads and data locality.
- A global control plane manages routing, global configuration, and service discovery without becoming a single point of failure for local safety.
- Tenant-to-region routing should be explicit and auditable.
- Cross-region replication must respect legal and contractual data-residency requirements.

## Capacity planning
A planning estimate of 50,000–100,000 homes per regional cell has been discussed as an illustrative starting point only. It must be validated through load tests, workload profiles, storage estimates, and failure testing. Do not publish as a guaranteed capacity.

## Video and media
- Prefer local recording and metadata-first cloud synchronization where suitable.
- Use on-demand live video and region-aware media delivery.
- Evaluate WebRTC / TURN costs, bandwidth, privacy, and connectivity.
- Do not assume all cameras support the same streaming or playback features.

## Reliability
- Gradual OTA rollout (for example 1%, then 10%, then wider) with health gates and rollback.
- Queue and retry cloud synchronization with ordering and idempotency.
- Edge should continue supported local functions when cloud control plane is unavailable.
- RTO/RPO, uptime, and recovery claims require measured drills.

## Vendor shutdown resilience
- Prefer standards-based interfaces.
- Maintain adapters and avoid unnecessary vendor lock-in.
- Dual-source critical components where feasible.
- Keep spare inventory targets as proposals only.
- Replacement may require recertification and recommissioning; do not promise drop-in replacement.
