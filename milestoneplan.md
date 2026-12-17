# DispatchPay app: plan for the remaining milestones (11–22)

How to finish phase 1, milestone by milestone. Sizes and status are in [milestonechart.md](milestonechart.md); the backend contract is the [live API](https://dispatchpay.onrender.com/swagger-ui/index.html?urls.primaryName=All+modules+%28M01%E2%80%93M11%29).

Written 13 Dec 2026, for one developer starting Monday 14 Dec. Milestones 17–22 added on 17 Dec 2026 from pages 91–105 of the API reference (`project.pdf`); they come before hardening (16).

## Schedule

| Weeks | Dates (approx.) | Work |
|---|---|---|
| 1 | 14–18 Dec | 11 Audit; 2-day speech-to-text spike at the end of the week |
| 2–4 | 21 Dec – 6 Jan | 12 Payments and receipts |
| 4–5 | 6–15 Jan | 13 Matching and allocation |
| 6–7 | 18–29 Jan | 14 Voice commands (typed transcript) |
| 8–9 | 1–12 Feb | 15 On-phone speech-to-text |
| 10–11 | 15–24 Feb | 16 Hardening, release candidate (moved after 22, see below) |

Phase 2, from 17 Dec 2026:

| Weeks | Work |
|---|---|
| 1–2 | 17 API refresh (done), 18 Automatic invoicing |
| 2–3 | 19 Notifications, 20 Reports and exports |
| 3–4 | 21 SMS reminders |
| 5–8 | 22 Offline sync |
| 9 | 16 Hardening, release candidate |

Holidays and backend fixes are not in these dates; add them as they come. With two developers, one takes 12–13 and the other 14–15 after week 1, and phase 1 ends around 1 Feb.

## How every milestone is built

The same steps as milestones 4–10, so nothing new to learn:

1. Read the module in the live API (paths, permissions, error codes, enums).
2. Repository in `lib/features/<feature>/data/` over the generated client. One `Idempotency-Key` per user action, reused on retry. Money is `int` paise; quantities stay decimal strings.
3. Screens in `lib/features/<feature>/presentation/`, texts in a `*_texts.dart` file, Hindi and English strings added together.
4. In `lib/core/features/feature_registry.dart`, set `available: true` and register the route.
5. Widget and repository tests with the fake adapter (`test/support/`), then a run against the live API as owner and as a restricted worker.
6. `dart run tool/check_l10n.dart`, `flutter analyze`, `flutter test`, dev APK build. Mark the milestone done in the chart.

**Done when** the flow works on the live API for the owner and for a worker who has only the needed permission, a worker without it never sees the action, and the backend's `403`/`409`/`422` answers show a clear message instead of a crash.

---

## 11. F14 Audit, plus placeholders (0.5–1 wk)

Backend is already there (M02, `GET /v1/audit-events`); the generated client exists.

1. `lib/features/audit/`: repository over `GET /v1/audit-events` with resource and time filters, page by page (`PageResponse`, like workers).
2. Audit screen (menu entry already exists, `AUDIT_READ`): list of who did what, when, from where (app or voice), with filters for resource type, resource and date range.
3. Audit timeline widget for detail screens: reuse the `historyEntry` text from dispatches and show it on order, dispatch, return, invoice, credit note, product, customer and worker detail.
4. Check that reports, exports, reminders, notifications, offline sync, ownership transfer and invoice issuance still show "Future update".

**Spike (2 days):** build whisper.cpp for Android in a throwaway project, load a small multilingual model, transcribe a Hindi recording on a cheap target phone, and note speed and memory. Choose a plugin or our own FFI bridge. If it is too slow, there is still time to change milestone 15 (smaller model, server-side speech, or typed only).

## 12. F08b Payments and receipts (2–2.5 wk)

Backend: M09. New feature folder `lib/features/payments/`.

**Day 1: client and permissions**
1. `dart run tool/update_api.dart --url https://dispatchpay.onrender.com/v3/api-docs`, commit `api/openapi.json` with the regenerated `lib/core/api/generated/`. Run all tests: the 78 existing endpoints must still compile and pass.
2. In `lib/features/workers/data/permission_catalog.dart`, stop treating the payment, allocation and voice permissions as future ones (`PAYMENT_READ`, `PAYMENT_CLAIM_SUBMIT`, `CASH_RECEIPT_RECORD`, `CASH_RECEIPT_REVERSE`, `CHEQUE_MANAGE`, `STATEMENT_IMPORT`, `ALLOCATION_MANAGE`, `VOICE_COMMAND_USE`). Give each a label and a "needs" hint. `REPORT_READ`, `EXPORT_CREATE` and `REMINDER_MANAGE` stay disabled.

**Days 2–4: payment claims** (`PAYMENT_CLAIM_SUBMIT`; `PAYMENT_READ` to see everyone's)
3. Claim list (mine or all) and detail; submit a claim with customer, method (UPI, bank transfer, cheque, cash, other), amount, date, reference.
4. Screenshot upload: `POST /payment-proofs` → upload with the returned method, URL and headers (same as imports) → `POST /payment-proofs/{id}/complete`; show rejected proofs with the reason; view through `/download`.
5. Withdraw a claim. Handle `409 DUPLICATE_PAYMENT_REFERENCE` and `PROOF_LIMIT_REACHED`.
6. A claim always reads as "Claimed, not yet received", never as paid.

**Days 5–6: cash receipts** (`CASH_RECEIPT_RECORD`, `CASH_RECEIPT_REVERSE`)
7. Record cash received (customer, amount, date, note); list and detail with what it settled; reverse with a reason, and say that invoices reopen.

**Days 7–8: cheques** (`CHEQUE_MANAGE`)
8. Record a cheque (pending); clear it with the bank reference; mark it returned unpaid (a cleared one reverses its payment and allocations: confirm first); present it again. Detail shows every presentation.

**Days 9–11: bank** (owner for accounts; `STATEMENT_IMPORT`; `ALLOCATION_MANAGE` for credits)
9. Bank accounts: list, add, archive (owner only).
10. Statement import: pick an account, `POST /statement-imports`, then reuse the import screens (type `BANK_STATEMENT`) for upload, validate, preview, commit; result screen from `GET /statement-imports/{id}` with credits, debits, credits to review and skipped rows.
11. Bank credits: list by status (needs review, unassigned, assigned, linked, duplicate); confirm as its own credit, mark as duplicate of another, assign to a customer (optionally split onto open invoices), unassign with a reason.

**Day 12: payments overview** (`PAYMENT_READ`)
12. `GET /payments` list and detail, showing four separate labels: claimed or verified, received or cleared, settled, allocated (none, part, full). Link from customer and invoice detail.

**Risks:** many screens; keep them plain lists and forms like receivables. The statement file format comes from the backend: get a sample CSV before day 9.

## 13. F08c Matching and allocation (1.5 wk)

Backend: M10. Builds on milestone 12's payment detail.

1. Suggested invoices on a payment (`GET /payments/{id}/candidates`): strongest first, each with its rules (claim hint, invoice reference, oldest open, equal amount) and reasons in plain words. An equal amount alone is shown as weak.
2. Approve a suggestion (allocates; amount defaults to the suggestion, editable) or reject it with a reason (`POST /payments/{id}/matching-decisions`); history of decisions on the payment.
3. Manual allocation (`POST /payments/{id}/allocations`): pick open invoices of the customer, split the amount, show what is left to allocate; handle `OVER_ALLOCATION`.
4. Allocations list and detail; reverse with a reason.
5. Customer advances (`GET /customer-advances`): unapplied payments and approved credit notes on account; apply to invoices (`POST /customer-advances/{id}/allocations`).
6. Show payments and allocations on the customer statement and invoice detail (milestone 10 screens), and outstanding after allocation.

**Test:** two people allocating the same money at once: the second gets a conflict and a refreshed screen, never a double allocation.

## 14. F10–F12 Voice commands with a typed transcript (1.5–2 wk)

Backend: M11 (`VOICE_COMMAND_USE`). New folder `lib/features/voice/`. The mic button on Home already exists (now a future-update sheet).

1. Capture screen: text box for the transcript (typed now, filled by speech in milestone 15), language (hi-IN or en-IN), capture time. Make a `clientOperationId` per command and keep it so a retry never makes a second command.
2. Submit (`POST /voice-commands`, `202`) and poll `GET /voice-commands/{id}` with backoff (1 s, 2 s, 4 s … up to about 30 s), with a cancel button.
3. Proposal screen: intent and every slot (customer, products, quantities and units, dates, amounts) in plain words, and what will happen ("Creates a draft order for …").
4. Clarification: for each open item, choose one of the proposed candidates or values (`POST /clarifications` with the current revision); a stale revision reloads the proposal.
5. Confirm with `revision` and `hash`; show what was created (order or dispatch draft, receipt, …) with a link to open it. Cancel a command that hasn't run.
6. Other states: question answered (show the answer), needs split ("say one thing at a time"), unsupported, failed, expired, each with a way to edit and resend or enter manually.
7. Recent commands list on the voice screen.

**Test:** lost response after confirm, then retry: exactly one draft is created.

## 15. F09 On-phone speech-to-text (1.5–2 wk)

Shape depends on the spike in week 1.

1. Native bridge: load model, transcribe, cancel, release; arm64 (and armeabi-v7a if the target phones need it).
2. Model: download on first use over Wi-Fi with a progress bar and checksum check (keeps the APK small), or bundle it if small enough. Record the model version as `asrVersion`.
3. Microphone permission with an explanation; record, stop, transcribe on the phone, put the text in the milestone 14 text box for editing. No audio leaves the phone or is kept after transcription.
4. Handle app pause, low memory, cancel mid-transcription; always keep "type instead".
5. Measure on 2–3 target phones: time per 10-second clip, memory, battery, accuracy on 30–50 real Hindi and mixed sentences. Write the numbers in the chart.

**Risk:** the biggest in phase 1. If the numbers are bad, ship voice with typing only and move speech to phase 2.

## 16. Hardening (1–1.5 wk)

1. End-to-end runs on the live API on real phones, as owner and as a restricted worker: sign-up → business → invite → master data → stock → order → dispatch → invoice link → payment → allocation → voice order.
2. Permission removal while a screen is open; suspended worker; no network mid-action; app killed during upload.
3. Accessibility in both languages (screen reader labels, large text, contrast); native speaker review of the Hindi text.
4. Crash reporting; remove `devOtpAutofill`; release signing key; `assetlinks.json` for invite links (backend).
5. Update README (phase 1 covers M00–M11), signed release build, short release notes.

## 17. API refresh and price-pending status (0.5 day) ✅

1. `dart run tool/update_api.dart --url https://dispatchpay.onrender.com/v3/api-docs`; regenerated client compiles.
2. `InvoiceStatus.pricePending` with a "Needs prices" warning badge; `DISPATCH` and `ISSUED` invoice sources labelled.
3. Create requests for orders, dispatches and returns gained an optional `id`; the app sends `null` (server picks) until milestone 22.

## 18. Automatic invoicing and return credit notes (1.5 wk) ✅

Backend: changes to M07 and M08 (API reference pp. 91–94). Confirming a dispatch creates its invoice; a line without a price leaves it `PRICE_PENDING` (owed nowhere, all amounts 0). Invoice numbers look like `AN2612-00001`.

1. Invoice list: "Needs prices" filter (`status=PRICE_PENDING`); such invoices show no outstanding or due date.
2. Invoice detail: product lines (quantity, unit, price, discount, tax, total), tax amount, source, a "needs prices" banner with the unpriced line count; the dispatch it came from.
3. Price a pending invoice (`PATCH /v1/invoices/{id}`, `INVOICE_MANAGE`): per-line price, discount and tax; charges (replace all), due date, note. Sends `version`; `VERSION_CONFLICT` reloads; a 0 total or missing price shows the backend message. Becomes OPEN once every line is priced.
4. Issue an invoice by hand (`POST /v1/invoices`, `INVOICE_MANAGE`): customer, invoice and due date, 1–100 product lines (each product once; unit, price defaulting to the product price, discount, tax), up to 10 charges, note. 409 when dated on or before the opening balance. Turn on `invoiceIssuance`.
5. Dispatch: after confirm, the detail shows the created invoice; "Link invoice" only for dispatches without one (confirmed before this change); handle its new 409/422.
6. Returns: inspection with "credit note required" says one is built automatically; return detail and credit detail link each other.
7. Credit notes: source (manual or return) and returned goods lines; while pending, a return credit note's line prices can be changed (`PATCH /v1/credit-notes/{id}`, `RECEIVABLE_ADJUST`); handle `OVER_ADJUSTMENT`, `INVALID_APPROVAL_STATE`, `VERSION_CONFLICT`.

**Test:** a dispatch confirmed with one unpriced line → invoice PRICE_PENDING → priced → OPEN with the right totals.

## 19. In-app notifications (0.5 wk) ✅

1. Repository over `GET /v1/notifications` (unread filter, cursor), `POST /{id}/read`, `POST /read-all`. No permission needed.
2. Bell with an unread badge in the app bar, refreshed on resume and after related actions.
3. List screen; tapping opens the invoice, dispatch or credit note (`resourceType`/`resourceId`) and marks it read. Turn on `notifications`.

## 20. Reports and exports (1 wk) ✅

1. Reports (`REPORT_READ`): summary tiles, aging (per customer and total, 5 buckets), unmatched (unapplied payments, unassigned bank credits, open claims), each with an as-of date.
2. Exports (`EXPORT_CREATE` + `REPORT_READ`): pick report and date, `POST /v1/exports` (202), poll `GET /v1/exports/{id}` with backoff; READY → download through the fresh 5-minute link; FAILED (`ACCESS_DENIED`) and EXPIRED states. Only the requester or owner sees an export.
3. Remove `REPORT_READ` and `EXPORT_CREATE` from `futurePermissions`; turn on `reports` and `exports`.

## 21. SMS reminders (1 wk) ✅

All `REMINDER_MANAGE`.

1. Rules: list, create, edit (name, offsets −30…365, DLT template id, minimum amount, active), `version` on edit.
2. Quiet hours (`GET`/`PUT /v1/reminder-settings`).
3. Customer SMS consent on customer detail: opt in with a source (verbal, written, app) and note; opt out; no-phone warning.
4. Delivery log: `GET /v1/notifications?channel=SMS` with status and customer filters, attempts and provider status.
5. Remove `REMINDER_MANAGE` from `futurePermissions`; turn on `reminders`.

## 22. Offline sync (M12, 3–4 wk) ✅

Scope: everything the backend allows, so all 8 command types (order draft create and update, dispatch draft create, dispatch confirm, stock inward, return record, return inspect, voice command submit).

1. Database schema 2 (drift migration): cached records (type, id, JSON per user and business), sync state (changes cursor, snapshot cursor), command queue (client command id, type, payload, expected version, occurred at, status, error).
2. Download: snapshot pages (resumable), then change feed; apply UPSERT and DELETE; always save `nextCursor`. 410 `RESYNC_REQUIRED` or `SCOPE_CHANGED` clears the cache and resnapshots.
3. Send: app-chosen UUIDs for new orders, dispatches and returns; batches of up to 50 in order; resend the same batch after a lost response. ACCEPTED replaces the local draft; REJECTED shows the error; CONFLICT (incl. `DEPENDENCY_FAILED`) asks the user to refresh and resend with a new command id.
4. Screens: orders, dispatches, returns, products, customers and godowns read from the cache offline; queued actions show "Pending sync", never done. Sync status screen (turn on `offlineSync`). Stock balances and money stay online only.

**Test:** queue replay, dependency failure, scope change, interrupted snapshot; airplane-mode run on a phone.

## Waiting on others

| Need | From | Before |
|---|---|---|
| Sample bank statement CSV | Backend | Milestone 12, day 9 |
| Target phone list for speech | Product | End of week 1 (spike) |
| Release signing key | Owner | Milestone 16 |
| `/.well-known/assetlinks.json` for the release key | Backend | Milestone 16 |
| Hindi text review | Native speaker | Milestone 16 |
