# Deployment, Operations and Incident Runbook

## Environments
Local development -> CI test -> staging -> hardware-in-loop bench -> limited pilot -> staged production. Separate tenant data and credentials across environments. Production secrets never copied to developer machines.

## Deployment
Containerized modular backend and worker services; managed PostgreSQL; object storage; queue; MQTT broker; regional edge enrollment. Terraform/IaC proposed. Kubernetes only when measured operational need justifies it. Use OpenTelemetry traces across visitor request -> policy -> command -> telemetry.

## Monitoring
API error/latency, queue lag, AI provider latency/cost/failures, device heartbeat, camera health, edge disk, UPS, clock drift, gate faults, certificate expiry, webhook failures, storage thresholds, audit anomalies.

## Incident runbooks
- Gate stuck/fault: stop remote retries; guard uses certified operator/manual procedure; isolate GATEMAN controller; preserve logs; notify site owner/installer.
- Suspected credential compromise: revoke pass/device certificate, increment auth epoch, audit affected site, issue replacement credential.
- Provider outage: route only to approved compatible fallback or disable AI; keep keypad/guard/manual workflow.
- Data breach: contain, preserve evidence, follow incident response and applicable notification obligations after legal review.
- Cloud region outage: edge degraded mode; activate regional recovery only after data integrity/fencing checks.

## Backups and storage
Encrypted backups, point-in-time recovery, immutable/offline copy, restore drills. Hybrid storage: GATEMAN cloud + user cloud where supported + local NVR/NAS. Retention default proposed 90 days, configurable per lawful purpose. 80% warning, 90% critical, 100% full. Protected evidence is never silently auto-deleted; report `EVIDENCE_NOT_SAVED` if no safe storage path remains.

## Ownership transfer
Require strong re-authentication and property/authority verification; revoke old owner, family, staff, device and admin credentials; rotate keys; issue new tenant/site ownership; verify backup/legal-hold handling before crypto-shredding old tenant data. Hash alone is not proof of complete deletion.
