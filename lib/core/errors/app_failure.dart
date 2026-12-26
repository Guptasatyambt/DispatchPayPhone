import 'dart:io';

import 'package:dio/dio.dart';

/// What went wrong, at the level the UI reacts to.
enum FailureKind {
  /// No connection, DNS failure, refused connection.
  network,

  /// The server did not answer in time. The request may still have run, so
  /// commands are retried only with the same idempotency key.
  timeout,

  /// 401: no valid session. The app returns to sign-in.
  unauthenticated,

  /// 403: `ACCESS_DENIED` or `MEMBERSHIP_SUSPENDED` (see [AppFailure.code]).
  forbidden,

  /// 404: missing, or belongs to another tenant (the backend does not say which).
  notFound,

  /// 409/410: version, state or business-rule conflict (see [AppFailure.code]).
  conflict,

  /// 422: invalid input; field problems are in [AppFailure.fieldErrors].
  validation,

  /// 429: rate limited; wait [AppFailure.retryAfter].
  rateLimited,

  /// 426: this app build is no longer supported; the app shows the update screen.
  updateRequired,

  /// 5xx.
  server,

  /// The request was cancelled by the app.
  cancelled,

  /// Anything else, including bugs.
  unexpected,
}

/// Stable backend error codes the app branches on. Messages are never parsed.
abstract final class ErrorCodes {
  static const unauthenticated = 'UNAUTHENTICATED';
  static const accessDenied = 'ACCESS_DENIED';
  static const membershipSuspended = 'MEMBERSHIP_SUSPENDED';
  static const notFound = 'NOT_FOUND';
  static const validationFailed = 'VALIDATION_FAILED';
  static const businessNotSelected = 'BUSINESS_NOT_SELECTED';
  static const conflict = 'CONFLICT';
  static const versionConflict = 'VERSION_CONFLICT';
  static const resyncRequired = 'RESYNC_REQUIRED';
  static const dependencyFailed = 'DEPENDENCY_FAILED';
  static const idempotencyKeyReused = 'IDEMPOTENCY_KEY_REUSED';
  static const idempotencyKeyRequired = 'IDEMPOTENCY_KEY_REQUIRED';
  static const alreadyMember = 'ALREADY_MEMBER';
  static const invitationAlreadyUsed = 'INVITATION_ALREADY_USED';
  static const invitationSuperseded = 'INVITATION_SUPERSEDED';
  static const invitationExpired = 'INVITATION_EXPIRED';
  static const fileNotUploaded = 'FILE_NOT_UPLOADED';
  static const productInactive = 'PRODUCT_INACTIVE';
  static const insufficientStock = 'INSUFFICIENT_STOCK';
  static const openingStockExists = 'OPENING_STOCK_EXISTS';
  static const invalidOrderState = 'INVALID_ORDER_STATE';
  static const quantityExceedsRemaining = 'QUANTITY_EXCEEDS_REMAINING';
  static const creditLimitExceeded = 'CREDIT_LIMIT_EXCEEDED';
  static const invalidDispatchState = 'INVALID_DISPATCH_STATE';
  static const reversalWindowClosed = 'REVERSAL_WINDOW_CLOSED';
  static const invalidReturnState = 'INVALID_RETURN_STATE';
  static const invalidApprovalState = 'INVALID_APPROVAL_STATE';
  static const overAdjustment = 'OVER_ADJUSTMENT';
  static const duplicatePaymentReference = 'DUPLICATE_PAYMENT_REFERENCE';
  static const proofLimitReached = 'PROOF_LIMIT_REACHED';
  static const invalidClaimState = 'INVALID_CLAIM_STATE';
  static const invalidPaymentState = 'INVALID_PAYMENT_STATE';
  static const overAllocation = 'OVER_ALLOCATION';
  static const invalidAllocationState = 'INVALID_ALLOCATION_STATE';
  static const invalidVoiceState = 'INVALID_VOICE_STATE';
  static const invalidChequeState = 'INVALID_CHEQUE_STATE';
  static const duplicateCheque = 'DUPLICATE_CHEQUE';
  static const duplicateBankReference = 'DUPLICATE_BANK_REFERENCE';
  static const duplicateBankAccount = 'DUPLICATE_BANK_ACCOUNT';
  static const invalidCreditState = 'INVALID_CREDIT_STATE';
  static const tooManyRequests = 'TOO_MANY_REQUESTS';
  static const invalidOtp = 'INVALID_OTP';
  static const profileIncomplete = 'PROFILE_INCOMPLETE';
  static const appUpdateRequired = 'APP_UPDATE_REQUIRED';

  // Raised by the app itself, never by the backend.
  static const otpExpired = 'APP_OTP_EXPIRED';
  static const invalidMobile = 'APP_INVALID_MOBILE';
  static const invalidEmail = 'APP_INVALID_EMAIL';
}

/// One field problem from the backend's `errors[]`.
class FieldError {
  const FieldError({required this.field, required this.message});

  final String field;
  final String message;

  @override
  String toString() => '$field: $message';
}

/// Every failure the app shows or reacts to, built from the backend's
/// RFC 9457 `application/problem+json` body when there is one:
/// `{code, detail, status, correlationId, errors: [{field, message}]}`.
class AppFailure implements Exception {
  const AppFailure({
    required this.kind,
    this.code,
    this.status,
    this.detail,
    this.correlationId,
    this.fieldErrors = const [],
    this.retryAfter,
    this.cause,
  });

  final FailureKind kind;

  /// Backend error code, e.g. `VERSION_CONFLICT`; null for transport failures.
  final String? code;
  final int? status;

  /// Backend's English explanation. For logs and developers; the UI shows a
  /// localized message chosen from [code] instead.
  final String? detail;

  /// Quote this to support: the backend logs every request under it.
  final String? correlationId;
  final List<FieldError> fieldErrors;
  final Duration? retryAfter;
  final Object? cause;

  /// Backend messages per field, for showing next to form inputs.
  Map<String, String> get fieldMessages => {for (final e in fieldErrors) e.field: e.message};

  bool hasCode(String value) => code == value;

  /// Converts anything thrown by an API call into an [AppFailure].
  static AppFailure from(Object error, [StackTrace? stackTrace]) => switch (error) {
    final AppFailure failure => failure,
    final DioException e => _fromDio(e),
    final SocketException e => AppFailure(kind: FailureKind.network, cause: e),
    _ => AppFailure(kind: FailureKind.unexpected, cause: error),
  };

  static AppFailure _fromDio(DioException e) {
    final carried = e.error;
    if (carried is AppFailure) return carried;

    final correlationId =
        e.response?.headers.value('x-correlation-id') ?? e.requestOptions.headers['X-Correlation-Id'] as String?;

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return AppFailure(kind: FailureKind.timeout, correlationId: correlationId, cause: e);
      case DioExceptionType.connectionError:
      case DioExceptionType.badCertificate:
        return AppFailure(kind: FailureKind.network, correlationId: correlationId, cause: e);
      case DioExceptionType.cancel:
        return AppFailure(kind: FailureKind.cancelled, correlationId: correlationId, cause: e);
      case DioExceptionType.unknown:
        return AppFailure(
          kind: carried is SocketException || carried is HttpException ? FailureKind.network : FailureKind.unexpected,
          correlationId: correlationId,
          cause: carried ?? e,
        );
      case DioExceptionType.badResponse:
        return fromResponse(e.response!, cause: e, fallbackCorrelationId: correlationId);
    }
  }

  /// Builds a failure from an error response (status ≥ 400).
  static AppFailure fromResponse(Response<Object?> response, {Object? cause, String? fallbackCorrelationId}) {
    final status = response.statusCode ?? 0;
    final body = response.data;
    final problem = body is Map ? body : const <Object?, Object?>{};

    final code = problem['code'] is String ? problem['code']! as String : null;
    final detail = problem['detail'] is String ? problem['detail']! as String : null;
    final correlationId =
        (problem['correlationId'] is String ? problem['correlationId']! as String : null) ??
        response.headers.value('x-correlation-id') ??
        fallbackCorrelationId;
    final rawErrors = problem['errors'];
    final fieldErrors = <FieldError>[
      if (rawErrors is List)
        for (final item in rawErrors)
          if (item is Map && item['field'] is String)
            FieldError(field: item['field']! as String, message: '${item['message'] ?? ''}'),
    ];

    final kind = switch (status) {
      401 => FailureKind.unauthenticated,
      403 => FailureKind.forbidden,
      404 => FailureKind.notFound,
      409 || 410 => FailureKind.conflict,
      400 || 422 => FailureKind.validation,
      426 => FailureKind.updateRequired,
      429 => FailureKind.rateLimited,
      >= 500 => FailureKind.server,
      _ => FailureKind.unexpected,
    };

    final retryAfterSeconds = int.tryParse(response.headers.value('retry-after') ?? '');

    return AppFailure(
      kind: kind,
      code: code,
      status: status,
      detail: detail,
      correlationId: correlationId,
      fieldErrors: fieldErrors,
      retryAfter: retryAfterSeconds == null ? null : Duration(seconds: retryAfterSeconds),
      cause: cause,
    );
  }

  /// First 8 characters of the correlation id: short enough to read out on a call.
  String? get shortReference => correlationId?.substring(0, correlationId!.length.clamp(0, 8));

  @override
  String toString() =>
      'AppFailure(${kind.name}, code: $code, status: $status, '
      'correlationId: $correlationId, detail: $detail${fieldErrors.isEmpty ? '' : ', fields: $fieldErrors'})';
}
