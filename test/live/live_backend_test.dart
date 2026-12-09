// Runs the real network stack against a running backend. Skipped unless a
// refresh token is given, so CI and normal `flutter test` runs skip it:
//
//   flutter test test/live --dart-define=LIVE_REFRESH_TOKEN=<token> \
//     --dart-define=LIVE_BUSINESS_ID=<uuid> [--dart-define=LIVE_API=http://localhost:8080]
//
// The refresh token is consumed (rotated) by the run; the new one is printed.
import 'package:dio/dio.dart';
import 'package:dispatchpay/core/api/generated/dispatch_pay_api.dart';
import 'package:dispatchpay/core/api/generated/models/create_godown_request.dart';
import 'package:dispatchpay/core/api/generated/models/update_godown_request.dart';
import 'package:dispatchpay/core/api/interceptors.dart';
import 'package:dispatchpay/core/api/token_refresher.dart';
import 'package:dispatchpay/core/auth/session.dart';
import 'package:dispatchpay/core/errors/app_failure.dart';
import 'package:flutter_test/flutter_test.dart';

const _api = String.fromEnvironment('LIVE_API', defaultValue: 'http://localhost:8080');
const _refreshToken = String.fromEnvironment('LIVE_REFRESH_TOKEN');
const _businessId = String.fromEnvironment('LIVE_BUSINESS_ID');

class _Session implements SessionAccess {
  _Session(this.current);

  @override
  Session? current;

  @override
  Future<void> replaceTokens(Session rotated) async => current = rotated;

  @override
  Future<void> expire() async => current = null;
}

void main() {
  final skip = _refreshToken.isEmpty ? 'pass --dart-define=LIVE_REFRESH_TOKEN to run' : null;

  test('real backend: refresh, retry after 401, tenant header, errors', () async {
    final now = DateTime.now().toUtc();
    // Unknown user/session ids: the refresh response tells us the real ones only
    // through the token; the interceptor only needs them to be stable.
    final session = _Session(
      Session(
        userId: 'live',
        sessionId: 'live',
        accessToken: 'not-a-valid-token',
        accessTokenExpiresAt: now.add(const Duration(minutes: 10)),
        refreshToken: _refreshToken,
        refreshTokenExpiresAt: now.add(const Duration(days: 30)),
      ),
    );
    final options = BaseOptions(baseUrl: _api, connectTimeout: const Duration(seconds: 5));
    final refresher = TokenRefresher(bareDio: Dio(options), session: session);
    final dio = Dio(options);
    dio.interceptors.addAll([
      CorrelationIdInterceptor(),
      BusinessHeaderInterceptor(() => _businessId),
      IdempotencyGuardInterceptor(),
      AuthInterceptor(session: session, refresher: refresher, dio: dio, clock: () => DateTime.now().toUtc()),
    ]);
    final api = DispatchPayApi(dio);

    // 1. Invalid access token → real 401 → one refresh → retried → 200.
    final me = await api.m01IdentityAccess.accessMe();
    expect(me.userId, isNotNull);
    expect(session.current!.refreshToken, isNot(_refreshToken), reason: 'refresh token rotated');

    // 2. Business-scoped call with the selected business header.
    final godowns = await api.m03GodownsProductsCustomers.godownList();
    expect(godowns.items, isNotNull);

    // 3. Real problem+json validation error with field messages.
    final validation = await api.m03GodownsProductsCustomers
        .godownCreate(
          body: const CreateGodownRequest(name: ''),
          idempotencyKey: 'live-${now.microsecondsSinceEpoch}',
        )
        .then<AppFailure?>((_) => null, onError: AppFailure.from);
    expect(validation!.kind, FailureKind.validation);
    expect(validation.fieldMessages.keys, contains('name'));
    expect(validation.correlationId, isNotNull);

    // 4. Real version conflict on a stale edit.
    if (godowns.items!.isNotEmpty) {
      final godown = godowns.items!.first;
      final conflict = await api.m03GodownsProductsCustomers
          .godownUpdate(
            id: godown.id!,
            body: UpdateGodownRequest(name: godown.name!, version: (godown.version ?? 0) + 99),
            idempotencyKey: 'live-v-${now.microsecondsSinceEpoch}',
          )
          .then<AppFailure?>((_) => null, onError: AppFailure.from);
      expect(conflict!.code, ErrorCodes.versionConflict);
    }

    // 5. The client refuses a command without an idempotency key, before sending.
    final guarded = await api.m03GodownsProductsCustomers
        .godownCreate(body: const CreateGodownRequest(name: 'No key'))
        .then<AppFailure?>((_) => null, onError: AppFailure.from);
    expect(guarded!.code, ErrorCodes.idempotencyKeyRequired);

    // ignore: avoid_print
    print('LIVE_NEXT_REFRESH_TOKEN=${session.current!.refreshToken}');
  }, skip: skip);
}
