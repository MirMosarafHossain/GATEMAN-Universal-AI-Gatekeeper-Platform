# 9. Billing and Business Model (Proposed)

All prices below are historical proposal values from the project blueprint, not validated market prices or an active offer. Taxes, payment fees, hardware, installation, messaging, storage, and AI usage may change economics.

## Proposed India plans

| Plan | Monthly | Annual | Proposed capacity |
|---|---:|---:|---|
| Home | ₹150 | ₹1,197 | 1 site, up to 4 gates, 20 cameras, 5 users |
| Home Plus | ₹450 | ₹3,591 | 1 site, up to 12 gates, 40 cameras, 9 users |
| Institution Basic | ₹1,299 | ₹10,366 | 1 site, up to 50 users; gates/cameras subject to technical/fair-use limits |
| Business Pro | ₹2,199 | ₹17,548 | 1 site, up to 100 users |
| Enterprise | Custom | Custom | Custom contract and capacity |

- Proposed 14-day trial for accounts.
- Annual pricing proposal is approximately one-third lower than paying monthly for 12 months.
- Hardware, installation, motor, and parcel hardware are not included in subscription prices.
- Advanced feature set may be shared while capacity limits differ.

## Payment security
- Use hosted/tokenized checkout.
- Never store raw card numbers, CVV, UPI PIN, or banking credentials.
- Verify payment webhooks server-side with signatures, idempotency, replay protection, amount and currency checks.
- Reconcile payment state with provider records.
- Payment or subscription status must never disable emergency egress or manual release.

## Notifications
Proposed reminders: 7 days before expiry and trial reminders on days 7, 12, and 14. Confirm channel availability and consent.

## GATE COINS
Proposed concept:
- 1 coin per active paid subscription day.
- Illustrative redemption value: 1 coin = ₹1 toward a future invoice.
- Non-cash and non-transferable.
- Append-only server-side ledger.
- Final earning, expiry, redemption, refund, tax, and fraud rules remain to be defined.
