import 'package:dio/dio.dart';
import 'package:dispatchpay/core/api/interceptors.dart';
import 'package:dispatchpay/core/api/token_refresher.dart';
import 'package:dispatchpay/core/auth/session.dart';
import 'package:dispatchpay/core/errors/app_failure.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_adapter.dart';

final _now = DateTime.utc(2026, 12, 6, 10);

Session _session({
  String access = 'A1',
  String refresh = 'R1',
  String user = 'u1',
  String sid = 's1',
  Duration ttl = const Duration(minutes: 15),
}) => Session(
  userId: user,
  sessionId: sid,
  accessToken: access,
  accessTokenExpiresAt: _now.add(ttl),
  refreshToken: refresh,
  refreshTokenExpiresAt: _now.add(const Duration(days: 30)),
);

class _FakeSession implements SessionAccess {
  _FakeSession(this.current);

  @override
  Session? current;
  int expired = 0;

  @override
  Future<void> replaceTokens(Session rotated) async => current = rotated;

  @override
  Future<void> expire() async {
    expired++;
    current = null;
  }
}

class _Harness {
  _Harness({required Session? session, required this.api, required this.refresh, String? businessId}) {
    this.session = _FakeSession(session);
    refreshAdapter = FakeAdapter(refresh);
    apiAdapter = FakeAdapter(api);
    final bare = Dio(BaseOptions(baseUrl: 'http://test'))..httpClientAdapter = refreshAdapter;
    final refresher = TokenRefresher(bareDio: bare, session: this.session);
    dio = Dio(BaseOptions(baseUrl: 'http://test'))..httpClientAdapter = apiAdapter;
    dio.interceptors.addAll([
      CorrelationIdInterceptor(),
      BusinessHeaderInterceptor(() => businessId),
      IdempotencyGuardInterceptor(),
      AuthInterceptor(session: this.session, refresher: refresher, dio: dio, clock: () => _now),
    ]);
  }

  late final _FakeSession session;
  late final FakeAdapter apiAdapter;
  late final FakeAdapter refreshAdapter;
  late final Dio dio;
  final Future<FakeResponse> Function(RequestOptions) api;
  final Future<FakeResponse> Function(RequestOptions) refresh;
}

Map<String, Object?> _tokens(String access, String refresh) => {
  'accessToken': access,
  'accessTokenExpiresAt': _now.add(const Duration(minutes: 15)).toIso8601String(),
  'refreshToken': refresh,
  'refreshTokenExpiresAt': _now.add(const Duration(days: 30)).toIso8601String(),
  'userId': 'u1',
  'sessionId': 's1',
  'tokenType': 'Bearer',
};

Future<FakeResponse> _okIfToken(RequestOptions o, String token) async => o.headers['Authorization'] == 'Bearer $token'
    ? const FakeResponse(200, {'ok': true})
    : FakeResponse(401, problem(401, 'UNAUTHENTICATED'));

void main() {
  test('attaches the bearer token, correlation id and selected business', () async {
    final h = _Harness(
      session: _session(),
      businessId: 'b1',
      api: (o) => _okIfToken(o, 'A1'),
      refresh: (_) async => throw StateError('no refresh expected'),
    );
    await h.dio.get<Object?>('/v1/godowns');
    final sent = h.apiAdapter.requests.single;
    expect(sent.headers['Authorization'], 'Bearer A1');
    expect(sent.headers['X-Business-Id'], 'b1');
    expect(sent.headers['X-Correlation-Id'], isA<String>());
  });

  test('tenant-free endpoints never carry X-Business-Id', () async {
    final h = _Harness(
      session: _session(),
      businessId: 'b1',
      api: (o) => _okIfToken(o, 'A1'),
      refresh: (_) async => const FakeResponse(500),
    );
    await h.dio.get<Object?>('/v1/iam/me');
    expect(h.apiAdapter.requests.single.headers.containsKey('X-Business-Id'), isFalse);
  });

  test('refreshes once after a 401 and retries with the same idempotency key and correlation id', () async {
    final h = _Harness(
      session: _session(),
      api: (o) => _okIfToken(o, 'A2'),
      refresh: (o) async => FakeResponse(200, _tokens('A2', 'R2')),
    );
    final response = await h.dio.post<Object?>(
      '/v1/godowns',
      data: {'name': 'Main'},
      options: Options(headers: {'Idempotency-Key': 'key-1'}),
    );
    expect(response.statusCode, 200);
    expect(h.refreshAdapter.requests, hasLength(1));
    expect(h.refreshAdapter.requests.single.data, {'refreshToken': 'R1'});
    final [first, retry] = h.apiAdapter.requests;
    expect(retry.headers['Idempotency-Key'], 'key-1');
    expect(retry.headers['X-Correlation-Id'], first.headers['X-Correlation-Id']);
    expect(h.session.current!.refreshToken, 'R2');
  });

  test('concurrent 401s share a single refresh (refresh tokens are single-use)', () async {
    final h = _Harness(
      session: _session(),
      api: (o) => _okIfToken(o, 'A2'),
      refresh: (o) async {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        return FakeResponse(200, _tokens('A2', 'R2'));
      },
    );
    final results = await Future.wait([for (var i = 0; i < 5; i++) h.dio.get<Object?>('/v1/godowns')]);
    expect(results.every((r) => r.statusCode == 200), isTrue);
    expect(h.refreshAdapter.requests, hasLength(1));
  });

  test('refreshes before sending when the access token is about to expire', () async {
    final h = _Harness(
      session: _session(ttl: const Duration(seconds: 10)),
      api: (o) => _okIfToken(o, 'A2'),
      refresh: (o) async => FakeResponse(200, _tokens('A2', 'R2')),
    );
    await h.dio.get<Object?>('/v1/godowns');
    expect(h.apiAdapter.requests.single.headers['Authorization'], 'Bearer A2');
  });

  test('a refused refresh expires the session and does not replay the request', () async {
    final h = _Harness(
      session: _session(),
      api: (o) => _okIfToken(o, 'never'),
      refresh: (o) async => FakeResponse(401, problem(401, 'UNAUTHENTICATED')),
    );
    final error = await h.dio
        .post<Object?>('/v1/godowns', options: Options(headers: {'Idempotency-Key': 'k'}))
        .then<Object?>((_) => null, onError: (Object e) => e);
    expect(AppFailure.from(error!).kind, FailureKind.unauthenticated);
    expect(h.session.expired, 1);
    expect(h.apiAdapter.requests, hasLength(1), reason: 'no replay after the session ended');
  });

  test('a network failure during refresh keeps the session', () async {
    final h = _Harness(
      session: _session(),
      api: (o) => _okIfToken(o, 'never'),
      refresh: (o) async => throw DioException.connectionError(requestOptions: o, reason: 'offline'),
    );
    final error = await h.dio.get<Object?>('/v1/godowns').then<Object?>((_) => null, onError: (Object e) => e);
    expect(AppFailure.from(error!).kind, FailureKind.network);
    expect(h.session.expired, 0);
    expect(h.session.current, isNotNull);
  });

  test('never retries a request under a different signed-in user', () async {
    late _Harness h;
    h = _Harness(
      session: _session(),
      api: (o) async {
        // Another user signs in while this request is in flight.
        h.session.current = _session(user: 'u2', sid: 's2', access: 'B1', refresh: 'Q1');
        return FakeResponse(401, problem(401, 'UNAUTHENTICATED'));
      },
      refresh: (_) async => throw StateError('must not refresh for another user'),
    );
    final error = await h.dio
        .post<Object?>('/v1/godowns', options: Options(headers: {'Idempotency-Key': 'k'}))
        .then<Object?>((_) => null, onError: (Object e) => e);
    expect(AppFailure.from(error!).kind, FailureKind.unauthenticated);
    expect(h.apiAdapter.requests, hasLength(1));
  });

  test('without a session, protected requests fail locally and public ones go out', () async {
    final h = _Harness(
      session: null,
      api: (o) async => const FakeResponse(202, {}),
      refresh: (_) async => const FakeResponse(500),
    );
    final error = await h.dio.get<Object?>('/v1/iam/me').then<Object?>((_) => null, onError: (Object e) => e);
    expect(AppFailure.from(error!).kind, FailureKind.unauthenticated);
    await h.dio.post<Object?>('/v1/auth/otp/request', data: {'mobile': '9912345678'});
    expect(h.apiAdapter.requests.single.path, '/v1/auth/otp/request');
    expect(h.apiAdapter.requests.single.headers.containsKey('Authorization'), isFalse);
  });

  test('commands without an Idempotency-Key are refused before sending', () async {
    final h = _Harness(
      session: _session(),
      api: (o) => _okIfToken(o, 'A1'),
      refresh: (_) async => const FakeResponse(500),
    );
    final error = await h.dio
        .post<Object?>('/v1/godowns', data: {'name': 'x'})
        .then<Object?>((_) => null, onError: (Object e) => e);
    expect(AppFailure.from(error!).code, ErrorCodes.idempotencyKeyRequired);
    expect(h.apiAdapter.requests, isEmpty);

    // Exempt by the backend contract.
    await h.dio.post<Object?>('/v1/iam/workers/w1/suspend');
    await h.dio.post<Object?>('/v1/notifications/n1/read');
    await h.dio.post<Object?>('/v1/notifications/read-all');
    await h.dio.post<Object?>('/v1/sync/commands');
    expect(h.apiAdapter.requests, hasLength(4));
  });
}
