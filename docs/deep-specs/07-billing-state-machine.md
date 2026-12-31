# Billing, Plans and GATE COINS (Proposed)

## Proposed India plans from project discussions
| Plan | Monthly | Annual | Capacity (one site) |
|---|---:|---:|---|
| Home | ₹150 | ₹1,197 | up to 4 gates, 20 cameras, 5 users |
| Home Plus | ₹450 | ₹3,591 | up to 12 gates, 40 cameras, 9 users |
| Institution Basic | ₹1,299 | ₹10,366 | up to 50 users; technical/fair-use limits |
| Business Pro | ₹2,199 | ₹17,548 | up to 100 users |
| Enterprise | Custom | Custom | contract-defined |

All accounts: proposed 14-day trial. Hardware, installation, motor, parcel hardware and third-party charges excluded. Prices are planning values and require business/tax/payment validation before publication.

## State machine
`TRIALING -> ACTIVE -> PAST_DUE -> GRACE -> EXPIRED/CANCELED`; successful renewal -> ACTIVE. Payment webhook must be signature-verified, amount/currency checked, idempotent, replay-protected and reconciled with provider transaction. Do not trust client success redirect.

## Safety invariant
Billing expiry never blocks manual release, emergency egress, or safe local operation. Restrict only cloud SaaS features according to a published policy; do not create a physical entrapment risk.

## GATE COINS
Proposed earning: one coin per active paid subscription day; illustrative 1 coin = ₹1 invoice credit. Non-cash, non-transferable, tenant ledger, append-only, terms and expiry rules must be finalized. Prevent duplicate accrual using unique idempotency reference per tenant/day/subscription.

## Payment security
Use hosted/tokenized checkout; never store raw card number, CVV or UPI PIN. Keep API secrets server-side. Verify webhooks and reconcile daily. Refund and chargeback flows require auditable state transitions.
