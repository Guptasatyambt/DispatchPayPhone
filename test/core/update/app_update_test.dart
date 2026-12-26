import 'package:dio/dio.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/api/api_client.dart';
import 'package:dispatchpay/core/auth/session_controller.dart';
import 'package:dispatchpay/core/errors/app_failure.dart';
import 'package:dispatchpay/core/l10n/l10n.dart';
import 'package:dispatchpay/core/update/app_update.dart';
import 'package:dispatchpay/features/update/update_screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';

const _installed = AppBuild(buildNumber: 5, packageName: 'com.dispatchpay');

FakeBackend _backend({Map<String, Object?>? policy, int status = 200}) {
  final backend = FakeBackend();
  backend.onRequest = (o) async {
    if (o.path == appConfigPath) return policy == null ? const FakeResponse(404) : FakeResponse(status, policy);
    if (o.path == '/v1/old-endpoint') return FakeResponse(426, problem(426, ErrorCodes.appUpdateRequired));
    return null;
  };
  return backend;
}

void main() {
  group('decideUpdate', () {
    test('below the minimum is required', () {
      expect(decideUpdate(5, const UpdatePolicy(minSupportedBuild: 6, latestBuild: 7)), UpdateNeed.required);
    });
    test('supported but behind the latest is optional', () {
      expect(decideUpdate(5, const UpdatePolicy(minSupportedBuild: 5, latestBuild: 7)), UpdateNeed.optional);
    });
    test('latest, unknown policy or unknown build is none', () {
      expect(decideUpdate(7, const UpdatePolicy(minSupportedBuild: 5, latestBuild: 7)), UpdateNeed.none);
      expect(decideUpdate(5, const UpdatePolicy()), UpdateNeed.none);
      expect(decideUpdate(null, const UpdatePolicy(minSupportedBuild: 99)), UpdateNeed.none);
    });
    test('policy parsing tolerates strings and missing fields', () {
      final policy = UpdatePolicy.fromJson({'minSupportedBuild': '6', 'latestBuild': 8, 'storeUrl': ''});
      expect(policy.minSupportedBuild, 6);
      expect(policy.latestBuild, 8);
      expect(policy.storeUrl, isNull);
      expect(UpdatePolicy.fromJson(null).minSupportedBuild, isNull);
    });
  });

  group('redirectFor', () {
    test('an unsupported build goes to the update screen from anywhere', () {
      for (final status in SessionStatus.values) {
        expect(redirectFor(status, '/home', updateRequired: true, hasBusiness: true), updateRequiredPath);
        expect(redirectFor(status, updateRequiredPath, updateRequired: true), isNull);
      }
    });
    test('leaves the update screen once the build is supported again', () {
      expect(redirectFor(SessionStatus.signedIn, updateRequiredPath, hasBusiness: true), '/home');
      expect(redirectFor(SessionStatus.signedOut, updateRequiredPath), '/sign-in');
    });
  });

  test('426 maps to updateRequired', () {
    final failure = AppFailure.fromResponse(
      Response(
        requestOptions: RequestOptions(path: '/x'),
        statusCode: 426,
        data: problem(426, 'APP_UPDATE_REQUIRED'),
      ),
    );
    expect(failure.kind, FailureKind.updateRequired);
  });

  testWidgets('below the minimum: only the update screen, back does nothing, button starts the update', (tester) async {
    UpdateState? launched;
    final app = await pumpApp(
      tester,
      session: harnessSession(),
      selected: 'b1',
      backend: _backend(policy: {'minSupportedBuild': 6, 'latestBuild': 6}),
      overrides: [
        appBuildProvider.overrideWithValue(_installed),
        updateLauncherProvider.overrideWithValue((state, _) async => launched = state),
      ],
    );

    expect(app.location, updateRequiredPath);
    expect(find.byType(UpdateRequiredScreen), findsOneWidget);
    expect(app.backend.lastRequest('GET', appConfigPath).headers['X-App-Build'], '5');

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(app.location, updateRequiredPath);

    await tester.tap(find.byKey(const Key('update-now')));
    await tester.pump();
    expect(launched?.policy.minSupportedBuild, 6);
  });

  testWidgets('a remembered minimum blocks even when the backend cannot answer', (tester) async {
    final app = await pumpApp(
      tester,
      session: harnessSession(),
      selected: 'b1',
      prefs: {'update.minSupportedBuild': 6},
      backend: _backend(),
      overrides: [appBuildProvider.overrideWithValue(_installed)],
    );
    expect(app.location, updateRequiredPath);
  });

  testWidgets('a 426 on any request blocks the app', (tester) async {
    final app = await pumpApp(
      tester,
      session: harnessSession(),
      selected: 'b1',
      backend: _backend(),
      overrides: [appBuildProvider.overrideWithValue(_installed)],
    );
    expect(app.location, '/home');

    Object? error;
    await tester.runAsync(() async {
      try {
        await app.container.read(dioProvider).get<Object?>('/v1/old-endpoint');
      } on DioException catch (e) {
        error = e;
      }
    });
    expect(error, isA<DioException>());
    await tester.pumpAndSettle();
    expect(app.location, updateRequiredPath);
  });

  testWidgets('a newer build shows a banner on Home until Later', (tester) async {
    final app = await pumpApp(
      tester,
      session: harnessSession(),
      selected: 'b1',
      backend: _backend(policy: {'minSupportedBuild': 1, 'latestBuild': 6}),
      overrides: [appBuildProvider.overrideWithValue(_installed)],
    );
    expect(app.location, '/home');
    expect(find.text('Update available'), findsOneWidget);

    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();
    expect(find.text('Update available'), findsNothing);
    expect(app.container.read(sharedPreferencesProvider).getInt('update.dismissedLatestBuild'), 6);
  });

  testWidgets('a build without a known number never asks or blocks', (tester) async {
    final app = await pumpApp(
      tester,
      session: harnessSession(),
      selected: 'b1',
      prefs: {'update.minSupportedBuild': 99},
      backend: _backend(policy: {'minSupportedBuild': 99}),
    );
    expect(app.location, '/home');
    expect(app.backend.requests.where((r) => r.path == appConfigPath), isEmpty);
  });
}
