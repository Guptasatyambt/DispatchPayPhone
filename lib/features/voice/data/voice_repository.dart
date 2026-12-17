import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/generated/clients/m11_voice_commands_client.dart';
import '../../../core/api/generated/models/clarification_answer.dart';
import '../../../core/api/generated/models/clarify_request.dart';
import '../../../core/api/generated/models/submit_request.dart';
import '../../../core/api/generated/models/voice_command_view.dart';
import '../../../core/api/generated/models/voice_confirm_request.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/auth/session_controller.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/sync/offline_reader.dart';
import '../../../core/sync/sync_store.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/time/clock.dart';

/// Where a voice command is. Only `READY_TO_CONFIRM` can be confirmed; a
/// command runs nothing until the member confirms its exact revision.
abstract final class VoiceStatus {
  static const received = 'RECEIVED';
  static const needsClarification = 'NEEDS_CLARIFICATION';
  static const readyToConfirm = 'READY_TO_CONFIRM';
  static const answered = 'ANSWERED';
  static const needsSplit = 'NEEDS_SPLIT';
  static const unsupported = 'UNSUPPORTED';
  static const failed = 'FAILED';
  static const executed = 'EXECUTED';
  static const cancelled = 'CANCELLED';
  static const expired = 'EXPIRED';

  /// The backend is still reading the transcript: poll again.
  static bool working(String? s) => s == received;

  /// Nothing more can happen to the command.
  static bool isFinal(String? s) =>
      s == answered ||
      s == needsSplit ||
      s == unsupported ||
      s == failed ||
      s == executed ||
      s == cancelled ||
      s == expired;

  /// A command that has not run may still be cancelled.
  static bool cancellable(String? s) => s == received || s == needsClarification || s == readyToConfirm;
}

/// How an open item is settled: pick a proposed candidate, give a value, or
/// (restate) speak again or enter it by hand.
abstract final class OpenItemKind {
  static const pick = 'PICK';
  static const value = 'VALUE';
  static const restate = 'RESTATE';
}

/// What the transcript was typed or spoken in.
abstract final class VoiceLocale {
  static const hindi = 'hi-IN';
  static const english = 'en-IN';
}

/// The ASR version sent with a transcript typed on the keyboard (spoken ones
/// send the speech model's, see SpeechModel.asrVersion).
const typedAsrVersion = 'keyboard';

/// How long to wait before each check of a command the backend is still
/// reading: about 30 seconds in all, then the user checks again by hand.
const voicePollDelays = [
  Duration(seconds: 1),
  Duration(seconds: 2),
  Duration(seconds: 4),
  Duration(seconds: 8),
  Duration(seconds: 15),
];

/// Voice commands (backend module M11): a transcript becomes a proposal the
/// member clarifies and confirms. Submitting reuses the client operation id
/// on retry, and confirming reuses its `Idempotency-Key`, so a lost answer
/// followed by a retry never makes a second command or a second draft.
class VoiceRepository {
  VoiceRepository(this._api, {OfflineReader? offline}) : _offline = offline;

  final M11VoiceCommandsClient _api;
  final OfflineReader? _offline;

  Future<VoiceCommandView> submit({
    required String transcript,
    required String locale,
    required DateTime capturedAt,
    required CommandKey key,
    String asrVersion = typedAsrVersion,
  }) async {
    final text = transcript.trim();
    final body = SubmitRequest(
      transcript: text,
      locale: locale,
      capturedAt: capturedAt.toUtc().toIso8601String(),
      asrVersion: asrVersion,
      clientOperationId: key.keyFor(['voice', text, locale]),
    );
    final store = await _offline?.queueStore();
    if (store != null) {
      // Offline: sent when back online, then clarified and confirmed there.
      // The command has no id until the server has it.
      await store.queue(
        type: SyncCommandType.voiceCommandSubmit,
        payload: jsonOf(body.toJson())!,
        label: text.length > 60 ? '${text.substring(0, 60)}…' : text,
      );
      _offline!.queued();
      return VoiceCommandView(transcript: text, createdAt: capturedAt);
    }
    return _api.voiceCommandSubmit(body: body);
  }

  Future<VoiceCommandView> get(String id) => _api.voiceCommandGet(id: id);

  /// Answers open items of [revision]: field to candidate id (PICK) or value (VALUE).
  Future<VoiceCommandView> clarify(
    String id, {
    required int revision,
    required Map<String, String> picks,
    required Map<String, String> values,
    required CommandKey key,
  }) {
    final body = ClarifyRequest(
      revision: revision,
      answers: [
        for (final e in picks.entries) ClarificationAnswer(field: e.key, candidateId: e.value),
        for (final e in values.entries) ClarificationAnswer(field: e.key, value: e.value.trim()),
      ],
    );
    return _api.voiceCommandClarify(id: id, body: body, idempotencyKey: key.keyFor(['clarify', id, body.toJson()]));
  }

  /// Runs the proposal the member saw: [revision] and [hash] bind it.
  Future<VoiceCommandView> confirm(String id, {required int revision, required String hash, required CommandKey key}) {
    final body = VoiceConfirmRequest(revision: revision, hash: hash);
    return _api.voiceCommandConfirm(id: id, body: body, idempotencyKey: key.keyFor(['confirm', id, body.toJson()]));
  }

  Future<VoiceCommandView> cancel(String id, CommandKey key) =>
      _api.voiceCommandCancel(id: id, idempotencyKey: key.keyFor(['cancel', id]));
}

final voiceRepositoryProvider = Provider<VoiceRepository>(
  (ref) => VoiceRepository(ref.watch(apiProvider).m11VoiceCommands, offline: ref.watch(offlineReaderProvider)),
);

/// A command the user sent from this phone. The backend has no list of
/// commands, so the app remembers them to reopen later.
class VoiceRecord {
  const VoiceRecord({required this.id, required this.transcript, required this.createdAt});

  factory VoiceRecord.fromJson(Map<String, Object?> json) => VoiceRecord(
    id: json['id']! as String,
    transcript: json['transcript'] as String? ?? '',
    createdAt: DateTime.parse(json['createdAt']! as String),
  );

  final String id;
  final String transcript;
  final DateTime createdAt;

  Map<String, Object?> toJson() => {'id': id, 'transcript': transcript, 'createdAt': createdAt.toIso8601String()};
}

/// Recent commands of the selected business by the signed-in user, newest
/// first. Kept per user and business, so nobody sees another tenant's.
class VoiceHistory extends Notifier<List<VoiceRecord>> {
  static const maxEntries = 20;

  static String prefKey(String userId, String businessId) => 'voice.recent.$userId.$businessId';

  String? _key;

  @override
  List<VoiceRecord> build() {
    final userId = ref.watch(sessionControllerProvider.select((s) => s.session?.userId));
    final businessId = ref.watch(selectedBusinessProvider);
    _key = userId == null || businessId == null ? null : prefKey(userId, businessId);
    final stored = _key == null ? null : ref.read(sharedPreferencesProvider).getString(_key!);
    if (stored == null) return const [];
    try {
      return [
        for (final entry in jsonDecode(stored) as List<Object?>) VoiceRecord.fromJson(entry! as Map<String, Object?>),
      ];
    } on Object {
      return const [];
    }
  }

  Future<void> add(VoiceCommandView command) async {
    final record = VoiceRecord(
      id: command.id!,
      transcript: command.transcript ?? '',
      createdAt: command.createdAt ?? ref.read(clockProvider)(),
    );
    state = [record, ...state.where((r) => r.id != record.id)].take(maxEntries).toList();
    final key = _key;
    if (key != null) {
      await ref.read(sharedPreferencesProvider).setString(key, jsonEncode([for (final r in state) r.toJson()]));
    }
  }
}

final voiceHistoryProvider = NotifierProvider<VoiceHistory, List<VoiceRecord>>(VoiceHistory.new);
