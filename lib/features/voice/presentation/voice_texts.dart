import '../../../core/l10n/l10n.dart';
import '../../../core/ui/value_text.dart';
import '../../audit/presentation/audit_texts.dart';
import '../data/voice_repository.dart';

(String, StatusTone) voiceState(AppLocalizations l10n, String? status) => switch (status) {
  VoiceStatus.received => (l10n.voiceStatusReceived, StatusTone.info),
  VoiceStatus.needsClarification => (l10n.voiceStatusNeedsClarification, StatusTone.warning),
  VoiceStatus.readyToConfirm => (l10n.voiceStatusReady, StatusTone.info),
  VoiceStatus.answered => (l10n.voiceStatusAnswered, StatusTone.success),
  VoiceStatus.needsSplit => (l10n.voiceStatusNeedsSplit, StatusTone.warning),
  VoiceStatus.unsupported => (l10n.voiceStatusUnsupported, StatusTone.neutral),
  VoiceStatus.failed => (l10n.voiceStatusFailed, StatusTone.danger),
  VoiceStatus.executed => (l10n.voiceStatusExecuted, StatusTone.success),
  VoiceStatus.cancelled => (l10n.voiceStatusCancelled, StatusTone.neutral),
  VoiceStatus.expired => (l10n.voiceStatusExpired, StatusTone.neutral),
  _ => (status ?? '', StatusTone.neutral),
};

/// What the command does, in plain words. The backend's full list of
/// intents is not published, so unknown ones are spelled out from their name.
String intentLabel(AppLocalizations l10n, String? intent) => switch (intent) {
  'CREATE_ORDER' => l10n.voiceIntentCreateOrder, // l10n-ignore
  'CREATE_DISPATCH' => l10n.voiceIntentCreateDispatch, // l10n-ignore
  'RECORD_CASH_RECEIPT' => l10n.voiceIntentCashReceipt, // l10n-ignore
  'SUBMIT_PAYMENT_CLAIM' => l10n.voiceIntentPaymentClaim, // l10n-ignore
  'QUERY_OUTSTANDING' => l10n.voiceIntentQueryOutstanding, // l10n-ignore
  'QUERY_STOCK_BALANCE' => l10n.voiceIntentQueryStock, // l10n-ignore
  'QUERY_ORDER_STATUS' => l10n.voiceIntentQueryOrder, // l10n-ignore
  null || '' => l10n.voiceIntentUnknown,
  final i => fieldLabel(i),
};

/// What will happen when the member confirms.
String effectText(AppLocalizations l10n, String? intent) => switch (intent) {
  'CREATE_ORDER' => l10n.voiceEffectOrder, // l10n-ignore
  'CREATE_DISPATCH' => l10n.voiceEffectDispatch, // l10n-ignore
  'RECORD_CASH_RECEIPT' => l10n.voiceEffectCash, // l10n-ignore
  'SUBMIT_PAYMENT_CLAIM' => l10n.voiceEffectClaim, // l10n-ignore
  _ => l10n.voiceEffectOther(intentLabel(l10n, intent)),
};

/// Why an item is open.
String openReasonText(AppLocalizations l10n, String? reason) => switch (reason) {
  'MULTIPLE_MATCHES' => l10n.voiceReasonMultiple, // l10n-ignore
  'NOT_FOUND' => l10n.voiceReasonNotFound, // l10n-ignore
  'MISSING' => l10n.voiceReasonMissing, // l10n-ignore
  'CONFIRM_UNIT' => l10n.voiceReasonConfirmUnit, // l10n-ignore
  null || '' => '',
  final r => fieldLabel(r),
};

/// The name of a slot or field ("customer", "items[0].quantity" …).
String slotLabel(String field) => fieldLabel(field.replaceAll(RegExp(r'\[\d+\]'), ''));
