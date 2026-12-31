# 13. Device Compatibility Policy

GATEMAN must not claim “works with everything.” Compatibility is exact-model, firmware, interface, feature, and test specific.

## Compatibility tiers
- **Certified:** exact model and firmware tested against documented acceptance tests.
- **Standard:** uses an open supported standard, but exact model validation may still be pending.
- **Basic:** limited relay/sensor functions only.
- **Unsupported:** closed interface, inaccessible API, unsafe integration, or insufficient documentation.

## Proposed interface strategy
- Gate motors: isolated dry-contact OPEN / CLOSE / STOP where supported, plus independent position / limit sensing. Never bypass the motor's safety circuit.
- Wired locks: supported electric strike / maglock integration with site-specific fail-safe/fail-secure design and door sensing.
- Closed smart locks: only supported Matter / Zigbee / Z-Wave / Thread / BLE or official API / SDK integrations. Closed cloud-only products may be unsupported.
- Cameras: ONVIF / RTSP or supported NVR / vendor API. RTSP live view does not guarantee historic recording retrieval.
- RFID: OSDP v2 preferred where supported; Wiegand is legacy and may lack encryption.
- Fingerprint: use supported standalone relay / standard interface; do not extract templates from closed scanners.

## Initial certification strategy
Start with a small set: 2–3 motor models, 3–4 camera models, and 1–2 RFID readers. These are planning targets, not claims of current compatibility.

## Installer commissioning
Record model, firmware, wiring/interface, safety checks, test results, site configuration, installer identity, and sign-off. Do not enable remote automatic opening until commissioning is complete and authorized.
