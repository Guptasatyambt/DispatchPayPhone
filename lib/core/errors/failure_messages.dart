import '../l10n/l10n.dart';
import 'app_failure.dart';

/// The localized sentence shown to the user for [failure]. Specific backend
/// codes win; otherwise the failure kind decides.
String failureMessage(AppLocalizations l10n, AppFailure failure) {
  final byCode = switch (failure.code) {
    ErrorCodes.membershipSuspended => l10n.errorMembershipSuspended,
    ErrorCodes.accessDenied => l10n.errorAccessDenied,
    ErrorCodes.businessNotSelected => l10n.errorBusinessNotSelected,
    ErrorCodes.versionConflict => l10n.errorVersionConflict,
    ErrorCodes.idempotencyKeyReused => l10n.errorIdempotencyKeyReused,
    ErrorCodes.alreadyMember => l10n.errorAlreadyMember,
    ErrorCodes.invitationAlreadyUsed => l10n.errorInvitationAlreadyUsed,
    ErrorCodes.invitationSuperseded => l10n.errorInvitationSuperseded,
    ErrorCodes.invitationExpired => l10n.errorInvitationExpired,
    ErrorCodes.fileNotUploaded => l10n.errorFileNotUploaded,
    ErrorCodes.productInactive => l10n.errorProductInactive,
    ErrorCodes.insufficientStock => l10n.errorInsufficientStock,
    ErrorCodes.openingStockExists => l10n.errorOpeningStockExists,
    ErrorCodes.invalidOrderState => l10n.errorInvalidOrderState,
    ErrorCodes.quantityExceedsRemaining => l10n.errorQuantityExceedsRemaining,
    ErrorCodes.creditLimitExceeded => l10n.errorCreditLimitExceeded,
    ErrorCodes.invalidDispatchState => l10n.errorInvalidDispatchState,
    ErrorCodes.reversalWindowClosed => l10n.errorReversalWindowClosed,
    ErrorCodes.invalidReturnState => l10n.errorInvalidReturnState,
    ErrorCodes.invalidApprovalState => l10n.errorInvalidApprovalState,
    ErrorCodes.overAdjustment => l10n.errorOverAdjustment,
    ErrorCodes.duplicatePaymentReference => l10n.errorDuplicatePaymentReference,
    ErrorCodes.proofLimitReached => l10n.errorProofLimitReached,
    ErrorCodes.invalidClaimState => l10n.errorInvalidClaimState,
    ErrorCodes.invalidPaymentState => l10n.errorInvalidPaymentState,
    ErrorCodes.overAllocation => l10n.errorOverAllocation,
    ErrorCodes.invalidAllocationState => l10n.errorInvalidAllocationState,
    ErrorCodes.invalidVoiceState => l10n.errorInvalidVoiceState,
    ErrorCodes.invalidChequeState => l10n.errorInvalidChequeState,
    ErrorCodes.duplicateCheque => l10n.errorDuplicateCheque,
    ErrorCodes.duplicateBankReference => l10n.errorDuplicateBankReference,
    ErrorCodes.duplicateBankAccount => l10n.errorDuplicateBankAccount,
    ErrorCodes.invalidCreditState => l10n.errorInvalidCreditState,
    ErrorCodes.invalidOtp => l10n.errorInvalidOtp,
    ErrorCodes.profileIncomplete => l10n.errorProfileIncomplete,
    ErrorCodes.otpExpired => l10n.signInCodeExpired,
    ErrorCodes.invalidMobile => l10n.profileMobileInvalid,
    ErrorCodes.invalidEmail => l10n.signInEmailInvalid,
    _ => null,
  };
  if (byCode != null) return byCode;

  return switch (failure.kind) {
    FailureKind.network => l10n.errorNetwork,
    FailureKind.timeout => l10n.errorTimeout,
    FailureKind.unauthenticated => l10n.errorSessionExpired,
    FailureKind.forbidden => l10n.errorAccessDenied,
    FailureKind.notFound => l10n.errorNotFound,
    FailureKind.conflict => l10n.errorConflict,
    FailureKind.validation => l10n.errorValidation,
    FailureKind.rateLimited =>
      failure.retryAfter == null ? l10n.errorRateLimitedNoTime : l10n.errorRateLimited(failure.retryAfter!.inSeconds),
    FailureKind.updateRequired => l10n.errorUpdateRequired,
    FailureKind.server => l10n.errorServer,
    FailureKind.cancelled || FailureKind.unexpected => l10n.errorUnexpected,
  };
}
