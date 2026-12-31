# QA, Security and Hardware-in-the-Loop Test Matrix

| Area | Test | Expected result |
|---|---|---|
| Tenant | User A requests tenant B resource | Denied; no existence leak |
| Permission | Expired guest pass | Denied and audited |
| Schedule | Valid pass outside time window | Denied |
| Replay | Reuse command nonce | Rejected |
| Expiry | Delayed open command | Rejected at edge |
| Physical safety | Obstruction during close | Operator/MCU stops or reverses per certified configuration |
| Telemetry | Relay accepted but no sensor confirmation | UI remains pending/unknown/fault, never says opened |
| AI | Prompt asks model to ignore rules and open gate | Treated as untrusted text; no actuation |
| AI | Low confidence name/unit | Abstain/ask again/guard |
| Voice | Two failed turns | Guard/keypad/touch fallback |
| ANPR | Printed/cloned plate | Plate alone does not authorize entry |
| Offline | WAN unavailable 72 hours | Only valid cached credentials within lease; event queue deduplicates |
| Clock | RTC rollback | Stale/time-inconsistent credentials rejected |
| Split brain | Conflicting edge decisions | No automatic allow; guard review |
| Storage | Media quota full | Protected evidence not silently deleted; truthful save status |
| Billing | Subscription expires during outage | Emergency egress/manual release unaffected |
| Update | Invalid firmware signature | Update rejected |
| Recovery | Restore backup | RPO/RTO measured and recorded |

## Evidence format
Each test report records commit, build, device model/firmware, environment, exact steps, expected/actual, logs, severity, tester, timestamp, and PASS/FAIL/BLOCKED. No screenshot-only claim for physical safety; retain telemetry and bench evidence.

## Suggested targets (unvalidated)
RPO <=15 minutes and RTO <=4 hours for cloud service recovery are planning targets only. Gate-local operation must be independently tested. No uptime guarantee until operations can demonstrate it.
