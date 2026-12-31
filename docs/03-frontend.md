# 3. Frontend Architecture

## Candidate applications
- **Mobile:** Flutter for Android and iOS.
- **Web:** React / Next.js with TypeScript.
- **Desktop:** Tauri v2 with a web frontend.
- **Guard Console:** responsive web or dedicated tablet interface.
- **Installer App:** guided commissioning, device diagnostics, and sign-off.
- **Visitor UI:** doorbell interaction and visitor-facing status, where hardware supports it.

These are candidate technologies, not final locked decisions.

## Shared interface modules
- Dashboard / Universal Command Center
- Visitor queue and live doorbell conversation
- Gate and lock status / permitted controls
- Family and staff profiles
- Entry / exit timeline
- Camera live view and authorized recordings
- Parcel intake and collection
- Vehicle records and ANPR review
- Guard shifts and incidents
- Device Manager and health
- AI preferences and language
- Storage and evidence
- Subscription and billing
- Notifications, audit, and settings

## UX requirements
- Clearly distinguish observed facts, AI suggestions, and verified system states.
- Display device connectivity and last telemetry timestamp.
- Do not display an action as successful until backend/device confirmation.
- Show offline/degraded mode clearly.
- Require confirmation for consequential administrative actions.
- Provide accessible controls, clear error states, and localization.
