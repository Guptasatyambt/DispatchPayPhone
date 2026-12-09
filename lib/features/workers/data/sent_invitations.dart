import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/invitation_created_response.dart';
import '../../../core/auth/session_controller.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/time/clock.dart';

/// An invitation the owner sent from this phone, with the link to share.
class SentInvitation {
  const SentInvitation({
    required this.id,
    required this.email,
    required this.link,
    required this.businessName,
    required this.createdAt,
    this.expiresAt,
  });

  factory SentInvitation.fromResponse(InvitationCreatedResponse response, DateTime now) => SentInvitation(
    id: response.id!,
    email: response.email ?? '',
    link: response.inviteLink ?? '',
    businessName: response.businessName ?? '',
    createdAt: response.createdAt ?? now,
    expiresAt: response.expiresAt,
  );

  factory SentInvitation.fromJson(Map<String, Object?> json) => SentInvitation(
    id: json['id']! as String,
    email: json['email']! as String,
    link: json['link']! as String,
    businessName: json['businessName'] as String? ?? '',
    createdAt: DateTime.parse(json['createdAt']! as String),
    expiresAt: json['expiresAt'] == null ? null : DateTime.parse(json['expiresAt']! as String),
  );

  final String id;
  final String email;
  final String link;
  final String businessName;
  final DateTime createdAt;
  final DateTime? expiresAt;

  bool expiredAt(DateTime now) => expiresAt != null && !expiresAt!.isAfter(now);

  Map<String, Object?> toJson() => {
    'id': id,
    'email': email,
    'link': link,
    'businessName': businessName,
    'createdAt': createdAt.toIso8601String(),
    'expiresAt': expiresAt?.toIso8601String(),
  };
}

/// Invitations of the selected business sent by the signed-in owner from
/// this phone that may still be waiting, newest first. The backend has no
/// list of invitations, so the app remembers them to share again later.
///
/// One drops out when it expires, when a newer one goes to the same email
/// (the backend only honours the newest), or when that email shows up among
/// the workers.
class SentInvitations extends Notifier<List<SentInvitation>> {
  static const maxEntries = 30;

  static String prefKey(String userId, String businessId) => 'invitations.sent.$userId.$businessId';

  String? _key;

  @override
  List<SentInvitation> build() {
    final userId = ref.watch(sessionControllerProvider.select((s) => s.session?.userId));
    final businessId = ref.watch(selectedBusinessProvider);
    _key = userId == null || businessId == null ? null : prefKey(userId, businessId);
    final stored = _key == null ? null : ref.read(sharedPreferencesProvider).getString(_key!);
    if (stored == null) return const [];
    final now = ref.read(clockProvider)();
    try {
      return [
        for (final entry in jsonDecode(stored) as List<Object?>)
          SentInvitation.fromJson(entry! as Map<String, Object?>),
      ].where((i) => !i.expiredAt(now)).toList();
    } on Object {
      return const []; // unreadable: start afresh rather than fail the screen
    }
  }

  Future<SentInvitation> add(InvitationCreatedResponse response) async {
    final sent = SentInvitation.fromResponse(response, ref.read(clockProvider)());
    final email = _normal(sent.email);
    await _save([sent, ...state.where((i) => i.id != sent.id && _normal(i.email) != email)].take(maxEntries).toList());
    return sent;
  }

  /// Forgets invitations to people who have joined.
  Future<void> joined(Iterable<String> emails) async {
    final joined = {for (final e in emails) _normal(e)};
    if (!state.any((i) => joined.contains(_normal(i.email)))) return;
    await _save(state.where((i) => !joined.contains(_normal(i.email))).toList());
  }

  Future<void> remove(String id) => _save(state.where((i) => i.id != id).toList());

  Future<void> _save(List<SentInvitation> invitations) async {
    state = invitations;
    final key = _key;
    if (key != null) {
      await ref.read(sharedPreferencesProvider).setString(key, jsonEncode([for (final i in state) i.toJson()]));
    }
  }

  static String _normal(String email) => email.trim().toLowerCase();
}

final sentInvitationsProvider = NotifierProvider<SentInvitations, List<SentInvitation>>(SentInvitations.new);
