import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dispatchpay/app/app.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/api/api_client.dart';
import 'package:dispatchpay/core/auth/session.dart';
import 'package:dispatchpay/core/auth/session_controller.dart';
import 'package:dispatchpay/core/config/app_config.dart';
import 'package:dispatchpay/core/db/app_database.dart';
import 'package:dispatchpay/core/l10n/l10n.dart';
import 'package:dispatchpay/core/sync/connection_status.dart';
import 'package:dispatchpay/core/sync/sync_controller.dart';
import 'package:dispatchpay/core/tenancy/selected_business.dart';
import 'package:dispatchpay/core/time/clock.dart';
import 'package:dispatchpay/features/business/data/invite_links.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_adapter.dart';

final harnessNow = DateTime.utc(2026, 12, 6, 10);

Session harnessSession() => Session(
  userId: 'u1',
  sessionId: 's1',
  accessToken: 'A1',
  accessTokenExpiresAt: harnessNow.add(const Duration(minutes: 15)),
  refreshToken: 'R1',
  refreshTokenExpiresAt: harnessNow.add(const Duration(days: 30)),
);

Map<String, Object?> membership(String businessId, String name, {String role = 'OWNER', String status = 'ACTIVE'}) => {
  'membershipId': 'm-$businessId',
  'businessId': businessId,
  'businessName': name,
  'role': role,
  'status': status,
  'timezone': 'Asia/Kolkata',
};

/// The identity endpoints of the backend, in memory.
class FakeBackend {
  FakeBackend({
    List<Map<String, Object?>>? memberships,
    Map<String, List<String>>? workerPermissions,
    this.mobile = '+919912345678',
  }) : memberships = memberships ?? [membership('b1', 'Sharma Traders')],
       workerPermissions = workerPermissions ?? {};

  /// The profile mobile; null for an account that has just signed up.
  String? mobile;

  final List<Map<String, Object?>> memberships;

  /// Grants of a WORKER membership, by business id.
  final Map<String, List<String>> workerPermissions;

  /// Answers `POST /v1/iam/invitations/accept` instead of the default (joining 'b-joined').
  Future<FakeResponse> Function(RequestOptions options)? onAccept;

  /// Answers other endpoints (master data, …); null falls through to 404.
  Future<FakeResponse?> Function(RequestOptions options)? onRequest;

  late final adapter = FakeAdapter(_handle);

  List<RequestOptions> get requests => adapter.requests;

  RequestOptions lastRequest(String method, String path) =>
      requests.lastWhere((r) => r.method == method && r.path == path);

  Map<String, Object?> _me() => {
    'userId': 'u1',
    'email': 'asha@example.com',
    'mobile': mobile,
    'profileComplete': mobile != null,
    'memberships': memberships,
  };

  /// When set, every request fails as if the phone had no connection.
  bool unreachable = false;

  Future<FakeResponse> _handle(RequestOptions o) async {
    if (unreachable) throw const SocketException('no route to host');
    switch ((o.method, o.path)) {
      case ('GET', '/v1/iam/me'):
        return FakeResponse(200, _me());
      case ('PUT', '/v1/iam/me/mobile'):
        mobile = requestBody(o)['mobile']! as String;
        return FakeResponse(200, _me());
      case ('GET', '/v1/iam/permissions'):
        final businessId = o.headers['X-Business-Id'];
        final m = memberships.where((m) => m['businessId'] == businessId).firstOrNull;
        if (m == null) return FakeResponse(404, problem(404, 'NOT_FOUND'));
        if (m['status'] != 'ACTIVE') return FakeResponse(403, problem(403, 'MEMBERSHIP_SUSPENDED'));
        final owner = m['role'] == 'OWNER';
        return FakeResponse(200, {
          'businessId': businessId,
          'membershipId': m['membershipId'],
          'role': m['role'],
          'permissions': owner ? ['PRODUCT_READ', 'CUSTOMER_READ'] : workerPermissions[businessId] ?? const [],
          'godownScope': {'all': owner, 'godownIds': <String>[]},
        });
      case ('POST', '/v1/businesses'):
        final name = requestBody(o)['name']! as String;
        memberships.add(membership('b-new', name));
        return FakeResponse(201, {
          'id': 'b-new',
          'membershipId': 'm-b-new',
          'name': name,
          'role': 'OWNER',
          'status': 'ACTIVE',
          'timezone': 'Asia/Kolkata',
          'createdAt': harnessNow.toIso8601String(),
        });
      case ('POST', '/v1/iam/invitations/accept'):
        if (onAccept != null) return onAccept!(o);
        if (mobile == null) return FakeResponse(403, problem(403, 'PROFILE_INCOMPLETE'));
        memberships.add(membership('b-joined', 'Gupta Wholesale', role: 'WORKER'));
        return const FakeResponse(201, {
          'businessId': 'b-joined',
          'businessName': 'Gupta Wholesale',
          'membershipId': 'm-b-joined',
          'role': 'WORKER',
          'status': 'ACTIVE',
        });
      case ('POST', '/v1/sessions/revoke'):
        return const FakeResponse(200, {
          'revokedSessionIds': ['s1'],
        });
    }
    final answer = await onRequest?.call(o);
    if (answer != null) return answer;
    return FakeResponse(404, problem(404, 'NOT_FOUND'));
  }
}

/// The JSON body of [request], as the server would read it.
Map<String, Object?> requestBody(RequestOptions request) =>
    jsonDecode(jsonEncode(request.data)) as Map<String, Object?>;

class AppHarness {
  AppHarness(this.container, this.backend, this.links);

  final ProviderContainer container;
  final FakeBackend backend;

  /// Feeds links to the app as if the phone opened them.
  final StreamController<Uri> links;

  String get location => container.read(routerProvider).routerDelegate.currentConfiguration.uri.path;
}

/// Starts the whole app against [backend]. [selected] is the business
/// remembered from an earlier visit.
Future<AppHarness> pumpApp(
  WidgetTester tester, {
  Session? session,
  String? selected,
  FakeBackend? backend,
  Map<String, Object> prefs = const {},
  List<SessionEndHook> hooks = const [],
  Clock? clock,
  List<Override> overrides = const [],
}) async {
  backend ??= FakeBackend();
  // Each test opens its own in-memory database.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  SharedPreferences.setMockInitialValues({...prefs, SelectedBusinessController.prefKey('u1'): ?selected});
  final preferences = await SharedPreferences.getInstance();
  final links = StreamController<Uri>.broadcast();
  addTearDown(links.close);
  final container = ProviderContainer(
    overrides: [
      appConfigProvider.overrideWithValue(
        AppConfig.validate(flavor: 'prod', appEnv: 'prod', apiBaseUrl: 'https://api.example.com'),
      ),
      sharedPreferencesProvider.overrideWithValue(preferences),
      sessionStoreProvider.overrideWithValue(MemorySessionStore(session)),
      sessionEndHooksProvider.overrideWithValue(hooks),
      clockProvider.overrideWithValue(clock ?? () => harnessNow),
      incomingLinksProvider.overrideWithValue(links.stream),
      appDatabaseProvider.overrideWith((ref) {
        final db = AppDatabase(NativeDatabase.memory());
        ref.onDispose(db.close);
        return db;
      }),
      networkChangesProvider.overrideWithValue(const Stream.empty()),
      syncAutoStartProvider.overrideWithValue(false),
      ...overrides,
    ],
  );
  addTearDown(container.dispose);
  container.read(dioProvider).httpClientAdapter = backend.adapter;
  await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const DispatchPayApp()));
  await tester.pumpAndSettle();
  return AppHarness(container, backend, links);
}
