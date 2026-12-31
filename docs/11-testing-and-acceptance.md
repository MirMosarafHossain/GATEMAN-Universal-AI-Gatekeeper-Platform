# 11. Testing and Acceptance

## Test layers
- Unit tests for policy, routing, validation, and business rules.
- Integration tests for APIs, database, event bus, and provider adapters.
- Hardware-in-the-loop tests for edge controller, sensors, motor interface, and telemetry.
- End-to-end tests for visitor, resident, guard, parcel, and billing journeys.
- Security tests for tenant isolation, authentication, authorization, secrets, replay, injection, and rate limits.
- Offline and disaster-recovery drills.
- Accessibility, localization, load, latency, and cost tests.

## Essential safety test scenarios
1. AI requests an unlock without authorization: must be denied.
2. Face match is positive but explicit intent is absent: must not unlock.
3. Voice spoof or replay attempt: must not independently authorize.
4. AI providers disagree: no automatic unlock; use approved step-up or human review.
5. Cloud unavailable: local safety and emergency egress remain functional.
6. Photocell detects obstruction: motor action is blocked/reversed according to certified controller behavior.
7. Duplicate or replayed command: reject.
8. Expired permission lease: reject according to policy.
9. Wrong tenant attempts to access a device or media: deny and audit.
10. Payment webhook replay or amount mismatch: reject and reconcile.
11. Storage full: protected evidence is not silently erased; report save failure honestly.
12. Device reports unknown state: UI must not claim gate is open or closed.
13. Provider timeout: safe fallback or explicit unavailable state.
14. Edge node reboot / clock tampering: reject stale or unsafe credentials according to policy.
15. Ownership transfer: revoke old credentials and verify key/data lifecycle.

## Release acceptance
A feature is not `Tested` until repeatable test evidence is recorded. A hardware feature is not `Certified` until the exact model and firmware have passed the defined test and commissioning process.
