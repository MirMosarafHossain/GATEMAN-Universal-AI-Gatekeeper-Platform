# Twelve Major Problem Areas — Resolutions and Acceptance Gates

These are design resolutions, not proof that the product has already passed them.

## 1. Scope is too broad
**Resolution:** narrow MVP to apartments/gated communities; one vehicle gate, one pedestrian gate, resident/guard/visitor workflows. Hospitals, schools, factories, hotels and private homes become later templates after separate discovery and compliance review.
**Acceptance:** MVP backlog contains only the selected wedge; every later feature is tagged LATER or OUT.

## 2. Replacing guards is unsafe and commercially premature
**Resolution:** guard-in-the-loop. Guard console receives escalations, can verify visitor details, and has documented override with audit. AI assists; it does not remove human judgment.
**Acceptance:** AI uncertainty, two failed voice turns, resident timeout, hardware fault, or network issue routes to guard/manual fallback.

## 3. Open-ended gate conversation is slow and prompt-injectable
**Resolution:** bounded dialogue collects a fixed set: visitor name, purpose, unit/person, credential/pass, vehicle details if relevant. Use natural language only as an input interface. Two failed turns -> guard; keypad/touch/QR fallback.
**Acceptance:** dialogue terminates within configured turn/time limit; untrusted speech cannot change policy or reveal private data.

## 4. AI and physical actuation create catastrophic coupling
**Resolution:** separate identity observation, explicit intent, authorization, and physical safety. AI returns a typed proposal only. Deterministic local policy evaluates permission. Independent Safety MCU checks photocell, obstruction, limit switches, safety edge, E-stop and operator state.
**Acceptance:** no direct AI-to-relay path; replay, expired command, wrong tenant/site, obstruction and conflicting AI tests cannot cause unsafe movement.

## 5. Custom hardware multiplies certification and service burden
**Resolution:** begin with certified third-party gate operators and off-the-shelf cameras. GATEMAN bridge uses isolated dry-contact signaling and sensor inputs; never switches motor power or bypasses the operator safety circuit. Delay custom parcel lockers.
**Acceptance:** each supported model has wiring/commissioning sheet, exact firmware, test report and compatibility tier.

## 6. Crowded market and unclear differentiation
**Resolution:** validate differentiation around multilingual voice-assisted visitor intake, resilient offline workflows, guard escalation and device interoperability. Compare alternatives through documented customer interviews and competitor research, not invented market claims.
**Acceptance:** at least 10 structured discovery interviews and 2 pilot-site letters of intent before broad commercial build (targets, not evidence yet).

## 7. MVP feature prioritization and maturity confusion
**Resolution:** NOW: visitor pass, resident approval, guard console, event audit/history, basic camera event integration, site/role management. LATER: ANPR automation, multi-property, advanced copilot, parcel hub, predictive maintenance, unattended voice. NO: AI-danger scoring, face-only unlock, universal closed-device compatibility.
**Acceptance:** every feature has owner, risk, Done-when criteria, dependencies, and maturity label.

## 8. Missing human fallback, manual release and emergency access
**Resolution:** guard console, physical operator key/release, audited software override for authorized roles, emergency responder process that does not wait for resident approval. Fire/evacuation behavior must be designed with site fire-safety professionals and the certified operator.
**Acceptance:** outage and emergency drills demonstrate manual egress; app/subscription/cloud cannot block emergency release.

## 9. Installation, device health and updates are under-specified
**Resolution:** installer commissioning app with camera view/angle check, sensor tests, gate travel/obstruction checks, sign-off and as-built record. Monitor camera blocked/moved, disk, temperature, UPS, clock drift, gate faults, connectivity. Signed OTA with staged rollout and rollback.
**Acceptance:** commissioning checklist signed; update signature verified; rollback drill completed on bench before field rollout.

## 10. Accessibility, privacy, fraud and non-smartphone use
**Resolution:** keypad/touch, phone/IVR approval, printed/spoken pass option, captions, visual/audio prompts, accessible mounting and contrast. Gate notice, purpose limitation, retention/deletion workflow, access logs for footage views, rate limits, repeat-attempt controls, duress procedure.
**Acceptance:** usability tests across target users; privacy notice and retention schedule reviewed; abuse/rate-limit tests pass.

## 11. Camera/ANPR/face recognition can be wrong or spoofed
**Resolution:** plate is a claim, not identity; pair with RFID/approved pass/guard or resident approval. OCR confidence thresholds and manual correction. Face recognition off by default until lawful basis, notice, consent/other valid basis, security and retention controls reviewed. Never face/voice-only unlock.
**Acceptance:** night/rain/glare/angle/printed-plate test sets; uncertain result abstains; identity mismatch never auto-opens.

## 12. Offline revocation, stale policy and cloud failure
**Resolution:** edge keeps deterministic policy and cached credentials. Short-lived offline leases: resident/owner up to 7 days with daily heartbeat; guest/staff 6–24 hours; high-security 1–4 hours, configurable and fail-closed. Display policy freshness. Local passes/registered credentials only. Events have unique IDs and idempotent sync. Out-of-band revoke is best effort, not guaranteed. Conflicting edge decisions deny automatic entry and request guard review.
**Acceptance:** 72-hour outage simulation, stale credential expiry, duplicate sync, clock rollback, revocation and recovery tests. Emergency egress exempt.

## Cross-cutting release gate
No public pilot until: access-control threat model approved; physical safety HIL tests pass; privacy/legal review completed; exact device compatibility documented; restore and rollback drills pass; guard fallback is staffed; incident response and support ownership are defined.
