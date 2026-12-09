import 'package:dispatchpay/core/db/app_database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  final now = DateTime.utc(2026, 12, 6);
  const a = TenantScope(userId: 'u1', businessId: 'b1');
  const b = TenantScope(userId: 'u1', businessId: 'b2');
  const otherUser = TenantScope(userId: 'u2', businessId: 'b1');

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('drafts and cache are invisible outside their tenant scope', () async {
    await db.saveDraft(a, id: 'd1', kind: 'order.create', payloadJson: '{}', now: now);
    await db.putCache(a, 'godowns', '[1]', now);

    expect(await db.draftsOfKind(a, 'order.create'), hasLength(1));
    expect(await db.draftsOfKind(b, 'order.create'), isEmpty);
    expect(await db.draftsOfKind(otherUser, 'order.create'), isEmpty);
    expect(await db.draft(b, 'd1'), isNull);
    expect(await db.cached(b, 'godowns'), isNull);
    expect((await db.cached(a, 'godowns'))!.json, '[1]');

    // Deleting from another scope does nothing.
    await db.deleteDraft(b, 'd1');
    expect(await db.draft(a, 'd1'), isNotNull);
  });

  test('saving a draft again keeps its creation time', () async {
    await db.saveDraft(a, id: 'd1', kind: 'k', payloadJson: '{"v":1}', now: now);
    await db.saveDraft(a, id: 'd1', kind: 'k', payloadJson: '{"v":2}', now: now.add(const Duration(hours: 1)));
    final draft = (await db.draft(a, 'd1'))!;
    expect(draft.payloadJson, '{"v":2}');
    expect(draft.createdAt, now);
  });

  test('forgetBusiness removes one business, wipe removes everything', () async {
    await db.saveDraft(a, id: 'd1', kind: 'k', payloadJson: '{}', now: now);
    await db.saveDraft(b, id: 'd2', kind: 'k', payloadJson: '{}', now: now);
    await db.forgetBusiness('u1', 'b1');
    expect(await db.draft(a, 'd1'), isNull);
    expect(await db.draft(b, 'd2'), isNotNull);

    await db.putCache(b, 'x', '{}', now);
    await db.wipe();
    expect(await db.draft(b, 'd2'), isNull);
    expect(await db.cached(b, 'x'), isNull);
  });
}
