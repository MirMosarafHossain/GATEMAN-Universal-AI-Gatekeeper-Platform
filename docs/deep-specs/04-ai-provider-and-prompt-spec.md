# AI Provider Router and Task Contracts

## Router policy
Map task -> approved provider adapter -> schema validation -> evidence validation -> policy-safe result. Maintain per-task allowlists. Timeouts, quotas, circuit breakers, retries only for idempotent read tasks, and cost telemetry. Fallback only when data classification and task compatibility permit. Do not send biometric templates, raw visitor audio/video, or sensitive identifiers to a fallback provider without explicit approved basis and contractual review.

## Proposed mapping
| Task | Primary | Alternate | Guardrail |
|---|---|---|---|
| Bounded visitor dialogue / intent extraction | OpenAI | approved local NLU | Structured fields only; no access decision |
| AI copilot / natural-language history query planning | OpenAI | self-hosted model | Read-only; permission-checked query plan; cite event IDs |
| Image/event summary | Gemini | self-hosted vision | Observation only; never identity proof |
| Indian-language STT/TTS | Sarvam | other verified provider/local | Verify exact language/model/streaming/retention support |
| Offline person/vehicle detection | self-hosted | none | Local benchmark; confidence-aware; no auto-unlock |
| OCR/ANPR | self-hosted or vetted service | alternate OCR | Plate is a claim; pair with tag/pass/approval |

## Typed visitor intent output
```json
{
  "schemaVersion":"1.0",
  "intent":"REQUEST_VISITOR_ENTRY",
  "visitorName":{"value":"Asha","source":"spoken","confidence":0.91},
  "unitLabel":{"value":"B-204","source":"spoken","confidence":0.84},
  "purpose":{"value":"Delivery","source":"spoken","confidence":0.95},
  "missingFields":["resident_confirmation"],
  "requiresHumanReview":false
}
```
Confidence values are illustrative and must be calibrated. Unknown fields remain null; do not guess. Prompt injection in visitor speech is untrusted content. It cannot modify system policy, retrieve family history, or request arbitrary tools.

## Evidence-grounded history response
Every factual claim must reference event IDs and timestamps. Missing evidence -> `NOT_IN_RECORD`. Natural language becomes a permission-checked read-only filter, never arbitrary SQL. AI cannot access media unless user permission and audit checks pass.

## Voice pipeline
VAD -> STT -> language/intent parse -> deterministic backend tool allowlist -> validation -> response text -> TTS. Voice alone is not authentication. After two failed turns, transfer to guard/keypad/touch. Announce AI and recording notice as required by site policy.

## Evaluation
Build consented language/accent/noise datasets; measure field extraction precision/recall, false accept, false reject, abstention, latency and cost. Release gates by language/site. Unknown/uncertain must abstain. No AI confidence threshold alone unlocks a gate.
