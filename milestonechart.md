# DispatchPay app: milestone chart

Phase 1 covers backend modules M00–M11. The backend now serves M09 payment evidence and receipts, M10 matching and allocation, and M11 voice commands (see the [live API](https://dispatchpay.onrender.com/swagger-ui/index.html?urls.primaryName=All+modules+%28M01%E2%80%93M11%29)), so the app gains milestones 12–15. Features whose backend isn't built yet still show "This is a future update".

On 17 Dec 2026 the backend added automatic invoicing, notifications, offline sync (M12) and reports, exports and reminders (M13); see pages 91–105 of the API reference (`project.pdf`). These became milestones 17–22, done before hardening (16).

On 1 Jan 2027 the backend added product batches, buying price and near-expiry (pages 107–112); this is milestone 25, also before hardening. The next change, batch selling prices and dispatch line prices (pages 112–113 of `config/project.pdf`), is milestone 26; on 2 Jan 2027 it was not yet in the live API.

Status as of 2 Jan 2027. Step-by-step plan for milestones 11–26: [milestoneplan.md](milestoneplan.md).

## Chart

Sizes are in weeks for one developer. Each `█` is half a week.

```
#   Milestone                       Size        Status        Timeline (weeks 1 → 26)
                                                            1   3   5   7   9   11  13  15  17  19  21  23  25
0   Setup                           1 wk        ✅ Done      ██
1   F01 Foundation                  1.5 wk      ✅ Done        ███
2   F02 Auth                        1 wk        ✅ Done           ██
3   F03 Business and invites        1 wk        ✅ Done             ██
4   F05 Master data                 2 wk        ✅ Done               ████
5   Imports                         1 wk        ✅ Done                   ██
6   F04 Workers                     1 wk        ✅ Done                     ██
7   F07a Stock                      1 wk        ✅ Done                       ██
8   F06 Orders                      1.5–2 wk    ✅ Done                         ████
9   F07b Dispatch and returns       1.5–2 wk    ✅ Done                             ████
10  F08 Receivables                 1.5 wk      ✅ Done                                 ███
11  F14 Audit + placeholders        0.5–1 wk    ✅ Done                                    ██
12  F08b Payments and receipts      2–2.5 wk    ✅ Done                                      █████
13  F08c Matching and allocation    1.5 wk      ✅ Done                                           ███
14  F10–F12 Voice commands          1.5–2 wk    ✅ Done                                              ████
15  F09 On-phone speech-to-text     1.5–2 wk    ✅ Done                                                  ████
16  Hardening                       1–1.5 wk    ⬜ After 23                                                  ███
```

Phase 2 (backend changes of 17 Dec 2026), done before milestone 16:

```
#   Milestone                       Size        Status        Timeline (weeks 1 → 20)
                                                            1   2   3   4   5   6   7   8   9   10  11  12  13  14  15  16  17  18  19  20
17  API refresh + price-pending     0.5 day     ✅ Done      █
18  Automatic invoicing             1.5 wk      ✅ Done      ███
19  In-app notifications            0.5 wk      ✅ Done        █
20  Reports and exports             1 wk        ✅ Done          ██
21  SMS reminders                   1 wk        ✅ Done            ██
22  Offline sync (M12)              3–4 wk      ✅ Done              ███████
23  Redesign all screens            3–4 wk      🔄 Doing                    ███████
24  Forced app update               0.5 wk      🔄 Phone check                             █
25  Batches and near-expiry         3–3.5 wk    🔄 Doing                                   ███████
26  Batch and dispatch prices       1–1.5 wk    ⬜ Planned                                        ███
16  Hardening                       1–1.5 wk    ⬜ Planned                                           ███
```

**Progress:** 22 of 27 milestones done; 23 (redesign) and 24 (forced app update, backend live since 2 Jan 2027) need only a phone check. Milestone 25 is coded and needs its phone and live check; then come 26 (1–1.5 weeks, waits for the backend) and 16 (1–1.5 weeks), plus real Hindi speech measurements.

**Total:** about 34–40 weeks for one developer. Milestones 20–21 don't depend on 18–19, and 22 doesn't depend on 18–21, so a second developer could take offline sync in parallel and finish about 3 weeks sooner.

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
| 11 | F14 Audit, plus placeholders | Activity history screen (who, when, how; filter by kind of record and dates; each change's fields before and after; all changes to one record), Activity section on order, invoice, credit note, product, customer and worker pages (only with `AUDIT_READ`). Offline sync, reports, exports and reminders marked future update | 0.5–1 wk | ✅ Done (tests pass; on-phone check against the live API pending) |
| 12 | F08b Payments and receipts | Refresh the API spec and regenerate the client (46 new endpoints); turn on the payment permissions in the worker permissions screen (voice stays off until milestone 14). Payment claims (UPI, bank transfer, cheque, cash, other) with screenshot upload and withdraw, never shown as received money; cash receipts and reversal with a reason; cheques (record, clear with the bank reference, returned unpaid, present again); bank accounts (owner only, archive); bank statement import into an account; bank credits to review (confirm, mark as duplicate, assign to a customer, unassign); payments list and detail showing claim, received, settled and allocated status separately | 2–2.5 wk | ✅ Done (tests pass; on-phone check against the live API pending) |
| 13 | F08c Matching and allocation | Suggested invoices for a payment with their rules and reasons (claim hint, invoice reference, oldest open, equal amount); approve or reject a suggestion with a reason and see past decisions; split and partial allocation to open invoices; allocation list and reversal; customer advances (unapplied payments and credit notes on account) and applying them to invoices; payments and allocations on the customer statement and invoice detail | 1.5 wk | ✅ Done (tests pass; on-phone check against the live API pending) |
| 14 | F10–F12 Voice commands | Typed or edited transcript sent with locale and capture time; poll for the proposal with backoff; proposal screen with the resolved customer, products, quantities, dates and exact effects; clarification by picking from the proposed candidates; confirm the exact revision (orders and dispatches are created as drafts); cancel; answers to questions; states for needs split, unsupported, failed and expired. Works with the keyboard until milestone 15 adds on-phone speech | 1.5–2 wk | ✅ Done (tests pass; on-phone check against the live API pending) |
| 15 | F09 On-phone speech-to-text | whisper.cpp bridge (load model, transcribe, cancel, release), microphone permission, Hindi and code-switched model, model download and integrity check, measurements on target phones (speed, memory, battery, accuracy). No audio kept by default | 1.5–2 wk | ✅ Built (tests pass; measured on one phone, see below; real Hindi recordings and 2 more target phones pending) |
| 16 | Hardening | Integration tests against the backend, owner and worker runs on real phones, accessibility in both languages, crash reporting, signed release build | 1–1.5 wk | ⬜ After 23 |
| 17 | API refresh + price-pending | Client regenerated from the live API (M12, M13, invoicing changes); "Needs prices" invoice status; dispatch and issued invoice sources | 0.5 day | ✅ Done (tests pass) |
| 18 | Automatic invoicing | Invoice lines and tax on invoice detail; "Needs prices" filter; price a pending invoice; issue an invoice by hand with product lines; dispatch shows the invoice created on confirm, manual link only for older dispatches; return credit notes built on inspection, with line prices editable until approved | 1.5 wk | ✅ Done (tests pass; on-phone check against the live API pending) |
| 19 | In-app notifications | Bell with unread count; list, mark read, mark all read; opening the invoice, dispatch or credit note it is about | 0.5 wk | ✅ Done (tests pass; on-phone check against the live API pending) |
| 20 | Reports and exports | Summary, aging and unmatched reports as of a date (`REPORT_READ`); CSV exports queued, polled and downloaded (`EXPORT_CREATE`) | 1 wk | ✅ Done (tests pass; on-phone check against the live API pending) |
| 21 | SMS reminders | Reminder rules, quiet hours, customer SMS consent, SMS delivery log with attempts (`REMINDER_MANAGE`) | 1 wk | ✅ Done (tests pass; on-phone check against the live API pending) |
| 22 | Offline sync (M12) | Local cache from snapshot and change feed; all 8 offline command types queued with app-chosen ids and sent in batches; pending never shown as done; conflict and rejected handling; resync on scope change | 3–4 wk | ✅ Done |
| 23 | Redesign all screens | Every screen in the Payments design language: shared kit, summary cards on every list screen (real figures only), search kept, filter pills, card rows, top cards on detail pages; new backend figures B1–B12 | 3–4 wk | 🔄 All screens done; phone check left |
| 24 | Forced app update | "Update required" screen below the minimum build (also on `426`), dismissible "Update available" card on Home; policy from `GET /v1/app/config`, remembered offline | 0.5 wk | 🔄 Phone check left (backend live since 2 Jan 2027) |
| 25 | Batches, buying price and near-expiry | Buying price (`PRODUCT_COST_READ`), batch-tracked products, batches on inward, opening stock, adjustments, dispatch and returns, stock per batch, expiry warnings, near-expiry report and export, new import columns, offline support | 3–3.5 wk | 🔄 Doing |
| 26 | Batch selling price and dispatch line prices | Selling price per batch (set with `PRODUCT_MANAGE`), on receiving, opening stock and its import; price on direct dispatch lines, on the draft or at confirmation; warning when the invoice will wait for prices; batch shown on invoice lines | 1–1.5 wk | ⬜ Planned (waits for the backend) |

## Future update

These appear in the app with a "Future update" badge and wait on backend work that isn't in the live API yet:

- **F04:** ownership transfer (M01.S13–S14).

Invoice issuance, offline sync, reports, exports, reminders and notifications from the live API are turned on (milestones 18–22).

## Open items

- A release signing key. Release builds are signed with the debug key for now.
- A native speaker to review the Hindi text before release.
- Before release, remove the development-only sign-in code autofill (`devOtpAutofill`).
- Invite links (`https://dispatchpay.onrender.com/invite/…`) open the app directly only once the backend serves `/.well-known/assetlinks.json` for the release key; until then the worker pastes the link in Join a business.
- Which phones to support for on-phone speech, and how the whisper model reaches the phone (bundled or downloaded), before milestone 15.
- Audit resource-type names for products, customers, godowns, workers, imports, credit notes and adjustments are not in the backend README; the app guesses their labels and shows unknown ones as named. Ask the backend for the list.
- The bank statement CSV columns aren't documented, so the app shows no template for statement imports. Ask the backend for a sample file.
- The API description still says "modules M00–M08"; the backend team may want to update it to M00–M11.

## Speech measurements (milestone 15)

Phone: Realme RMX3241 (Dimensity 700, 8 GB RAM), whisper.cpp 1.9.6, CPU only, 4 threads. Clips: one 11-second English sample, and 12 Hinglish commands (3–6 seconds) read by the two Windows en-IN voices. Each clip is padded to whisper's 30-second window, so the time per clip barely depends on its length. Word error rate is strict: "kartan" for "carton" counts as wrong.

| Model | Download | Model memory | Time per clip | Error rate, English mode (Roman Hinglish) | English sample |
|---|---|---|---|---|---|
| tiny-q5_1 (Fast) | 32 MB | +60 MB | ~2 s | 0.82 (no prompt) | correct |
| base-q5_1 (Balanced, default) | 60 MB | +100 MB | ~4 s | 0.57 | correct |
| small-q5_1 (Most accurate) | 190 MB | +280 MB | ~15 s | 0.38 | correct |

- Peak app memory: 560–800 MB. The models download over Wi-Fi in 35 s, 75 s and 290 s.
- Hindi mode (hi-IN, Devanagari) cannot be judged from synthetic English voices: the output was poor. Without a prompt, base also wrote Urdu script. The app now passes a short Devanagari prompt for Hindi and a Roman Hinglish one for English, and caps the output at 96 tokens, so a repeating loop stops after at most ~18 s.
- Still to do: 30–50 real Hindi and mixed recordings from the target users, 2 more target phones, and a battery reading. Run `integration_test/speech_benchmark_test.dart` (the instructions are at the top of the file).
- Possible later gains: shrink whisper's audio window for short clips (a large speed-up), and add the business's customer and product names to the prompt.
