# 8. Data and Storage Architecture

## Candidate data technologies
- PostgreSQL with Row-Level Security for core relational data.
- Redis for selected cache and short-lived coordination.
- NATS or Kafka as event-stream candidates.
- Object storage for encrypted media and evidence.
- Optional TimescaleDB for time-series workloads.
- Optional pgvector for approved vector-search use cases.

## Hybrid storage
The proposed storage model combines:
1. GATEMAN-managed cloud storage
2. User-authorized cloud storage (where a supported integration exists)
3. Local NVR / NAS / edge storage

Never store users' cloud passwords. Use supported OAuth authorization and scoped tokens.

## Proposed retention
- Default managed-media retention target: 90 days, configurable by plan, site policy, and legal requirements.
- Protected evidence archive / legal hold requires explicit authorization.
- Storage warnings at 80%, critical at 90%, full at 100%.
- Do not silently delete protected evidence.
- If evidence cannot be saved, report `EVIDENCE_NOT_SAVED`; never show a false success state.
- Do not delete local copies solely because an upload was initiated; verify upload integrity and policy first.

## Evidence metadata
Store source device, site, timestamp, direction if observed, event type, confidence/verification status, retention class, access audit, and integrity metadata. A hash supports integrity checking but does not by itself prove complete erasure or legal admissibility.
