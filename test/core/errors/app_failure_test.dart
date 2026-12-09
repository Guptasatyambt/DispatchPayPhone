import 'package:dio/dio.dart';
import 'package:dispatchpay/core/errors/app_failure.dart';
import 'package:dispatchpay/core/errors/failure_messages.dart';
import 'package:dispatchpay/core/l10n/l10n.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_adapter.dart';

Future<AppFailure> _failureFor(FakeResponse response) async {
  final dio = Dio(BaseOptions(baseUrl: 'http://test'))..httpClientAdapter = FakeAdapter((_) async => response);
  try {
    await dio.get<Object?>('/v1/anything');
  } on Object catch (e) {
    return AppFailure.from(e);
  }
  fail('expected an error');
}

void main() {
  group('AppFailure from real backend problem bodies', () {
    test('422 validation with field errors', () async {
      final f = await _failureFor(
        FakeResponse(
          422,
          problem(
            422,
            'VALIDATION_FAILED',
            correlationId: 'ee13fb8f-8b20',
            errors: [
              {'field': 'name', 'message': 'must not be blank'},
            ],
          ),
        ),
      );
      expect(f.kind, FailureKind.validation);
      expect(f.code, 'VALIDATION_FAILED');
      expect(f.fieldMessages, {'name': 'must not be blank'});
      expect(f.correlationId, 'ee13fb8f-8b20');
      expect(f.shortReference, 'ee13fb8f');
    });

    test('status maps to kind', () async {
      expect((await _failureFor(FakeResponse(401, problem(401, 'UNAUTHENTICATED')))).kind, FailureKind.unauthenticated);
      expect((await _failureFor(FakeResponse(403, problem(403, 'MEMBERSHIP_SUSPENDED')))).kind, FailureKind.forbidden);
      expect((await _failureFor(FakeResponse(404, problem(404, 'NOT_FOUND')))).kind, FailureKind.notFound);
      expect((await _failureFor(FakeResponse(409, problem(409, 'VERSION_CONFLICT')))).kind, FailureKind.conflict);
      expect((await _failureFor(FakeResponse(410, problem(410, 'INVITATION_EXPIRED')))).kind, FailureKind.conflict);
      expect((await _failureFor(const FakeResponse(503, null))).kind, FailureKind.server);
    });

    test('429 carries Retry-After', () async {
      final f = await _failureFor(FakeResponse(429, problem(429, 'RATE_LIMITED'), {'retry-after': '27'}));
      expect(f.kind, FailureKind.rateLimited);
      expect(f.retryAfter, const Duration(seconds: 27));
    });

    test('connection errors are network failures', () async {
      final dio = Dio(BaseOptions(baseUrl: 'http://test'))
        ..httpClientAdapter = FakeAdapter(
          (o) async => throw DioException.connectionError(requestOptions: o, reason: 'down'),
        );
      final error = await dio.get<Object?>('/x').then<Object?>((_) => null, onError: (Object e) => e);
      expect(AppFailure.from(error!).kind, FailureKind.network);
    });
  });

  group('localized messages', () {
    test('a specific code wins over the kind, in English and Hindi', () async {
      final en = await AppLocalizations.delegate.load(const Locale('en'));
      final hi = await AppLocalizations.delegate.load(const Locale('hi'));
      const failure = AppFailure(kind: FailureKind.conflict, code: ErrorCodes.insufficientStock);
      expect(failureMessage(en, failure), 'Not enough stock in this godown.');
      expect(failureMessage(hi, failure), 'इस गोदाम में पर्याप्त स्टॉक नहीं है।');
    });

    test('unknown codes fall back to the kind', () async {
      final en = await AppLocalizations.delegate.load(const Locale('en'));
      expect(failureMessage(en, const AppFailure(kind: FailureKind.conflict, code: 'SOMETHING_NEW')), en.errorConflict);
      expect(
        failureMessage(en, const AppFailure(kind: FailureKind.rateLimited, retryAfter: Duration(seconds: 30))),
        'Too many attempts. Try again in 30 seconds.',
      );
    });
  });
}
