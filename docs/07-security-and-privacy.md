# 7. Security and Privacy

## Identity and access
- MFA / passkeys for privileged accounts.
- Least-privilege roles and granular permissions.
- Tenant and site isolation enforced server-side and in the database.
- Short-lived sessions and device credentials.
- Revocation and audit for lost devices and staff changes.

## AI safety
- AI cannot directly control physical actuators.
- Face, voice, OCR, and number plate alone cannot unlock.
- Visitor statements are unverified until independently established.
- AI summaries must be linked to available evidence and marked with uncertainty.
- Human confirmation is required for uncertain or high-risk workflows.

## Device and command security
- Mutual TLS where supported.
- Per-device certificates and revocation.
- Signed, short-lived, nonce-protected commands.
- Secure boot and signed OTA where hardware supports it.
- Secrets stored in server-side secret manager.
- Network segmentation and unique device credentials.
- Disable unnecessary UPnP / exposed remote services where possible.

## Development security
- Threat modeling and secure SDLC.
- SAST, SCA, SBOM, secret scanning, and dependency review.
- DAST and API authorization tests.
- Branch protection and code review.
- Signed release artifacts and firmware.
- Independent penetration testing before production.

## Privacy
- Face recognition off by default until lawful basis, notice, consent where required, retention, deletion, and access controls are established.
- Minimize personal data sent to third-party AI providers.
- Use tenant-specific retention and access policies.
- Provide data export and deletion workflows, subject to legal holds and applicable law.
- No covert GPS tracking of family members.
- Movement history only describes events observed within connected camera / gate coverage.
- Do not claim compliance or certification without legal review and evidence.
