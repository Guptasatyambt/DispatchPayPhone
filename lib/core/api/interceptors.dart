import 'dart:developer' as developer;

import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';

import '../errors/app_failure.dart';
import '../time/clock.dart';
import 'token_refresher.dart';

/// Keys this layer keeps in [RequestOptions.extra].
abstract final class RequestExtras {
  static const userId = 'dp.userId';
  static const sessionId = 'dp.sessionId';
  static const businessId = 'dp.businessId';
  static const retried = 'dp.retried';
  static const startedAt = 'dp.startedAt';
}

/// Endpoints that work without a signed-in session.
bool isPublicPath(String path) => path.startsWith('/v1/auth/') || path == '/v1/app/config';

/// Endpoints that are not about one business, so they never carry `X-Business-Id`.
bool isTenantFreePath(String path) =>
    isPublicPath(path) ||
    path == '/v1/iam/me' ||
    path == '/v1/iam/me/mobile' ||
    path == '/v1/businesses' ||
    path == '/v1/iam/invitations/accept' ||
    path == '/v1/sessions/revoke';

/// Commands the backend accepts without an `Idempotency-Key` (from the spec).
final _commandsWithoutKey = <RegExp>[
  RegExp(r'^/v1/auth/'),
  RegExp(r'^/v1/sessions/revoke$'),
  RegExp(r'^/v1/iam/me/mobile$'),
  RegExp(r'^/v1/iam/workers/[^/]+/suspend$'),
  // Deduplicated by the body's clientOperationId instead (reused on retry).
  RegExp(r'^/v1/voice-commands$'),
  // Marking read is naturally idempotent.
  RegExp(r'^/v1/notifications/[^/]+/read$'),
  RegExp(r'^/v1/notifications/read-all$'),
  // Each command carries its own clientCommandId instead.
  RegExp(r'^/v1/sync/commands$'),
];

/// Every request gets an `X-Correlation-Id`, kept across retries of the same
/// request, so a failure the user reports can be found in the backend logs.
class CorrelationIdInterceptor extends Interceptor {
  CorrelationIdInterceptor([Uuid? uuid]) : _uuid = uuid ?? const Uuid();

  final Uuid _uuid;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers.putIfAbsent('X-Correlation-Id', _uuid.v4);
    handler.next(options);
  }
}

/// Tells the backend which build is calling (`X-App-Build`, `X-App-Platform`),
/// and reports a `426` refusal: the backend no longer supports this build.
class AppVersionInterceptor extends Interceptor {
  AppVersionInterceptor({required this.buildNumber, required this.onUpdateRequired});

  /// Null when unknown: no header is sent.
  final int? buildNumber;
  final void Function() onUpdateRequired;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (buildNumber != null) {
      options.headers['X-App-Build'] = '$buildNumber';
      options.headers['X-App-Platform'] = 'android';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 426) onUpdateRequired();
    handler.next(err);
  }
}

/// Adds `X-Business-Id` from the selected business to business-scoped
/// requests, read at send time. Without a selection the header is omitted and
/// the backend answers `422 BUSINESS_NOT_SELECTED`.
class BusinessHeaderInterceptor extends Interceptor {
  BusinessHeaderInterceptor(this._selectedBusinessId);

  final String? Function() _selectedBusinessId;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (!isTenantFreePath(options.path) && !options.headers.containsKey('X-Business-Id')) {
      final businessId = _selectedBusinessId();
      if (businessId != null) {
        options.headers['X-Business-Id'] = businessId;
        options.extra[RequestExtras.businessId] = businessId;
      }
    }
    handler.next(options);
  }
}

/// Refuses to send a command without an `Idempotency-Key`.
///
/// The key must come from the caller (one per user action, reused on retry):
/// generating it here would make every retry a new action.
class IdempotencyGuardInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final method = options.method.toUpperCase();
    final isCommand = method == 'POST' || method == 'PUT' || method == 'PATCH' || method == 'DELETE';
    final exempt = _commandsWithoutKey.any((pattern) => pattern.hasMatch(options.path));
    final key = options.headers['Idempotency-Key'];
    if (isCommand && !exempt && (key is! String || key.isEmpty)) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: AppFailure(
            kind: FailureKind.unexpected,
            code: ErrorCodes.idempotencyKeyRequired,
            detail: '$method ${options.path} sent without an Idempotency-Key (app bug).',
          ),
        ),
      );
      return;
    }
    handler.next(options);
  }
}

/// Attaches the access token and keeps it fresh.
///
/// - Refreshes shortly before expiry, and once after a `401`.
/// - Retries a request at most once, and only for the same signed-in user and
///   session that sent it: a request is never replayed under another identity.
/// - When the refresh is refused the session is expired (the app returns to
///   sign-in) and the original request fails; nothing is replayed.
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required SessionAccess session,
    required TokenRefresher refresher,
    required Dio dio,
    required Clock clock,
  }) : _session = session,
       _refresher = refresher,
       _dio = dio,
       _clock = clock;

  final SessionAccess _session;
  final TokenRefresher _refresher;
  final Dio _dio;
  final Clock _clock;

  static const _unauthenticated = AppFailure(kind: FailureKind.unauthenticated, code: ErrorCodes.unauthenticated);

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    if (isPublicPath(options.path)) return handler.next(options);

    var session = _session.current;
    if (session == null) {
      return handler.reject(DioException(requestOptions: options, error: _unauthenticated));
    }
    if (session.accessTokenExpiresSoon(_clock())) {
      try {
        session = await _refresher.refresh(session);
      } on RefreshRejected catch (rejected) {
        return handler.reject(DioException(requestOptions: options, error: rejected.failure));
      } on AppFailure catch (failure) {
        return handler.reject(DioException(requestOptions: options, error: failure));
      }
    }
    options.headers['Authorization'] = 'Bearer ${session.accessToken}';
    options.extra[RequestExtras.userId] = session.userId;
    options.extra[RequestExtras.sessionId] = session.sessionId;
    handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final options = err.requestOptions;
    final eligible =
        err.response?.statusCode == 401 && !isPublicPath(options.path) && options.extra[RequestExtras.retried] != true;
    if (!eligible) return handler.next(err);

    final current = _session.current;
    if (current == null ||
        current.userId != options.extra[RequestExtras.userId] ||
        current.sessionId != options.extra[RequestExtras.sessionId]) {
      return handler.next(err);
    }

    try {
      final sentToken = options.headers['Authorization'];
      final usable = sentToken == 'Bearer ${current.accessToken}' ? await _refresher.refresh(current) : current;
      options
        ..headers['Authorization'] = 'Bearer ${usable.accessToken}'
        ..extra[RequestExtras.retried] = true;
      // Same options, so the same Idempotency-Key and correlation id: a command
      // that did run the first time is replayed by the backend, not repeated.
      return handler.resolve(await _dio.fetch<Object?>(options));
    } on RefreshRejected {
      return handler.next(err);
    } on DioException catch (retryError) {
      return handler.next(retryError);
    } on AppFailure catch (failure) {
      return handler.next(DioException(requestOptions: options, error: failure));
    }
  }
}

/// Debug-only request log: method, path, status, duration, correlation id.
/// Never headers or bodies (tokens, OTPs, customer data).
class RequestLogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra[RequestExtras.startedAt] = DateTime.now().millisecondsSinceEpoch;
    handler.next(options);
  }

  @override
  void onResponse(Response<Object?> response, ResponseInterceptorHandler handler) {
    _log(response.requestOptions, response.statusCode);
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _log(err.requestOptions, err.response?.statusCode, err.response?.data);
    handler.next(err);
  }

  void _log(RequestOptions options, int? status, [Object? errorBody]) {
    final started = options.extra[RequestExtras.startedAt] as int?;
    final ms = started == null ? '?' : '${DateTime.now().millisecondsSinceEpoch - started}';
    final code = errorBody is Map ? ' ${errorBody['code']}' : '';
    developer.log(
      '${options.method} ${options.path} → ${status ?? 'no response'}$code (${ms}ms) '
      'cid=${options.headers['X-Correlation-Id']}',
      name: 'api',
    );
  }
}
