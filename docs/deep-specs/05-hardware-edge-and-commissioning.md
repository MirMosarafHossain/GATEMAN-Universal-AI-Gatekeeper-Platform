# Hardware, Edge and Commissioning Specification

## Physical architecture
GATEMAN Edge Node -> isolated Universal Edge Controller I/O -> certified gate operator/lock controller. Independent Safety MCU/operator safety chain supervises obstruction, photocells, safety edge, limit switches, E-stop and manual release. GATEMAN never switches motor mains or bypasses safety inputs.

## Interfaces
- Gate operator: isolated dry-contact OPEN/CLOSE/STOP where manufacturer permits; separate position/fault inputs. Exact terminal mapping must come from vendor manual and electrician/installer verification.
- Cameras: ONVIF Profile T / RTSP where supported; isolated camera VLAN; unique credentials; no assumption that live RTSP provides historical playback.
- Access readers: OSDP Secure Channel preferred; Wiegand only legacy, with risk documented.
- Smart locks: official API/SDK, Matter or supported standard only. Closed cloud-only lock = unsupported.
- Edge-device messaging: MQTT 5 with per-device mTLS identity and topic ACL.

## Command envelope
`command_id`, `tenant_id`, `site_id`, `device_id`, `operation`, `issued_at`, `expires_at`, `nonce`, `policy_decision_id`, `signature`. Commands are short-lived, one-use, scoped, idempotent and signed. On clock uncertainty, stale commands fail closed.

## Offline
Local SQLite event queue, secure RTC/monotonic high-water time, deterministic local policy, cached signed leases, local RFID/PIN/approved credentials, local guard console, local camera recording if configured. Do not rely on open-ended cloud conversation offline. Cloud sync uses stable event IDs and deduplication. If rules stale beyond lease, deny automatic entry and route to guard; emergency egress remains available.

## Commissioning checklist
1. Record make/model/firmware, serial, interface and vendor manual.
2. Verify physical isolation and wiring against manufacturer instructions.
3. Test open/close/stop without AI; verify sensor feedback.
4. Test photocell/obstruction/safety edge/E-stop/manual release using approved installer procedure.
5. Test power loss, WAN loss, edge reboot, duplicate command, expired command and sensor fault.
6. Verify camera image, timestamp, privacy mask, retention and permissions.
7. Verify UPS and local recording; document measured runtime.
8. Sign commissioning report; only then mark exact model/firmware compatibility status.

## Compatibility tiers
Certified = exact model/firmware tested; Standard = open standard supported, exact model test pending; Basic = limited relay/sensor only; Unsupported = closed/no approved interface. Never claim universal compatibility.
