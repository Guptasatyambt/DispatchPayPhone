import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/session_controller.dart';
import '../db/app_database.dart';
import '../errors/app_failure.dart';
import '../time/clock.dart';

/// Whether [error] means the server could not be reached (or did not answer).
bool isUnreachable(Object error) {
  final kind = AppFailure.from(error).kind;
  return kind == FailureKind.network || kind == FailureKind.timeout;
}

/// Fetches [fetch] and keeps a copy on the phone under [key] (per user, and
/// per business when [businessId] is given). When the server can't be
/// reached, answers with the copy kept last time instead, if there is one.
Future<T> withOfflineCopy<T>(
  Ref ref, {
  required String key,
  String businessId = '',
  required Future<T> Function() fetch,
  required Object? Function(T value) toJson,
  required T Function(Map<String, Object?> json) fromJson,
}) async {
  final userId = ref.read(sessionControllerProvider).session?.userId;
  final scope = userId == null ? null : TenantScope(userId: userId, businessId: businessId);
  // Read before waiting: the screen may be gone by the time an answer comes.
  final db = ref.read(appDatabaseProvider);
  final clock = ref.read(clockProvider);
  try {
    final value = await fetch();
    if (scope != null) await db.putCache(scope, key, jsonEncode(toJson(value)), clock());
    return value;
  } on Object catch (error) {
    if (scope == null || !isUnreachable(error)) rethrow;
    final kept = await db.cached(scope, key);
    if (kept == null) rethrow;
    return fromJson((jsonDecode(kept.json) as Map).cast<String, Object?>());
  }
}
