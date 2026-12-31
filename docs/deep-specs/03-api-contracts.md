# API Contracts (Illustrative OpenAPI Design)

Base path `/v1`. Require authenticated identity, tenant/site scope, server-side authorization, rate limits, request IDs and idempotency for state changes. This is a design example, not a deployed API.

## Visitor request
`POST /v1/sites/{siteId}/visits`
```json
{
  "visitor": {"displayName":"Example Visitor","phone":"+91…"},
  "unitId":"unit_123",
  "purpose":"Delivery",
  "requestedWindow":{"from":"2027-01-01T10:00:00+05:30","until":"2027-01-01T10:30:00+05:30"},
  "vehicle":{"plate":"optional","tagId":"optional"}
}
```
Response: `{ "visitId":"...", "status":"PENDING_APPROVAL", "expiresAt":"..." }`.

## Resident decision
`POST /v1/sites/{siteId}/visits/{visitId}/decision`
```json
{"decision":"APPROVE","reasonCode":"RESIDENT_CONFIRMED"}
```
Header: `Idempotency-Key`. Server checks membership, scope, schedule, visit status and policy version. Approval is not a motor command.

## Policy simulation
`POST /v1/sites/{siteId}/policy/simulate`
```json
{"subjectRef":"visitor:...","credentialRef":"credential:...","gateId":"gate_main","at":"2027-01-01T10:12:00+05:30"}
```
Returns allow/deny/step-up, reason codes and policy version. Simulation never actuates hardware.

## Gate command status
`GET /v1/sites/{siteId}/commands/{commandId}`
States: `ACCEPTED`, `EXECUTED`, `FAILED`, `UNKNOWN`. `EXECUTED` only after physical telemetry confirms the expected state. Command payload to edge includes target, command ID, expiry measured in seconds, nonce, signature and policy decision reference. Edge rejects replay, expired, wrong-site and duplicate commands.

## History
`GET /v1/sites/{siteId}/events?from=...&to=...&cursor=...&limit=...`
Permission-checked cursor pagination. Media access is a separate endpoint with short-lived URL and audit record.

## Error envelope
```json
{"error":{"code":"PERMISSION_DENIED","message":"You are not allowed to perform this action.","requestId":"req_..."}}
```
Never leak whether another tenant's visitor/user exists.

## Webhooks
Signed, timestamped, replay-protected, idempotent. Verify signature and event age; retries use stable event IDs. No webhook can directly bypass local policy.
