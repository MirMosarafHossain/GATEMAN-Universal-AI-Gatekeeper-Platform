# 2. Master System Architecture

## Architecture overview

```mermaid
flowchart TB
  subgraph CLIENTS["Client Applications"]
    MOB["Flutter Mobile App"]
    WEB["React / Next.js Web"]
    DESK["Tauri Desktop"]
    GUARD["Guard Console"]
    INSTALL["Installer App"]
    VIS["Visitor Doorbell UI"]
  end

  subgraph ACCESS["API and Communication"]
    WAF["WAF / Rate Limits"]
    API["API Gateway"]
    AUTH["Authentication / MFA / Passkeys"]
    REST["REST APIs"]
    REALTIME["WebSocket / SSE"]
    MEDIA["WebRTC / SIP"]
    MQTT["MQTT over mTLS"]
  end

  subgraph SERVICES["Backend Services"]
    TENANT["Tenant and Site"]
    USERS["User / Family / Staff"]
    VISITOR["Visitor Management"]
    POLICY["Deterministic Access Policy Engine"]
    GATE["Gate / Lock Orchestration"]
    CAMERA["Camera / NVR"]
    ANPR["Vehicle / ANPR"]
    PARCEL["Parcel Management"]
    HISTORY["Event / History"]
    DEVICE["Device Registry"]
    BILL["Billing / GATE COINS"]
    NOTIFY["Notifications"]
    AUDIT["Audit Service"]
  end

  subgraph AI["AI Services"]
    ROUTER["Provider-Agnostic AI Router"]
    OAI["OpenAI Adapter"]
    GEM["Gemini Adapter"]
    SAR["Sarvam Adapter"]
    LOCAL["Self-hosted Model Adapter"]
    STT["Speech-to-Text"]
    TTS["Text-to-Speech"]
    VISION["Vision / OCR / Image Analysis"]
    VALIDATE["Evidence and Confidence Validation"]
  end

  subgraph EDGE["Site Edge Node"]
    EDGEAGENT["Edge Agent"]
    CACHE["Signed Policy / Credential Cache"]
    SQLITE["Local SQLite / Queue"]
    LOCALAI["Local Inference"]
    NVR["Local NVR / NAS"]
    CLOCK["Secure Time Checks"]
  end

  subgraph SAFETY["Independent Physical Safety"]
    MCU["Safety MCU"]
    SENSORS["Photocells / Edges / Limits / E-stop"]
    RELAY["Isolated Motor / Lock Interface"]
  end

  subgraph HARDWARE["Physical Devices"]
    MOTOR["Gate Motor"]
    LOCK["Smart Lock / Electric Strike"]
    DOORBELL["Camera / Mic / Speaker"]
    ACCESS["RFID / NFC / PIN / Fingerprint"]
    CAM["ONVIF / RTSP Cameras"]
    PARCELBOX["Parcel Locker"]
  end

  subgraph DATA["Data and Infrastructure"]
    PG["PostgreSQL + Tenant RLS"]
    REDIS["Redis / Cache"]
    BUS["Event Bus / Queue"]
    OBJECT["Encrypted Object Storage"]
    REGIONS["Regional Cloud Cells"]
    CONTROL["Global Control Plane"]
    OBS["Monitoring / SIEM / Backups"]
  end

  MOB --> WAF
  WEB --> WAF
  DESK --> WAF
  GUARD --> WAF
  INSTALL --> WAF
  VIS --> WAF
  WAF --> API --> AUTH
  API --> REST
  API --> REALTIME
  API --> MEDIA
  API --> MQTT
  REST --> SERVICES
  REALTIME --> SERVICES
  MQTT --> EDGEAGENT
  SERVICES --> ROUTER
  ROUTER --> OAI
  ROUTER --> GEM
  ROUTER --> SAR
  ROUTER --> LOCAL
  OAI --> VALIDATE
  GEM --> VISION --> VALIDATE
  SAR --> STT
  SAR --> TTS
  LOCAL --> LOCALAI
  VALIDATE --> SERVICES
  POLICY --> GATE
  GATE --> EDGEAGENT
  EDGEAGENT --> MCU
  SENSORS --> MCU
  MCU --> RELAY
  RELAY --> MOTOR
  RELAY --> LOCK
  EDGEAGENT --> CACHE
  EDGEAGENT --> SQLITE
  EDGEAGENT --> NVR
  EDGEAGENT --> CLOCK
  DOORBELL --> EDGEAGENT
  ACCESS --> EDGEAGENT
  CAM --> NVR
  PARCELBOX --> EDGEAGENT
  SERVICES --> DATA
  DATA --> REGIONS
  REGIONS --> CONTROL
  DATA --> OBS
```

## Critical access-control path
Visitor / resident request → AI may interpret intent → deterministic Access Policy Engine validates authorization and context → Edge Node sends a short-lived authenticated request → independent Safety MCU checks physical safety inputs → isolated interface operates the compatible controller → physical telemetry confirms the result → event is audited and displayed.

**Never create a direct path from an AI provider or LLM to a motor, lock, relay, or actuator.**

## Command security
Commands should be authenticated, signed, short-lived, scoped to tenant/site/device, nonce-protected, replay-resistant, and idempotent. Reject stale, duplicated, malformed, or out-of-scope commands. The UI must report `Open` only after physical telemetry confirms the state.
