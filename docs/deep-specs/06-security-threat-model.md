# Security Threat Model and Release Checklist

## Assets
Physical safety, tenant separation, identities/credentials, visitor data, camera/audio/video, biometric data if ever enabled, gate commands, audit records, billing, device certificates, provider secrets.

## Threat actors
Unauthenticated visitor, malicious resident/guard/installer, compromised phone, cloned QR/plate, replay attacker, network attacker, malicious tenant admin, compromised provider, insider/support operator, supply-chain attacker, ransomware, physical tampering.

## High-risk threats and controls
- Cross-tenant data exposure -> PostgreSQL RLS, tenant-scoped object keys, app authorization, automated isolation tests.
- Replay/open-command forgery -> mTLS, signed short-lived commands, nonce, idempotency, monotonic time, replay cache.
- AI prompt injection -> untrusted input boundary, strict tool allowlist, typed schema, no direct actuation, evidence grounding.
- Face/voice spoof -> no biometric-only unlock; independent credential and authorization.
- Camera compromise -> VLAN isolation, no default passwords, disable UPnP/P2P where possible, signed firmware, least privilege.
- Insider media access -> reason-required access, short-lived URLs, audit, alerts, legal hold controls.
- Device key theft -> per-device certificates, secure element/TPM where available, revocation and re-enrollment process.
- Ransomware/data loss -> immutable/offline backups, restore drills, least privilege, monitoring.
- Clock rollback -> secure RTC/high-water mark; reject time-inconsistent passes.
- Edge split-brain -> single-writer/fencing or explicitly designed quorum; conflicting allow/deny fails closed for automatic entry.

## Release checklist
MFA/passkeys; least privilege; secrets manager; secret scanning; SAST/SCA/SBOM; dependency pinning; signed artifacts; API rate limits; WAF; audit logs; tenant RLS; encryption in transit/at rest; backup restore; incident playbook; pen test; privacy/legal review; hardware-in-loop test; staged rollout/rollback.

## Privacy
Collect minimum data, disclose AI/recording, define purpose and retention, access/deletion request workflow, retention expiry, legal hold, export and ownership transfer. Face recognition is off by default until jurisdiction-specific legal basis and privacy review. No covert GPS tracking.
