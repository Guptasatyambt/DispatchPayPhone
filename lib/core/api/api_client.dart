import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/session.dart';
import '../auth/session_controller.dart';
import '../config/app_config.dart';
import '../sync/connection_status.dart';
import '../tenancy/selected_business.dart';
import '../time/clock.dart';
import '../update/app_update.dart';
import 'generated/dispatch_pay_api.dart';
import 'interceptors.dart';
import 'token_refresher.dart';

final appConfigProvider = Provider<AppConfig>(
  (ref) => throw UnimplementedError('Overridden in main() with the validated config.'),
);

BaseOptions _baseOptions(AppConfig config) => BaseOptions(
  baseUrl: config.apiBaseUrl.toString(),
  connectTimeout: const Duration(seconds: 10),
  sendTimeout: const Duration(seconds: 30),
  receiveTimeout: const Duration(seconds: 30),
  contentType: Headers.jsonContentType,
  responseType: ResponseType.json,
);

class _SessionAccess implements SessionAccess {
  _SessionAccess(this._ref);

  final Ref _ref;

  SessionController get _controller => _ref.read(sessionControllerProvider.notifier);

  @override
  Session? get current => _controller.current;

  @override
  Future<void> replaceTokens(Session rotated) => _controller.replaceTokens(rotated);

  @override
  Future<void> expire() => _controller.expire();
}

final tokenRefresherProvider = Provider<TokenRefresher>((ref) {
  final config = ref.watch(appConfigProvider);
  // No auth interceptor here: the refresh call must not trigger another refresh.
  final bare = Dio(_baseOptions(config))..interceptors.addAll([CorrelationIdInterceptor(), _appVersion(ref)]);
  if (kDebugMode) bare.interceptors.add(RequestLogInterceptor());
  return TokenRefresher(bareDio: bare, session: _SessionAccess(ref));
});

AppVersionInterceptor _appVersion(Ref ref) => AppVersionInterceptor(
  buildNumber: ref.watch(appBuildProvider).buildNumber,
  onUpdateRequired: () => ref.read(appUpdateProvider.notifier).markRequired(),
);

/// The one HTTP client for the backend. Interceptor order matters:
/// correlation id first (so every later step and log has it), then the app
/// build (and the 426 "update required" check), then tenant,
/// idempotency guard and auth, then logging of what actually went out.
final dioProvider = Provider<Dio>((ref) {
  final config = ref.watch(appConfigProvider);
  final dio = Dio(_baseOptions(config));
  dio.interceptors.addAll([
    CorrelationIdInterceptor(),
    _appVersion(ref),
    ReachabilityInterceptor(
      onReachable: () => ref.read(connectionStatusProvider.notifier).reachable(),
      onUnreachable: () => ref.read(connectionStatusProvider.notifier).unreachable(),
    ),
    BusinessHeaderInterceptor(() => ref.read(selectedBusinessProvider)),
    IdempotencyGuardInterceptor(),
    AuthInterceptor(
      session: _SessionAccess(ref),
      refresher: ref.watch(tokenRefresherProvider),
      dio: dio,
      clock: ref.watch(clockProvider),
    ),
    if (kDebugMode) RequestLogInterceptor(),
  ]);
  ref.onDispose(dio.close);
  return dio;
});

/// Generated clients, one per backend module (`api.m03GodownsProductsCustomers`, …).
final apiProvider = Provider<DispatchPayApi>((ref) => DispatchPayApi(ref.watch(dioProvider)));
