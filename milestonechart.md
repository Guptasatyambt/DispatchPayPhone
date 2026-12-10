# DispatchPay app: milestone chart (phase 1)

Phase 1 covers backend modules M00–M08. Every feature module appears in the app; features whose backend isn't built yet show "This is a future update".

Status as of 9 Dec 2026.

## Chart

Sizes are in weeks for one developer. Each `█` is half a week.

```
#   Milestone                     Size        Status        Timeline (weeks 1 → 17)
                                                            1   2   3   4   5   6   7   8   9  10  11  12  13  14  15  16  17
0   Setup                         1 wk        ✅ Done       ██
1   F01 Foundation                1.5 wk      ✅ Done         ███
2   F02 Auth                      1 wk        ✅ Done            ██
3   F03 Business and invites      1 wk        ✅ Done              ██
4   F05 Master data               2 wk        ✅ Done                ████
5   Imports                       1 wk        ✅ Done                     ██
6   F04 Workers                   1 wk        ✅ Done                       ██
7   F07a Stock                    1 wk        ✅ Done                         ██
8   F06 Orders                    1.5–2 wk    ✅ Done                           ████
9   F07b Dispatch and returns     1.5–2 wk    ✅ Done                               ████
10  F08 Receivables               1.5 wk      ✅ Done                                   ███
11  F14 Audit + future placeholders 0.5–1 wk  ⏭ Next                                      ██
12  Hardening                     1–1.5 wk    ⬜ To do                                       ███
```

**Progress:** 11 of 13 milestones done (about 15.5 of 15–17 weeks).

**Total:** about 14–17 weeks for one developer, or about 9–11 weeks for two once milestones 0–3 are done.

## Milestones

| # | Milestone | Contents | Size | Status |
|---|---|---|---|---|
| 0 | Setup | Android only, package renamed to `dispatchpay`, dev/staging/prod flavors, CI, API client generated from the OpenAPI spec | 1 wk | ✅ Done |
| 1 | F01 Foundation | Network layer, typed errors, router, Hindi and English, design-system widgets, local database, feature list and "future update" screen | 1.5 wk | ✅ Done |
| 2 | F02 Auth | Sign-in with email and a one-time code (changed from mobile OTP), resend cooldown, too-many-attempts handling, token storage and refresh, sign out from this device or all devices. Mobile number required after sign-up, without verification | 1 wk | ✅ Done |
| 3 | F03 Business and invites | Business list, create and select business, permissions, app shell with a permission-based menu, join by invite link or pasted token | 1 wk | ✅ Done |
| 4 | F05 Master data | Godowns; products with search, aliases, unit conversions, deactivate, and a picker showing SKU, brand, pack size and unit; customers with credit fields (only with `CUSTOMER_RECEIVABLES_READ`) and opening balance | 2 wk | ✅ Done (tests pass; on-phone check pending) |
| 5 | Imports | Pick a file, upload with the presigned link, validate, poll, preview errors, commit, download the error CSV; all 4 import types | 1 wk | ✅ Done (tests only; not yet run against the real API) |
| 6 | F04 Workers | Invite with a shareable link (WhatsApp, SMS, email, copy, share sheet), worker list and detail, permissions (future ones shown disabled), godown scope, suspend and reactivate. Ownership transfer marked future update | 1 wk | ✅ Done (whole flow checked on the live API: invite, join with the link, permissions, godowns, suspend, reactivate) |
| 7 | F07a Stock | Balances by godown with filters, movement history, receiving stock, opening stock, adjustments with reasons; workers see only their godowns. Back from any menu screen goes to Home | 1 wk | ✅ Done (checked on the live API) |
| 8 | F06 Orders | Order list with search and status filters, draft editor (customer, godown, dates, units, price, discount, tax, charges, estimated total), confirm with credit check, partial cancel with reasons, order detail with sent, cancelled and left quantities, promised date and note after confirming, create dispatch draft | 1.5–2 wk | ✅ Done (checked on the live API) |
| 9 | F07b Dispatch and returns | Dispatch list with search and status filters, direct dispatch drafts and editing of order drafts (units, transport details, dispatch date), confirm with a stock preview, cancel drafts with reasons, reversal (all or part) within the reversal window, returns against a dispatch, inspection with restock and write-off reasons, credit-note decision, history, owner setting for the reversal window, dispatches opened from orders | 1.5–2 wk | ✅ Done (checked on the live API) |
| 10 | F08 Receivables | Invoice list (open, overdue, needs review, settled) and detail with amounts, credits and linked dispatches; linking a dispatch to a new external invoice (filled in from order prices) or an existing one; clearing review flags raised by reversals; credit notes (on account, against an invoice or for a return) and adjustments (TDS, discount, write-off, round-off) with approve/reject, owner-or-other-member approval; customer statement with date range. Creating invoices and payments marked future update | 1.5 wk | ✅ Done (checked on the live API) |
| 11 | F14 Audit, plus placeholders for F09–F13 | Audit timeline on detail screens, audit screen with filters. Voice, offline sync, reports and exports marked future update | 0.5–1 wk | ⏭ Next |
| 12 | Hardening | Integration tests against the backend, owner and worker runs on real phones, accessibility in both languages, crash reporting, signed release build | 1–1.5 wk | ⬜ To do |

## Future update (not in phase 1)

These appear in the app with a "Future update" badge and wait on later backend modules:

- **F04:** ownership transfer (M01.S13–S14).
- **F08:** payment claims, cash receipts, cheques, allocation, customer advances (M09–M10); creating or issuing invoices (M08.S06).
- **F09–F12:** voice commands (M11).
- **F13:** offline queue and sync (M12).
- **F14:** reports, exports, reminders, notifications (M13).

## Open items

- A release signing key. Release builds are signed with the debug key for now.
- A native speaker to review the Hindi text before release.
- Before release, remove the development-only sign-in code autofill (`devOtpAutofill`).
- Invite links (`https://dispatchpay.onrender.com/invite/…`) open the app directly only once the backend serves `/.well-known/assetlinks.json` for the release key; until then the worker pastes the link in Join a business.
