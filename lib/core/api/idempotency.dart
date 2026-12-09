import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:uuid/uuid.dart';

/// The `Idempotency-Key` for one user action (one form, one confirm button).
///
/// - Retrying the same content reuses the key, so a lost response followed by
///   a retry is replayed by the backend instead of creating a second record.
/// - Changing the content gets a fresh key, so the backend never answers
///   `409 IDEMPOTENCY_KEY_REUSED` for an honest edit.
///
/// Keep one instance per screen or draft. Persist [toJson] with a draft so the
/// key survives the app being killed between "send" and "response".
class CommandKey {
  CommandKey({Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  CommandKey._restored(this._key, this._fingerprint, this._uuid);

  factory CommandKey.fromJson(Map<String, Object?> json, {Uuid? uuid}) =>
      CommandKey._restored(json['key'] as String?, json['fingerprint'] as String?, uuid ?? const Uuid());

  final Uuid _uuid;
  String? _key;
  String? _fingerprint;

  /// The key to send with [payload] (the request body plus anything else that
  /// identifies the action, such as the resource id).
  String keyFor(Object? payload) {
    final fingerprint = sha256.convert(utf8.encode(jsonEncode(payload))).toString();
    if (_key == null || fingerprint != _fingerprint) {
      _key = _uuid.v4();
      _fingerprint = fingerprint;
    }
    return _key!;
  }

  /// After a definite outcome (success, or a refusal the user must act on),
  /// the next submission is a new action.
  void reset() {
    _key = null;
    _fingerprint = null;
  }

  Map<String, Object?> toJson() => {'key': _key, 'fingerprint': _fingerprint};
}
