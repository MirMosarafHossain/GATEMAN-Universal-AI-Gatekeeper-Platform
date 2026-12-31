# 6. Edge, Offline, and Hardware Architecture

## Site Edge Node
Proposed responsibilities:
- Local device connectivity and orchestration
- Cached signed access policy and limited credentials
- Local event queue and synchronization
- Local SQLite state
- Local camera/NVR integration
- Supported local AI inference
- Secure time checks
- Health reporting and diagnostics

## Three-day connectivity-loss design target
The design goal is degraded local operation during a cloud/internet outage, potentially up to 72 hours, subject to hardware, storage, power, and site configuration testing. It is not a guarantee.

Potential local functions:
- Local RFID / OSDP / Wiegand / PIN checks as configured
- Pre-synchronized authorized credentials and policies
- Local camera recording where storage is available
- Same-LAN intercom and supported device control
- Local event queue and later synchronization
- Basic supported voice and local AI features
- Manual key, physical release, and emergency egress

Potentially limited functions:
- Remote push notifications and remote live view
- Cloud AI and cloud backup
- Remote visitor approval
- Cross-site features

## Physical safety
AI and cloud services must never bypass:
- Photocells / obstruction detection
- Safety edges / torque reversal
- Gate position and limit switches
- Emergency stop and interlocks
- Manual release and emergency egress

The Safety MCU must independently enforce the relevant safety inputs. Site-specific fail-safe / fail-secure behavior must be designed and commissioned by qualified personnel.

## Hardware categories
- Gate motor controller
- Electric strike / maglock / supported smart lock
- Doorbell camera, microphone, speaker
- ONVIF / RTSP cameras and NVR
- RFID / NFC / PIN readers
- Supported fingerprint readers
- Vehicle camera / ANPR input
- Siren and perimeter sensors
- Parcel locker / compartment sensors
- GATEMAN Edge Controller / Bridge

## Candidate components
ESP32-S3 or STM32 for selected controller functions; Linux ARM64/x86 edge compute; ONNX Runtime / TensorRT where suitable; go2rtc / MediaMTX for selected media workflows. Final hardware requires electrical, safety, environmental, performance, and regulatory assessment.
