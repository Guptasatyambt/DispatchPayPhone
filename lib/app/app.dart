import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/api/api_client.dart';
import '../core/config/app_config.dart';
import '../core/l10n/l10n.dart';
import '../core/ui/theme.dart';
import '../core/update/app_update.dart';
import 'router.dart';

class DispatchPayApp extends ConsumerWidget {
  const DispatchPayApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider);
    final language = ref.watch(languageProvider);

    final app = MaterialApp.router(
      onGenerateTitle: (context) => context.l10n.appTitle,
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) => AppUpdateWatcher(child: child ?? const SizedBox.shrink()),
      locale: language?.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // Phone in Hindi → Hindi; any other language → English.
      localeResolutionCallback: (device, supported) =>
          device?.languageCode == 'hi' ? const Locale('hi') : const Locale('en'),
    );

    if (config.environment == AppEnvironment.prod) return app;
    // Corner banner on every non-prod build so testers never confuse environments.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Banner(
        message: config.environment.name.toUpperCase(),
        // Bottom corner: the top one covers the status bar (battery, network).
        location: BannerLocation.bottomStart,
        color: config.isDev ? Colors.deepOrange : Colors.indigo,
        child: app,
      ),
    );
  }
}
