# Data Model and ERD (Proposed)

All tenant-owned tables include `tenant_id`; site-scoped records also include `site_id`. PostgreSQL RLS plus application authorization is mandatory. Never trust UI-only permissions.

## Core entities
- `tenants(id, name, region_id, status, created_at)`
- `sites(id, tenant_id, name, timezone, status)`
- `units(id, tenant_id, site_id, label)`
- `users(id, auth_subject, display_name, phone_ciphertext, status)`
- `memberships(id, tenant_id, site_id, unit_id, user_id, role, valid_from, valid_until, status)`
- `permissions(id, membership_id, action, resource_scope, schedule_json, expires_at)`
- `visitors(id, tenant_id, display_name, contact_ciphertext, created_at)`
- `visits(id, tenant_id, site_id, visitor_id, unit_id, purpose, status, starts_at, expires_at, created_by)`
- `credentials(id, tenant_id, site_id, visit_id, credential_type, keyed_hash, valid_from, valid_until, revoked_at)`
- `access_decisions(id, tenant_id, site_id, request_id, policy_version, decision, reason_code, evidence_refs, decided_by, decided_at)`
- `gate_commands(id, tenant_id, site_id, gate_id, decision_id, command_type, nonce, expires_at, signature, state)`
- `device_telemetry(id, tenant_id, site_id, device_id, state, fault_code, observed_at)`
- `access_events(id, tenant_id, site_id, event_type, actor_ref, subject_ref, gate_id, direction, occurred_at, source, evidence_ref, prev_hash, event_hash)`
- `media_assets(id, tenant_id, site_id, object_key, purpose, retention_until, legal_hold, encryption_key_ref, checksum)`
- `audit_log(id, tenant_id, actor_id, action, target_ref, reason, occurred_at, request_id)`
- `subscriptions(id, tenant_id, plan_code, status, period_start, period_end, provider_ref)`
- `ledger_entries(id, tenant_id, entry_type, amount_minor, currency, reference, idempotency_key, created_at)`

## Relationships
Tenant 1:N Site; Site 1:N Unit/Gate/Device; User N:M Site through Membership; Visitor 1:N Visit; Visit 1:N Credential; Access request 1:N Decision attempts (append-only); Decision 0:1 Gate command; Gate command 1:N telemetry events; Media asset linked to one or more events with explicit retention.

## Security rules
- Store pass secrets as keyed hashes; never plaintext QR/OTP secret.
- Encrypt phone numbers and plate numbers; use keyed hashes for exact lookup where required.
- Biometric templates, if ever approved, live in separate encrypted store and access domain.
- Event log is append-only; correction creates a superseding event, not destructive edit.
- Media URLs are short-lived and scoped; every view/download is audited.
- RLS test suite must prove cross-tenant reads/writes fail, including background jobs and admin paths.

## ERD sketch
```mermaid
erDiagram
 TENANT ||--o{ SITE : owns
 SITE ||--o{ UNIT : contains
 USER ||--o{ MEMBERSHIP : receives
 SITE ||--o{ MEMBERSHIP : scopes
 UNIT ||--o{ MEMBERSHIP : locates
 VISITOR ||--o{ VISIT : makes
 VISIT ||--o{ CREDENTIAL : issues
 VISIT ||--o{ ACCESS_DECISION : requests
 ACCESS_DECISION ||--o| GATE_COMMAND : authorizes
 GATE_COMMAND ||--o{ DEVICE_TELEMETRY : observed_by
 SITE ||--o{ ACCESS_EVENT : records
 ACCESS_EVENT }o--o{ MEDIA_ASSET : references
 TENANT ||--o{ SUBSCRIPTION : bills
```
