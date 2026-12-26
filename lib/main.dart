import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'core/api/api_client.dart';
import 'core/auth/session_controller.dart';
import 'core/config/app_config.dart';
import 'core/db/app_database.dart';
import 'core/l10n/l10n.dart';
import 'core/update/app_update.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final AppConfig config;
  try {
    config = AppConfig.fromEnvironment();
  } on AppConfigException catch (e) {
    runApp(ConfigErrorApp(message: e.message));
    return;
  }

  final prefs = await SharedPreferences.getInstance();
  final package = await PackageInfo.fromPlatform();

  runApp(
    ProviderScope(
      overrides: [
        appConfigProvider.overrideWithValue(config),
        sharedPreferencesProvider.overrideWithValue(prefs),
        appBuildProvider.overrideWithValue(
          AppBuild(buildNumber: int.tryParse(package.buildNumber), packageName: package.packageName),
        ),
        // What must disappear when a session ends, before sign-in shows. The
        // selected business follows the session by itself (and is remembered
        // per user, so it is not wiped).
        sessionEndHooksProvider.overrideWith((ref) => [databaseWipeHook(ref)]),
      ],
      child: const DispatchPayApp(),
    ),
  );
}

/// Shown instead of the app when the build configuration is wrong. Not
/// localized: it is for developers, and appears before localization loads.
class ConfigErrorApp extends StatelessWidget {
  const ConfigErrorApp({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  // l10n-ignore
                  'Configuration error',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Text(message),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
