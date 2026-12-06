# DispatchPay Android app

Flutter client for the DispatchPay Spring Boot backend (Step 3 of the development plan). Android only. It talks only to the Spring backend, never to the AI service.

Phase 1 covers the backend modules M00–M08. Features whose backend API is not built yet appear in the app with a "future update" message.

## Prerequisites

- Flutter 3.41.9 (stable), Java 17+, Android SDK 35+
- The backend running locally for development (see the backend README): `http://localhost:8080`

## Run

Each environment is a separate Android flavor with its own config file:

| Flavor | Application id | App name | Config |
|---|---|---|---|
| `dev` | `com.dispatchpay.dev` | DispatchPay Dev | `config/dev.json` (HTTP allowed, for a local backend) |
| `staging` | `com.dispatchpay.staging` | DispatchPay Staging | `config/staging.json` (HTTPS only) |
| `prod` | `com.dispatchpay` | DispatchPay | `config/prod.json` (HTTPS only) |

```sh
flutter run --flavor dev --dart-define-from-file=config/dev.json
```

In VS Code, pick **DispatchPay dev** in Run and Debug (`.vscode/launch.json`).

- The emulator reaches your computer's `localhost` as `10.0.2.2`, which is what `config/dev.json` uses. For a physical phone, copy it to `config/dev.local.json` (git-ignored), set your computer's LAN IP, and pass that file instead.
- The app refuses to start, with a configuration error screen, if the config file does not match the flavor, if a non-dev build uses HTTP, or if the URL is still a placeholder. The staging and prod URLs in `config/` are placeholders (`.invalid`) until those environments exist.
- Dev and staging builds show a corner banner with the environment name.

## API client

The client is generated from the backend's springdoc spec, committed as `api/openapi.json`:

```sh
dart run tool/update_api.dart              # fetch from http://localhost:8080/v3/api-docs and regenerate
dart run tool/update_api.dart --no-fetch   # regenerate from the committed spec
```

- The generator reads `api/openapi.generator.json`, derived from the spec with calendar dates (`format: date`) turned into plain strings: as `DateTime` they would be read as local-midnight instants and sent back as timestamps the backend refuses. Wrap them with `LocalDate` (`lib/core/format/local_date.dart`).
- Output: `lib/core/api/generated/` (one Retrofit client per backend module, freezed models). Never edit it by hand; commit it together with the spec. CI fails if it is stale.
- `X-Business-Id` is added by the network layer from the selected business. `Idempotency-Key` is a parameter on each command: the caller creates one key per user action and reuses it on retry.
- Quantities and unit factors arrive as decimal strings and stay `String` in the DTOs. Convert with `toDecimal()` from `lib/core/api/decimal_wire.dart`; never use `double` for them. Money is `int` paise.
- The PATCH endpoints for customers, dispatches, orders and products take a JSON object: build the body as a `Map`, where an omitted key keeps a field and `null` clears it.

## Checks

```sh
dart run tool/check_l10n.dart   # Hindi and English have the same texts; no hard-coded UI text
flutter analyze
flutter test
flutter build apk --flavor dev --debug --dart-define-from-file=config/dev.json
```

To check the network layer against a running backend (skipped otherwise; the refresh token is rotated by the run):

```sh
flutter test test/live --dart-define=LIVE_REFRESH_TOKEN=<token> --dart-define=LIVE_BUSINESS_ID=<uuid>
```

CI (`.github/workflows/ci.yml`) runs the same steps plus the generated-code check and uploads the dev APK.

## Release signing

Release builds read `android/key.properties` (git-ignored, never commit it or the keystore):

```properties
storeFile=../keystore/dispatchpay-upload.jks
storePassword=...
keyAlias=upload
keyPassword=...
```

`storeFile` is relative to `android/`. Without this file, release builds are signed with the debug key and Gradle prints a warning: such builds cannot be distributed.
