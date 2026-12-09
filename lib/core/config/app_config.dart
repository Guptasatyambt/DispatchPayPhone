import 'package:flutter/services.dart' show appFlavor;

/// The environments the app can be built for. Each is a separate Android
/// flavor (own application id and storage) with its own config file in
/// `config/<name>.json`, passed with `--dart-define-from-file`.
enum AppEnvironment {
  dev,
  staging,
  prod;

  static AppEnvironment? tryParse(String? value) {
    for (final env in values) {
      if (env.name == value) return env;
    }
    return null;
  }
}

/// Thrown when the build's configuration is missing or inconsistent. The app
/// refuses to start rather than talk to the wrong backend.
class AppConfigException implements Exception {
  AppConfigException(this.message);

  final String message;

  @override
  String toString() => 'AppConfigException: $message';
}

class AppConfig {
  const AppConfig._({required this.environment, required this.apiBaseUrl});

  final AppEnvironment environment;
  final Uri apiBaseUrl;

  bool get isDev => environment == AppEnvironment.dev;

  /// Reads the compile-time config and checks it against the Android flavor.
  static AppConfig fromEnvironment() => validate(
    flavor: appFlavor,
    appEnv: const String.fromEnvironment('APP_ENV'),
    apiBaseUrl: const String.fromEnvironment('API_BASE_URL'),
  );

  static bool isLoopbackHost(String host) => host == 'localhost' || host == '127.0.0.1';

  /// Pure validation, separated for tests.
  ///
  /// Guarantees that dev, staging and prod cannot be mixed up: the config file
  /// must name the same environment as the installed flavor, non-dev builds
  /// must use HTTPS, and placeholder hosts (`.invalid`) are refused.
  ///
  /// One exception: any build may use plain http to `localhost` (a backend on
  /// the laptop, reached over USB with `adb reverse`). That traffic never
  /// leaves the phone, so it is safe; a real server always needs https.
  static AppConfig validate({required String? flavor, required String appEnv, required String apiBaseUrl}) {
    final environment = AppEnvironment.tryParse(appEnv);
    if (environment == null) {
      throw AppConfigException(
        'APP_ENV is "${appEnv.isEmpty ? '<missing>' : appEnv}". '
        'Run with --dart-define-from-file=config/<dev|staging|prod>.json.',
      );
    }
    if (flavor != environment.name) {
      throw AppConfigException(
        'Config is for "${environment.name}" but the app was built as flavor '
        '"${flavor ?? '<none>'}". Use --flavor ${environment.name} with config/${environment.name}.json.',
      );
    }

    final uri = Uri.tryParse(apiBaseUrl);
    if (apiBaseUrl.isEmpty || uri == null || !uri.hasScheme || uri.host.isEmpty) {
      throw AppConfigException('API_BASE_URL "$apiBaseUrl" is not an absolute URL.');
    }
    if (uri.host.endsWith('.invalid')) {
      throw AppConfigException(
        'API_BASE_URL for ${environment.name} is still a placeholder ($apiBaseUrl). '
        'Set the real backend URL in config/${environment.name}.json.',
      );
    }
    if (environment != AppEnvironment.dev && uri.scheme != 'https' && !isLoopbackHost(uri.host)) {
      throw AppConfigException('${environment.name} must use https, got ${uri.scheme}.');
    }
    if (uri.path.isNotEmpty && uri.path != '/') {
      throw AppConfigException(
        'API_BASE_URL must be the server root without a path (the API paths include /v1), got "${uri.path}".',
      );
    }

    return AppConfig._(
      environment: environment,
      apiBaseUrl: uri.replace(path: ''),
    );
  }
}
