# DispatchPay app: plan for the remaining milestones (11–26)

How to finish phase 1, milestone by milestone. Sizes and status are in [milestonechart.md](milestonechart.md); the backend contract is the [live API](https://dispatchpay.onrender.com/swagger-ui/index.html?urls.primaryName=All+modules+%28M01%E2%80%93M11%29).

Written 13 Dec 2026, for one developer starting Monday 14 Dec. Milestones 17–22 added on 17 Dec 2026 from pages 91–105 of the API reference (`project.pdf`); they come before hardening (16). Milestone 23 (redesign every screen) added on 18 Dec 2026, also before 16. Milestone 24 (forced app update) added on 23 Dec 2026, before 16: the first release must already contain it. Milestone 25 (batches, buying price, near-expiry) added on 2 Jan 2027 from pages 107–112, before 16. Milestone 26 (batch selling price, dispatch line prices) added on 2 Jan 2027 from pages 112–113, before 16.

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
| 9–12 | 23 Redesign every screen in the Payments design language |
| 13 | 24 Forced app update (done; phone check left) |
| 14–17 | 25 Batches, buying price and near-expiry |
| 18–19 | 26 Batch selling price and dispatch line prices (waits for the backend) |
| 19–20 | 16 Hardening, release candidate |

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

## 23. Redesign every screen in the Payments design language (3–4 wk)

Added 18 Dec 2026. Payments (`lib/features/payments/presentation/payments_screen.dart`) is the reference. Every other screen gets the same look: a header, summary cards, filter pills, card rows and a top card on detail pages. Done before hardening (16).

**Rules for every screen**

- Every list screen keeps its search, as a restyled search field in the header block under the cards.
- Every list screen gets summary cards in a `TwoColumnGrid`, as Payments does. Cards show only real figures from the backend, never placeholders. A card is shown only to a member allowed to read the figure (`showFigure`, as in `_Summary`). A card whose figure the backend doesn't send yet stays hidden until it does (list below).
- Keep behaviour exactly as it is: pagination keys and the `_generation` refresh, permission checks (`holds`), FABs, `PendingSyncSubtitle`, and offline cache reads.
- Colours come only from `BrandAccent` and `colorScheme`, so dark mode works. Any new text goes into both `app_en.arb` and `app_hi.arb`.

**Step 1: shared kit (`lib/core/ui/design.dart`), 2–3 days**

1. Move the Payments-only widgets into the shared kit: `_SourcePill` becomes `AccentFilterPill`, `_SettlementChip` becomes `FilterMenuChip<T>`, `_Panel` becomes `SurfacePanel`, `_Hero` becomes `HeroCard`, and `_FactGrid` becomes `FactGrid`/`FactTile`.
2. New widgets: `FilterBar` (pills that scroll sideways, with a menu chip aligned right), `DesignSearchField` (a rounded, filled `SearchBox` the same height as the pills), and `DesignScaffold` (a tab root gets a `DashboardHeader`; a pushed page gets an `AppBar`).
3. A `ListSummary` builder: the cards for one screen, filtered by permission and by whether the figure exists, laid out with `TwoColumnGrid`.
4. `theme.dart`: input fields, `ChoiceChip`, `FilledButton`/`OutlinedButton` and `Card` defaults to match. This restyles every form at once.
5. Rewrite `payments_screen.dart` to use the kit; it must look exactly as before.

**Progress (18 Dec 2026):** step 1 done (`design.dart`, theme, Payments on the kit). Set a done for lists and detail pages: cash receipts, cheques, bank credits, claims, allocations and advances. Their cards use the unmatched report (`REPORT_READ`, as of today): cash / cheques / bank money not applied, credits without a customer, open claims, unapplied money. Still in set a: the forms (cash, cheque, claim editors; cheque clear; bank assign; statement import; bank accounts; apply money) have the new theme only, not yet `SurfacePanel` sections.

**Progress (19 Dec 2026):** set b done for lists and detail pages: orders, dispatches, returns, invoices, credit notes and adjustments, and the customer statement. Cards: orders (count with trend, sales value, to confirm), dispatches (dispatched, pending), returns (returns, to inspect), invoices (outstanding, overdue, due soon, needs prices), statement (opening, billed, paid and credited, closing). The searches on orders, dispatches and invoices are kept (`DesignSearchField` under a `GlobalKey`, so typing survives the list reload). List amounts are whole rupees, as on Payments. Credit notes have no cards until B4. The sales forms (order and dispatch editors and quantities, inspect, issue / price / link invoice, credit editor, reprice) have the new theme only.

**Progress (19 Dec 2026, forms):** every form in sets a and b now uses the form kit in `design.dart`. `FormPage` keeps the main button pinned above the keyboard. `FormSection` puts fields in titled white panels. `FormErrorBanner` and `FormTotal` (the navy total) round it out, with `FormLine` for read-only lines and `FileChooser` for uploads. Picker and date fields look like text fields. A `NoteField` is shared. The forms are: cash, cheque, cheque clear, claim, bank assign, statement import, bank accounts, apply money, allocate by hand, order editor and quantities, dispatch editor and quantities, inspect, issue / price / link invoice, credit editor and reprice. Sets c–e are next.

**Progress (19 Dec 2026, set c):** master data and stock are done: lists, detail pages and forms. Cards: customers (customers owing and total outstanding, from `/v1/reports/summary`, `REPORT_READ`), products (in stock, out of stock), stock (in stock, out of stock, godowns) and godowns (godowns, in stock). The stock cards come from `dashboard/home` `inventory` and need `STOCK_READ`. Customer and product totals wait for B12. Searches are kept on customers and products. The pickers use the new rows. Stock has shortcut tiles: history, receive, opening, adjust. The godown filter is a menu chip. Movements use type pills. The customer page has a top card and shortcut tiles: statement, invoices, payments, claims, advances. The product page has a top card with price and status. A save error now shows in the pinned bar above the button, on every form, so it is seen where the tap was. Sets d–e are next.

**Progress (19 Dec 2026, set d):** team and admin are done. Workers has cards for the worker total (`totalElements`) and invites waiting, with card rows. Its detail page has a top card. Permissions and godown scope are panel forms. The invite share page has a top card. Reminders has cards for rules on and total rules, plus shortcut tiles for new rule, quiet hours and deliveries. Deliveries uses status pills and has a detail page with a top card. The rule form uses panels. Imports has a card for imports started on this phone. New import uses type rows and a file chooser. The import detail page has a top card with progress, row count cards and an errors-only pill. Reports uses report pills and an as-of pill. The summary shows as cards; aging and unmatched money show as card rows. Exports has a card for exports started on this phone and a "New export" panel; the export detail page has a top card. Activity history has a card for changes found (`totalElements`), record-type pills and card rows. Notifications has an unread card, all/unread pills and card rows. The deliveries and notifications feeds are cursor lists without totals, so they have no total cards (B8/B12). Set e is next.

**Progress (19 Dec 2026, set e):** entry and utility screens are done, so every screen now uses the new design.
- **Business list:** cards for businesses and businesses owned (from `/v1/me` memberships) and card rows. The current business has a green tick. A suspended membership shows its note in red and cannot be opened. Join and create are pinned in the bottom bar.
- **Create business, join and mobile number:** panel forms with the button pinned above the keyboard.
- **Sign-in:** each step sits on a white panel under the wordmark. The session-expired note is on a blue wash.
- **Sync:** a top card for online/offline and the last sync. Cards for actions waiting and actions that need a look (counts kept on the phone). Download-again and sync-now sit side by side. Queued actions are card rows with the reason they were refused.
- **Speech models:** card rows with a radio and a delete button.
- **Voice:** a card for commands sent from this phone, a "Say or type" panel with Hindi/English pills, and recent commands as card rows. A command page has a top card holding the words heard and a details panel. Each open question is on its own panel. Actions are pinned in the bottom bar.

`AuditTimeline` lost its `inset` setting, now that every page has the page margin. An answered voice query (`voice_answer.dart`) is now shown in the same design. The answer is free-form JSON, so it is laid out from its shape: whole numbers become cards (in rupees when the name says money, never for stock), other facts go in a details panel, and lists become card rows. The three queries have their own names, icons and colours: amount owed, stock in hand and order status. What is left for milestone 23 is a check on a phone, in light and dark mode.

**Step 2: screens, one set per PR.** For each list screen: header, cards, search, `FilterBar`, and a `XxxRow` on `DashboardRow` in place of the `ListTile` tile. Each entity gets an accent and icon style function (as `paymentSourceStyle`). Lists ordered by date are grouped by day. For each detail screen: `HeroCard`, `FactGrid` for the status facts, then `DashboardSectionTitle` with a `SurfacePanel` of `DetailRow`s, then the actions (outlined first, filled last). Forms group their fields into `SurfacePanel` sections.

| Set | Screens | Days |
|---|---|---|
| a. Money | cash receipts, cheques, bank (+ credits, statement imports), claims (+ detail, editor), allocations, apply money | 3–4 |
| b. Sales | orders (+ detail, editor, quantities), dispatches (+ detail, editor, quantities, inspect), returns (+ detail), invoices (+ detail, issue, price, link), credit notes (+ detail, editor, reprice), customer statement | 5–6 |
| c. Master data and stock | customers (+ detail, form), products (+ detail, form), godowns, conversions, stock balances, movements, stock documents | 3–4 |
| d. Team and admin | workers (+ detail, permissions, godown scope, invite share), reminders (+ rule form, deliveries), imports (+ new, detail), reports, exports, audit, notifications | 3–4 |
| e. Entry and utility | sign-in, business list/create/join, mobile profile, sync status, speech models, voice | 2 |

**Cards per list screen and where each figure comes from**

Available now:

| Screen | Cards | Source |
|---|---|---|
| Orders | Orders in period (count, value, trend); To confirm | `/v1/dashboard/sales` `orders`; `/v1/dashboard/home` `queues.ordersToConfirm` |
| Dispatches | Dispatched in period (trend); Pending | `dashboard/sales` `dispatched`; `queues.dispatchesPending` |
| Returns | Returns in period (trend); To inspect | `dashboard/sales` `returns`; `queues.returnsToInspect` |
| Invoices | Outstanding; Overdue (amount, count); Needs prices; Due soon | `dashboard/payments` `outstanding`; `queues.pricePending`, `queues.invoicesDue` |
| Claims | Open claims (count, amount) | `/v1/reports/unmatched` `openClaims`, `openClaimsTotal` |
| Bank credits | Unassigned credits (count, amount) | `reports/unmatched` `unassignedBankCredits`, `unassignedTotal` |
| Allocations | Unapplied money | `dashboard/payments` `unappliedTotal` |
| Customers | Customers; Customers owing | `GET /v1/customers` `totalElements`; `/v1/reports/summary` `customersOwing` |
| Products | Products; Out of stock | `GET /v1/products` `totalElements`; `dashboard/home` `inventory.outOfStock` |
| Stock | In stock; Out of stock; Godowns | `dashboard/home` `inventory` |
| Godowns | Godowns | `GET /v1/godowns` `totalElements` |
| Workers | Workers | `GET /v1/iam/workers` `totalElements` |
| Audit | Events in range | `GET /v1/audit-events` `totalElements` |
| Reports | (already tiles; restyle only) | `reports/summary`, `aging`, `unmatched` |
| Notifications | Unread | the bell's unread count |

Needed from the backend (card hidden until it ships):

| # | Screen | Cards | Ask |
|---|---|---|---|
| B1 | Cash receipts | Cash received in period (trend); Not yet deposited (count, amount) | Per-source split of `received` in `/v1/dashboard/payments` (`cash`, `cheque`, `bankCredit`, each `current`/`previous`), and `cashUndeposited {count, amount}` |
| B2 | Cheques | Awaiting clearance (count, amount); Bounced in period; Due this week | `cheques {pending: {count, amount}, bounced: {count, amount}, dueSoon: {count, amount}}` in `dashboard/payments` |
| B3 | Bank credits | Received by bank in period | The per-source split in B1 |
| B4 | Credit notes | Pending approval (count, amount); Approved in period (amount) | `creditNotes {pending: {count, amount}, approved: {current, previous}}` in `dashboard/sales` or a new `dashboard/receivables` |
| B5 | Allocations | Applied in period (amount, trend) | `allocated {current, previous}` in `dashboard/payments` |
| B6 | Movements | Inward / outward in period (count of movements) | `GET /v1/dashboard/stock?days=` with `inward`, `outward`, `adjustments` as `{current, previous}` |
| B7 | Workers | Pending invitations; Suspended | `invited` and `suspended` counts, or a `status` filter plus `totalElements` on `GET /v1/iam/workers` |
| B8 | Reminders, deliveries | SMS sent / delivered / failed in period | `GET /v1/dashboard/reminders?days=` or counts on `GET /v1/notifications?channel=SMS` |
| B9 | Imports | Recent imports; Rows failed | A list endpoint `GET /v1/imports` (only `/{id}` exists today) |
| B10 | Exports | Recent exports | A list endpoint `GET /v1/exports` (only `/{id}` exists today) |
| B11 | Customer detail | Outstanding; Overdue; Unapplied; Last payment | `GET /v1/customers/{id}/summary` (today only `statement.closingBalance` with a date range) |
| B12 | Orders, dispatches, invoices (cursor lists) | Count of rows matching the current filter | Optional `totalElements` on cursor pages, so a card can follow the filter |

Money in the new dashboard fields should follow the existing dashboard format (rupee strings, read through `dashboardPaise()`), or be documented if it is paise.

**Test:** existing widget tests switch from `ListTile` and text finders to row widgets by type or key. Add a summary test for each list screen: cards hidden without the permission, and hidden when the figure is missing. `flutter analyze`, `flutter test`, `dart run tool/check_l10n.dart`; check on a phone in light and dark, in English and Hindi (long labels must not overflow pills or rows), as owner and as a restricted worker.

**Done when** no screen uses the old `ListTile` list style, every list screen has a header, cards, search and filters, and the available-now cards show live figures.

## 24. Forced app update (0.5 wk) 🔄 phone check left

On 2 Jan 2027 the backend serves `GET /v1/app/config` (answers `1 / 1 / null`, read correctly by the app) and lists the `426` response in its spec. Still to do: the phone check below.

Lets the backend stop builds it no longer supports: below a minimum build the app shows only an "Update required" screen; below the latest build Home shows a dismissible "Update available" card. Build numbers are the `+N` of `version:` in `pubspec.yaml` (Android versionCode), never version strings. **Raise `+N` on every release.**

App side (done 23 Dec 2026):

1. `lib/core/update/app_update.dart`: reads the installed build (`package_info_plus`), fetches `GET /v1/app/config` at start and on every return to the foreground, remembers the policy in shared preferences (a blocked build stays blocked offline), and decides `none` / `optional` / `required`.
2. `AppVersionInterceptor` sends `X-App-Build` and `X-App-Platform: android` on every request (refresh calls included); a `426` from any endpoint marks the build as required at once. `426` maps to `FailureKind.updateRequired`.
3. `redirectFor` sends every route to `/update-required` while required, signed in or not. The screen cannot be left with back. **Update now** uses Google Play's immediate in-app update (`in_app_update`) and falls back to `storeUrl` or the Play Store page.
4. Home shows `UpdateAvailableBanner`; **Later** hides it until the next newer build.
5. Unsynced offline commands stay in the local database across the update (a refused sync batch leaves them pending). Never wipe the database for an update; every schema change needs a drift migration.
6. Until the backend has the endpoint, a `404` means "unknown policy" and nothing is blocked.

Backend asks:

| # | Ask |
|---|---|
| U1 | `GET /v1/app/config`, public (no auth, no `X-Business-Id`), optional query `platform=android`. `200` body `{ "minSupportedBuild": int, "latestBuild": int, "storeUrl": string \| null }`. Values set by config/env per platform, changeable without a deploy if possible. Cacheable for a few minutes. |
| U2 | Read `X-App-Build` (int) and `X-App-Platform` on every request. When the header is present and below `minSupportedBuild`, answer `426` with the usual problem body, `code: "APP_UPDATE_REQUIRED"`, before auth and business checks. A missing header is allowed (older builds, tools). |
| U3 | Exempt `GET /v1/app/config` from the `426` check; also allow the header in CORS if the API ever serves a browser. |
| U4 | Add U1 and the `426` response to the OpenAPI spec, then the app regenerates the client. |

**Test:** `test/core/update/app_update_test.dart` (decision, redirect, 426, offline memory, banner and Later, unknown build). On a phone: install build N, set `minSupportedBuild` to N+1 on staging, reopen the app → update screen; set `latestBuild` only → Home card.

**Rollout:** ship U1–U3 with `minSupportedBuild = 1`, then the first app release containing this milestone. Builds released before it never show the screen (they only see `426` errors), so this goes into the first release.

## 25. Product batches, buying price and near-expiry (3–3.5 wk) 🔄

Backend: pages 107–112 of the API reference (`project.pdf`), live since 1 Jan 2027. Products get a buying price (cost data, only with `PRODUCT_COST_READ`), and products with a shelf life can track batches with a manufacture and expiry date. Before hardening (16).

1. ✅ **API refresh and permission:** regenerate the client, add `PRODUCT_COST_READ` to the worker permissions, check milestone 24 against the live `GET /v1/app/config`.
2. ✅ **Products and batches** (tests pass; live check left)**:** buying price (shown and sent only with `PRODUCT_COST_READ`, otherwise `403`) and "Track batches" (only switchable without stock, `409`) on the product form; price warning; batch list and correction (`PATCH …/batches/{batchId}`, `PRODUCT_MANAGE`, with `version`).
3. ✅ **Stock** (tests pass; live check left)**:** batch number, expiry, manufacture date and buying price on inward and opening lines; the same product may appear once per batch; adjustments name an existing batch; stock per batch (`GET /v1/stock/batch-balances`); movements show and filter by batch.
4. ✅ **Dispatch and returns** (tests pass; live check left)**:** optional batches per line, adding up exactly to the line quantity (omitted: soonest expiry first at confirmation); expired and near-expiry warnings on the draft and in the confirm dialog, never blocking; batches on return lines. The draft editor must send back the batches marked `picked: true`, because saving replaces the lines. Clear message for goods dispatched before tracking (`409`): write off, then post as inward with a batch.
5. ✅ **Report, export, settings, imports** (tests pass; live check left)**:** near-expiry report (date, days, godown), `NEAR_EXPIRY` export, `nearExpiryDays` in settings, new columns in the product and opening-stock templates, `INVALID_BATCH` row error.
6. ✅ **Offline** (tests pass; live check left)**:** one fresh download after the update (products saved earlier have no `batchTracked`); batch details in queued inwards. Choosing batches for a dispatch stays online only: batch balances are not in the offline copy.

Release steps 1–4 together: once a product tracks batches, older builds cannot receive stock for it.

Open questions for the backend:

| # | Question |
|---|---|
| E1 | `RECORD_STOCK_INWARD` voice commands for a batch-tracked product: how is the batch given? |
| E2 | When a worker loses `PRODUCT_COST_READ`, does the change feed send `SCOPE_CHANGED`, so saved costs leave the phone? |

**Test:** owner, worker with and worker without `PRODUCT_COST_READ`; several batches of one product in one inward; editing a draft keeps its chosen batches; expired and near-expiry warnings; offline inward of a tracked product.

## 26. Batch selling price and dispatch line prices (1–1.5 wk) ⬜

Backend: pages 112–113 of the API reference (`config/project.pdf`; the older copy in the root ends before this section). On 2 Jan 2027 it was **not yet in the live API**, so step 1 waits for the deployment. Each batch gets its own selling price, a direct dispatch line can carry a price, and the invoice made on confirmation is priced from the order line, else the dispatch line, else the batches (one invoice line per batch). The product's price is no longer used for direct dispatches: without a typed price, a product that doesn't track batches gives a `PRICE_PENDING` invoice. Before hardening (16); commit milestone 25 first, as both touch the same files.

1. **API refresh:** regenerate the client (never with `--build-filter`) and check that it has `sellingPrice` (batch, stock line), `unitPrice` (dispatch line), `prices` (dispatch confirm) and `batchId`/`batchNumber` (invoice line).
2. **Batches:** selling price shown to everyone with `PRODUCT_READ` and edited with `PRODUCT_MANAGE` (`null` clears it). `BUYING_PRICE_ABOVE_SELLING_PRICE` now compares the batch's own prices; check its wording.
3. **Receiving and opening stock:** optional selling price for a new batch, only with `PRODUCT_MANAGE` (otherwise `403`); empty means the product's price. A different price for an existing batch is refused (`422`). Never sent on adjustments (`422`). Restored when a refused offline inward is corrected.
4. **Opening-stock import:** `sellingPrice` column, left out of the template without `PRODUCT_MANAGE`, independently of the buying price column.
5. **Dispatch draft:** optional price per the line's unit, on direct lines only (an order's dispatch refuses it, `422`), with a hint about what an empty price means. Saving replaces the lines, so saved prices must be sent back. Changing the unit clears the price.
6. **Confirming:** prices on the dispatch page; enter or change them in the confirm dialog (`prices`); a warning, never blocking, when a line will leave the invoice waiting for prices. Offline the dialog shows prices read-only, because an offline confirmation carries none: they are given on the draft.
7. **Invoices:** batch number on invoice lines, on the invoice page and when pricing it, since several lines may now bill one dispatch line.
8. **Texts, tests and live check:** Hindi and English; then a test business on the phone, together with the check left from milestone 25.

Open questions for the backend:

| # | Question |
|---|---|
| S1 | When is this deployed? |
| S2 | Does `unitPrice` need a permission beyond creating or confirming a dispatch? |
| S3 | Can confirmation clear a price given on the draft, or only set or change it? |
| S4 | `unitPrice` may be 0, but an invoice total of zero is refused when pricing: what does confirming such a dispatch do? |

**Test:** editing a draft keeps its prices; changing the unit clears them; an order's dispatch never sends prices; 0 is not the same as empty; a line billed from two batches; a member without `PRODUCT_MANAGE` never sends a selling price; draft prices survive offline sync.

## Waiting on others

| Need | From | Before |
|---|---|---|
| Sample bank statement CSV | Backend | Milestone 12, day 9 |
| Target phone list for speech | Product | End of week 1 (spike) |
| Release signing key | Owner | Milestone 16 |
| `/.well-known/assetlinks.json` for the release key | Backend | Milestone 16 |
| Hindi text review | Native speaker | Milestone 16 |
| Dashboard figures B1–B12 for the redesigned cards (see milestone 23) | Backend | Milestone 23, set a |
| Answers E1–E2 on batches (see milestone 25) | Backend | Milestone 25, step 6 |
| Batch selling price and dispatch line prices deployed; answers S1–S4 (see milestone 26) | Backend | Milestone 26, step 1 |
