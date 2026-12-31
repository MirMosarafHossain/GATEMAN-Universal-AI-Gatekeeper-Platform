# 5. AI Integration Plan

## Provider mapping (proposed defaults)

| Provider | Proposed primary responsibilities |
|---|---|
| OpenAI | AI Copilot, visitor dialogue, natural-language interpretation, evidence-grounded assistance |
| Google Gemini | Multimodal and image understanding, visual event analysis, vehicle-image analysis support |
| Sarvam AI | Indian-language speech services and voice interaction, subject to verified model/API support |
| Self-hosted models | Supported local/offline inference and edge-side processing |

Provider capabilities, supported languages, model availability, pricing, regional access, data handling, and licensing must be checked against current official documentation and validated in tests before implementation.

## Central AI Router
The Router should:
- Accept a typed task request from an authorized backend service.
- Select only an approved provider/model for that task.
- Enforce tenant policy, privacy classification, and data minimization.
- Normalize responses into internal schemas.
- Apply timeouts, quotas, retries, and cost limits.
- Use a fallback only when it is task-compatible and privacy-approved.
- Record provider/model, latency, usage, errors, and route decisions without unnecessary personal data.
- Support provider disablement, model version pinning, and configuration audit.

## Voice pipeline
Audio input → VAD / audio handling → STT → language and intent processing → authorized backend tools → response validation → TTS → audio output.

Voice preferences should be separately configurable for:
- Main gate / smart lock spoken language
- Personal assistant language
- App UI language
- Visitor doorbell AI language
- Automatic visitor language detection
- Individual family member language
- Voice gender/style and speaking speed, where provider supports it

Voice alone is not authentication.

## AI confidence and abstention
- Treat model output as an untrusted observation or suggestion.
- Require evidence references for factual claims about visitors and events.
- Return `Unknown` or request human confirmation when evidence is insufficient.
- Never let AI confidence alone authorize access or disclose protected information.
- Conflicting local and cloud AI results must fail closed for automatic entry and use an approved step-up check or human review.

## Provider fallback
Do not blindly send a task or personal data to another provider. Verify task compatibility, data residency, retention, privacy terms, latency, cost, and permissions first.
