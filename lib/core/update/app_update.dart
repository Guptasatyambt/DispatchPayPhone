import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:url_launcher/url_launcher.dart';

import '../api/api_client.dart';
import '../l10n/l10n.dart';

/// Public endpoint with the update policy (see the backend asks in milestone 24).
const appConfigPath = '/v1/app/config';

/// Header carrying the installed build number (Android versionCode) on every request.
const appBuildHeader = 'X-App-Build';
const appPlatformHeader = 'X-App-Platform';

/// The installed app: its build number (the `+N` of `version:` in pubspec,
/// Android's versionCode) and package name.
class AppBuild {
  const AppBuild({this.buildNumber, this.packageName});

  /// Null when unknown (tests, or a broken build): such a build is never
  /// blocked and never asks the backend.
  final int? buildNumber;
  final String? packageName;
}

/// Overridden in main() with the values from the installed package.
final appBuildProvider = Provider<AppBuild>((_) => const AppBuild());

enum UpdateNeed {
  /// Up to date, or the policy is unknown.
  none,

  /// A newer build exists; the app keeps working (dismissible banner).
  optional,

  /// This build is no longer supported; the app shows only the update screen.
  required,
}

/// What the backend says about builds. Both numbers are build numbers.
class UpdatePolicy {
  const UpdatePolicy({this.minSupportedBuild, this.latestBuild, this.storeUrl});

  final int? minSupportedBuild;
  final int? latestBuild;

  /// Where to update, for installs the Play in-app update cannot reach.
  final String? storeUrl;

  static UpdatePolicy fromJson(Object? json) {
    final map = json is Map ? json : const <Object?, Object?>{};
    int? number(Object? v) => v is int ? v : (v is num ? v.toInt() : int.tryParse('${v ?? ''}'));
    final url = map['storeUrl'];
    return UpdatePolicy(
      minSupportedBuild: number(map['minSupportedBuild']),
      latestBuild: number(map['latestBuild']),
      storeUrl: url is String && url.isNotEmpty ? url : null,
    );
  }
}

/// Pure decision, separated for tests.
UpdateNeed decideUpdate(int? current, UpdatePolicy policy) {
  if (current == null) return UpdateNeed.none;
  final min = policy.minSupportedBuild;
  if (min != null && current < min) return UpdateNeed.required;
  final latest = policy.latestBuild;
  if (latest != null && current < latest) return UpdateNeed.optional;
  return UpdateNeed.none;
}

class UpdateState {
  const UpdateState({this.need = UpdateNeed.none, this.policy = const UpdatePolicy(), this.optionalDismissed = false});

  final UpdateNeed need;
  final UpdatePolicy policy;

  /// The user chose "Later" for this latest build.
  final bool optionalDismissed;

  bool get showOptionalBanner => need == UpdateNeed.optional && !optionalDismissed;
}

/// Keeps the update policy, remembered across launches so a blocked build
/// stays blocked when it starts without network.
class AppUpdateController extends Notifier<UpdateState> {
  static const _minKey = 'update.minSupportedBuild';
  static const _latestKey = 'update.latestBuild';
  static const _storeKey = 'update.storeUrl';
  static const _dismissedKey = 'update.dismissedLatestBuild';

  int? get _current => ref.read(appBuildProvider).buildNumber;

  @override
  UpdateState build() {
    final prefs = ref.read(sharedPreferencesProvider);
    final policy = UpdatePolicy(
      minSupportedBuild: prefs.getInt(_minKey),
      latestBuild: prefs.getInt(_latestKey),
      storeUrl: prefs.getString(_storeKey),
    );
    return _stateFor(policy);
  }

  UpdateState _stateFor(UpdatePolicy policy) {
    final dismissed = ref.read(sharedPreferencesProvider).getInt(_dismissedKey);
    return UpdateState(
      need: decideUpdate(_current, policy),
      policy: policy,
      optionalDismissed: dismissed != null && dismissed == policy.latestBuild,
    );
  }

  /// Asks the backend for the policy. Keeps the remembered one when the
  /// backend cannot answer (offline, or an older backend without the endpoint).
  Future<void> check() async {
    if (_current == null) return;
    try {
      final response = await ref.read(dioProvider).get<Object?>(appConfigPath);
      await _remember(UpdatePolicy.fromJson(response.data));
    } on DioException {
      // Unknown policy: nothing changes.
    }
  }

  Future<void> _remember(UpdatePolicy policy) async {
    final prefs = ref.read(sharedPreferencesProvider);
    Future<void> put(String key, int? value) => value == null ? prefs.remove(key) : prefs.setInt(key, value);
    await put(_minKey, policy.minSupportedBuild);
    await put(_latestKey, policy.latestBuild);
    if (policy.storeUrl == null) {
      await prefs.remove(_storeKey);
    } else {
      await prefs.setString(_storeKey, policy.storeUrl!);
    }
    state = _stateFor(policy);
  }

  /// The backend refused a request with `426 APP_UPDATE_REQUIRED`: this build
  /// is below its minimum even if the policy has not been fetched yet.
  void markRequired() {
    if (_current == null || state.need == UpdateNeed.required) return;
    final known = state.policy.minSupportedBuild;
    final policy = UpdatePolicy(
      minSupportedBuild: known != null && known > _current! ? known : _current! + 1,
      latestBuild: state.policy.latestBuild,
      storeUrl: state.policy.storeUrl,
    );
    unawaited(_remember(policy));
    state = _stateFor(policy);
  }

  /// "Later" on the optional banner; it comes back for the next newer build.
  Future<void> dismissOptional() async {
    final latest = state.policy.latestBuild;
    if (latest == null) return;
    await ref.read(sharedPreferencesProvider).setInt(_dismissedKey, latest);
    state = _stateFor(state.policy);
  }
}

final appUpdateProvider = NotifierProvider<AppUpdateController, UpdateState>(AppUpdateController.new);

/// Whether the app must show only the update screen.
final updateRequiredProvider = Provider<bool>((ref) => ref.watch(appUpdateProvider).need == UpdateNeed.required);

/// Starts the update: Google Play's in-app immediate update when Play
/// installed the app, otherwise the store page (or the backend's URL).
typedef UpdateLauncher = Future<void> Function(UpdateState state, AppBuild build);

final updateLauncherProvider = Provider<UpdateLauncher>((_) => launchUpdate);

Future<void> launchUpdate(UpdateState state, AppBuild build) async {
  try {
    final info = await InAppUpdate.checkForUpdate();
    if (info.updateAvailability == UpdateAvailability.updateAvailable && info.immediateUpdateAllowed) {
      await InAppUpdate.performImmediateUpdate();
      return;
    }
  } on Object {
    // Not installed from Play, or Play is unavailable: fall back to the link.
  }
  final url =
      state.policy.storeUrl ??
      (build.packageName == null ? null : 'https://play.google.com/store/apps/details?id=${build.packageName}');
  if (url == null) return;
  await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
}

/// Checks the policy at start and whenever the app returns to the foreground.
class AppUpdateWatcher extends ConsumerStatefulWidget {
  const AppUpdateWatcher({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<AppUpdateWatcher> createState() => _AppUpdateWatcherState();
}

class _AppUpdateWatcherState extends ConsumerState<AppUpdateWatcher> {
  AppLifecycleListener? _lifecycle;

  void _check() => unawaited(ref.read(appUpdateProvider.notifier).check());

  @override
  void initState() {
    super.initState();
    if (ref.read(appBuildProvider).buildNumber == null) return;
    _lifecycle = AppLifecycleListener(onResume: _check);
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  @override
  void dispose() {
    _lifecycle?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
