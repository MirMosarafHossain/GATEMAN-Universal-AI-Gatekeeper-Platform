# MVP Requirements and User Flows

## Actors
Resident, visitor, guard, site admin, installer, support admin (support is time-limited and audited), edge device.

## MVP capabilities
1. Site and unit setup; invite residents and guards.
2. Visitor request created by guard/tablet or visitor QR/phone web flow.
3. Resident approval/denial with expiry; timeout -> guard; no response -> deny/hold.
4. Guard console with queue, call resident, verify details, approve/deny according to site policy.
5. Pre-approved single-use and recurring passes with day/time windows and expiry by default.
6. Append-only access event history with who/what/when/site/gate/decision/evidence reference.
7. Camera snapshot/event clip integration where exact ONVIF/RTSP/NVR capability is verified.

## Visitor flow
Arrive -> notice/AI disclosure -> choose language -> bounded collection of name/purpose/unit -> validate pass or request resident approval -> policy engine decides -> guard fallback on timeout/uncertainty -> operator executes only after deterministic authorization -> sensor confirms state -> event recorded.

## Resident approval flow
Push notification -> approve/deny -> if unanswered, optional configured IVR/secondary resident/guard escalation -> timeout deny/hold. Push delivery is not guaranteed; show pending state and escalation state.

## Guard flow
Queue item -> inspect visitor-provided fields and available evidence -> call resident or verify pass -> approve/deny/manual route -> reason code -> monitor physical result. Guard action cannot bypass Safety MCU.

## Failure flows
- Cloud down: edge accepts only valid cached passes/credentials within lease; local guard workflow; queue events for sync.
- AI down: keypad/touch/guard path.
- Camera down: no visual identity claim; guard/manual checks.
- Motor fault/obstruction: Safety MCU/operator refuses or stops; show `FAULT` not `OPEN`.
- Resident no answer: deny/hold and guard escalation.

## Non-functional targets to validate
Initial targets: normal local policy decision <300 ms excluding human approval; visitor request API p95 <500 ms in a pilot environment; edge event durability under 72-hour WAN outage. These are engineering targets, not measured guarantees. Benchmark on chosen hardware and network.
