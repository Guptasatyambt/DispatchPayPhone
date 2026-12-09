import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'generated/app_localizations.dart';

export 'generated/app_localizations.dart';

extension AppLocalizationsContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Language choices offered in Settings. `null` follows the phone's language
/// (Hindi when the phone is in Hindi, otherwise English).
enum AppLanguage {
  english(Locale('en')),
  hindi(Locale('hi'));

  const AppLanguage(this.locale);

  final Locale locale;

  static AppLanguage? fromCode(String? code) {
    for (final language in values) {
      if (language.locale.languageCode == code) return language;
    }
    return null;
  }
}

/// Device-level preference, kept across sign-outs (it is not business data).
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('Overridden in main() with the loaded instance.'),
);

class LanguageController extends Notifier<AppLanguage?> {
  static const _key = 'app.language';

  @override
  AppLanguage? build() => AppLanguage.fromCode(ref.read(sharedPreferencesProvider).getString(_key));

  Future<void> select(AppLanguage? language) async {
    state = language;
    final prefs = ref.read(sharedPreferencesProvider);
    if (language == null) {
      await prefs.remove(_key);
    } else {
      await prefs.setString(_key, language.locale.languageCode);
    }
  }
}

final languageProvider = NotifierProvider<LanguageController, AppLanguage?>(LanguageController.new);
