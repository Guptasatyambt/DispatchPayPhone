import 'package:dispatchpay/core/config/app_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppConfig.validate', () {
    test('accepts dev with http to the emulator host', () {
      final config = AppConfig.validate(flavor: 'dev', appEnv: 'dev', apiBaseUrl: 'http://10.0.2.2:8080');
      expect(config.environment, AppEnvironment.dev);
      expect(config.apiBaseUrl.toString(), 'http://10.0.2.2:8080');
    });

    test('accepts prod with https and drops a trailing slash', () {
      final config = AppConfig.validate(flavor: 'prod', appEnv: 'prod', apiBaseUrl: 'https://api.example.com/');
      expect(config.environment, AppEnvironment.prod);
      expect(config.apiBaseUrl.toString(), 'https://api.example.com');
    });

    test('refuses a config that does not match the flavor', () {
      expect(
        () => AppConfig.validate(flavor: 'prod', appEnv: 'dev', apiBaseUrl: 'http://10.0.2.2:8080'),
        throwsA(isA<AppConfigException>()),
      );
      expect(
        () => AppConfig.validate(flavor: null, appEnv: 'dev', apiBaseUrl: 'http://10.0.2.2:8080'),
        throwsA(isA<AppConfigException>()),
      );
    });

    test('refuses a missing or unknown environment', () {
      for (final env in ['', 'production', 'DEV']) {
        expect(
          () => AppConfig.validate(flavor: 'dev', appEnv: env, apiBaseUrl: 'http://10.0.2.2:8080'),
          throwsA(isA<AppConfigException>()),
          reason: env,
        );
      }
    });

    test('refuses http outside dev', () {
      expect(
        () => AppConfig.validate(flavor: 'staging', appEnv: 'staging', apiBaseUrl: 'http://api.example.com'),
        throwsA(isA<AppConfigException>()),
      );
    });

    test('refuses placeholder, relative and path URLs', () {
      for (final url in ['https://api.dispatchpay.invalid', '', 'api.example.com', 'https://api.example.com/v1']) {
        expect(
          () => AppConfig.validate(flavor: 'prod', appEnv: 'prod', apiBaseUrl: url),
          throwsA(isA<AppConfigException>()),
          reason: url,
        );
      }
    });
  });
}
