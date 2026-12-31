# 4. Backend and API Architecture

## Candidate backend
NestJS / TypeScript or Go for core services; Python / FastAPI for selected AI and computer-vision services. Final choice should follow prototype benchmarks, team capability, operational cost, and security review.

## Service boundaries
- Tenant and Site Management
- Identity, Authentication, MFA, Passkeys, Sessions
- Family / Resident / Staff Management
- Visitor and Invitation Management
- Deterministic Access Policy Engine
- Gate / Lock Command Orchestration
- Device Registry and Compatibility
- Camera / NVR / Media Access
- ANPR and Vehicle Workflow
- Parcel Management
- Event History and Evidence
- Notification Service
- AI Router and Provider Adapters
- Billing / Subscription / GATE COINS Ledger
- Audit, Monitoring, and Support

## API conventions
- REST with OpenAPI 3.1 for resource and administrative operations.
- WebSocket / Server-Sent Events for status and event updates.
- WebRTC / SIP for supported real-time audio/video workflows.
- MQTT over mutual TLS for device and edge messaging where appropriate.
- Signed webhooks for payment and external event notifications.

## Backend requirements
- Validate every request server-side.
- Enforce tenant and site authorization at every data access boundary.
- Use idempotency keys for payment and command operations.
- Use schema validation and versioned APIs.
- Apply rate limits, quotas, request-size limits, timeouts, and circuit breakers.
- Keep business authorization separate from AI inference.
- Never trust client-supplied role, tenant, device state, or payment status.
