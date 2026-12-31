# GATEMAN Canonical Project Context

## Product
GATEMAN is a proposed multi-tenant AI-assisted gatekeeper and access-management platform. The long-term vision includes visitor management, gate/door access workflows, family/tenant profiles, event history, guard console, cameras, vehicles, parcel workflows, AI copilot, offline edge, device health, billing, and regional SaaS operations.

## First market wedge
For the first build, target apartment buildings and gated communities in India, approximately 20–300 units as a hypothesis to validate. Start with one vehicle entrance and one pedestrian entrance, with a human guard always available as fallback. Sell guard augmentation and safer workflows, not replacement of guards.

## Non-negotiable access safety
AI models only interpret/collect intent and provide suggestions. They never directly command a motor or lock. Flow: visitor/resident request -> AI or UI intent capture -> deterministic local Access Policy Engine -> independent Safety MCU -> certified operator/lock interface -> physical sensor feedback -> audit/UI. No green face match or AI consensus alone authorizes access. No command is considered executed until physical telemetry confirms it. Manual release and emergency egress remain available during outages, subscription expiry, and cloud failure.

## AI providers (proposed routing)
- OpenAI: conversational visitor flow, AI copilot, bounded natural-language intent extraction, evidence-grounded history query planning.
- Gemini: image/multimodal interpretation and visual event summaries; not sole identity proof or access authority.
- Sarvam: Indian-language speech services only after verifying the exact model, language, accent, streaming, retention, and terms.
- Self-hosted: local/edge vision and offline tasks where benchmarked and suitable.
- Provider-agnostic router: task allowlists, schemas, timeouts, quotas, privacy filtering, audit, and compatible fallback. No blind fallback of personal/biometric data.

## Platform proposal
Flutter mobile; React/TypeScript web console; Tauri desktop only if justified; NestJS modular monolith; Python AI/vision workers; Go edge agent; PostgreSQL with tenant RLS; SQLite at edge; object storage; MQTT 5/mTLS; REST/OpenAPI; WebSocket/SSE; WebRTC for live media. Final stack is subject to prototype, licensing, performance, and team validation.

## Roles
Property owner/admin, tenant/resident, family member, guard, facility manager, installer, support operator, service account/device. Role grants must be site-scoped, time-bounded where relevant, and revocable.

## Product maturity labels
`PROPOSED` = blueprint only. `IMPLEMENTED` = code exists. `TESTED` = repeatable test evidence exists. `FIELD-VERIFIED` = exact device/model/firmware and installation were tested in real conditions. Do not promote status without evidence.

## Agent boundaries
The seven agents are advisory/workflow subagents. The user is boss. No agent can deploy, publish, message a customer, spend money, change production permissions, or operate physical hardware without explicit user approval. The Developer must not expose secrets. Tester must report only tests actually run.
