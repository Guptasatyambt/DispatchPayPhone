import 'package:dio/dio.dart';
import 'package:dispatchpay/features/notifications/data/notifications_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';
import '../receivables/receivables_test.dart' show FakeReceivables, openAt;

/// The member's in-app notifications, in memory; everything else comes
/// from [receivables].
class FakeNotifications {
  FakeNotifications() {
    receivables.addPricePendingInvoice();
    items.addAll([
      {
        'id': 'n1',
        'type': 'INVOICE_PRICE_PENDING',
        'title': 'Invoice SH2612-00003 needs prices',
        'body': 'Invoice SH2612-00003 for Ravi Stores (dispatch DSP-000002): 1 line has no price.',
        'resourceType': 'invoice',
        'resourceId': 'i9',
        'createdAt': '2026-12-06T10:15:00Z',
        'readAt': null,
      },
      {
        'id': 'n2',
        'type': 'DISPATCH_NOT_INVOICED',
        'title': 'Dispatch DSP-000001 was not invoiced',
        'body': 'It is dated on or before the opening balance of Ravi Stores.',
        'resourceType': 'dispatch',
        'resourceId': 'd1',
        'createdAt': '2026-12-05T09:00:00Z',
        'readAt': '2026-12-05T10:00:00Z',
      },
    ]);
  }

  final receivables = FakeReceivables();
  final items = <Map<String, Object?>>[];

  int get unread => items.where((n) => n['readAt'] == null).length;

  Future<FakeResponse?> handle(RequestOptions o) async {
    final segments = Uri.parse(o.path).pathSegments;
    if (segments.length >= 2 && segments[1] == 'notifications') {
      if (o.method == 'GET') {
        final unreadOnly = o.queryParameters['unread'] == true;
        return FakeResponse(200, {
          'channel': 'IN_APP',
          'items': [
            for (final n in items)
              if (!unreadOnly || n['readAt'] == null) n,
          ],
          'nextCursor': null,
          'unreadCount': unread,
        });
      }
      if (segments[2] == 'read-all') {
        final marked = unread;
        for (final n in items) {
          n['readAt'] ??= '2026-12-06T12:00:00Z';
        }
        return FakeResponse(200, {'marked': marked});
      }
      final n = items.firstWhere((n) => n['id'] == segments[2]);
      n['readAt'] ??= '2026-12-06T12:00:00Z';
      return FakeResponse(200, n);
    }
    return receivables.handle(o);
  }
}

Future<(FakeBackend, FakeNotifications)> openWithNotifications(WidgetTester tester) async {
  final data = FakeNotifications();
  final backend = FakeBackend();
  final (h, _) = await openAt(tester, '/f/invoices', data: data.receivables, backend: backend);
  // Route notification requests first; the receivables fake handles the rest.
  backend.onRequest = data.handle;
  h.container.invalidate(unreadNotificationsProvider);
  await tester.pumpAndSettle();
  return (backend, data);
}

void main() {
  testWidgets('the bell shows the unread count; opening a notification reads it and opens its invoice', (tester) async {
    final (backend, data) = await openWithNotifications(tester);
    expect(find.byTooltip('1 unread notification'), findsOneWidget);

    await tester.tap(find.byTooltip('1 unread notification'));
    await tester.pumpAndSettle();
    expect(find.text('Invoice SH2612-00003 needs prices'), findsOneWidget);
    expect(find.text('Dispatch DSP-000001 was not invoiced'), findsOneWidget);
    expect(find.text('Unread (1)'), findsOneWidget);

    await tester.tap(find.text('Invoice SH2612-00003 needs prices'));
    await tester.pumpAndSettle();
    expect(backend.lastRequest('POST', '/v1/notifications/n1/read'), isNotNull);
    expect(data.unread, 0);
    expect(find.text('Waiting for prices'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Unread (1)'), findsNothing);
    expect(find.text('Mark all read'), findsNothing);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byTooltip('Notifications'), findsOneWidget);
  });

  testWidgets('shows unread only, and marks everything read', (tester) async {
    final (backend, data) = await openWithNotifications(tester);
    await tester.tap(find.byTooltip('1 unread notification'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Unread (1)'));
    await tester.pumpAndSettle();
    expect(backend.lastRequest('GET', '/v1/notifications').queryParameters['unread'], true);
    expect(find.text('Dispatch DSP-000001 was not invoiced'), findsNothing);

    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();
    expect(backend.lastRequest('POST', '/v1/notifications/read-all'), isNotNull);
    expect(find.text('1 notification marked read'), findsOneWidget);
    expect(find.text('No unread notifications.'), findsOneWidget);
    expect(data.unread, 0);
  });

  testWidgets('the count is read again when the app comes back', (tester) async {
    final (_, data) = await openWithNotifications(tester);
    expect(find.byTooltip('1 unread notification'), findsOneWidget);

    data.items.add({
      'id': 'n3',
      'type': 'CREDIT_NOTE_PENDING',
      'title': 'Credit note CN-000004 waits for approval',
      'resourceType': 'credit_note',
      'resourceId': 'cn1',
      'createdAt': '2026-12-06T11:00:00Z',
      'readAt': null,
    });
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.byTooltip('2 unread notifications'), findsOneWidget);
  });
}
