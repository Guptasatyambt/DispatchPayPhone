import 'package:dispatchpay/core/l10n/generated/app_localizations.dart';
import 'package:dispatchpay/core/ui/brand.dart';
import 'package:dispatchpay/core/ui/design.dart';
import 'package:dispatchpay/core/ui/paged_list.dart';
import 'package:dispatchpay/core/ui/theme.dart';
import 'package:dispatchpay/core/ui/value_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pump(WidgetTester tester, Widget child) => tester.pumpWidget(
  ProviderScope(
    child: MaterialApp(
      theme: buildTheme(Brightness.light),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  ),
);

void main() {
  testWidgets('list header shows only the parts it is given', (tester) async {
    await _pump(
      tester,
      ListPageHeader(
        title: 'Orders',
        showPeriod: false,
        summary: const [Text('card A'), Text('card B'), Text('card C')],
        search: DesignSearchField(hint: 'Search orders', onChanged: (_) {}),
        filters: const Text('filters'),
      ),
    );
    expect(find.text('Orders'), findsOneWidget);
    expect(find.text('card C'), findsOneWidget);
    expect(find.text('Search orders'), findsOneWidget);
    expect(find.text('filters'), findsOneWidget);

    await _pump(tester, const ListPageHeader(filters: Text('filters')));
    expect(find.text('Orders'), findsNothing);
    expect(find.byType(DesignSearchField), findsNothing);
  });

  testWidgets('search reports the trimmed text after typing pauses, and clears', (tester) async {
    final typed = <String>[];
    await _pump(tester, DesignSearchField(hint: 'Search', onChanged: typed.add));
    await tester.enterText(find.byType(TextField), '  ravi ');
    expect(typed, isEmpty);
    await tester.pump(const Duration(milliseconds: 400));
    expect(typed, ['ravi']);

    await tester.tap(find.byIcon(Icons.clear));
    await tester.pump(const Duration(milliseconds: 400));
    expect(typed, ['ravi', '']);
  });

  testWidgets('search keeps its text and keyboard while the list reloads for the query', (tester) async {
    final searchKey = GlobalKey();
    final loaded = <String>[];
    var query = '';
    await _pump(
      tester,
      SizedBox(
        height: 600,
        child: StatefulBuilder(
          builder: (context, setState) => PagedListView<String>(
            key: ValueKey(query),
            loader: (next) async {
              loaded.add(query);
              return PageChunk(['row $query'], next: null);
            },
            itemBuilder: (context, item) => Text(item),
            header: ListPageHeader(
              search: DesignSearchField(key: searchKey, hint: 'Search', onChanged: (q) => setState(() => query = q)),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.showKeyboard(find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'ra');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(loaded.last, 'ra');
    expect(find.text('row ra'), findsOneWidget);
    final editable = tester.widget<EditableText>(find.byType(EditableText));
    expect(editable.controller.text, 'ra');
    expect(editable.focusNode.hasFocus, isTrue);
  });

  testWidgets('filter pills select a value; the menu chip shows the picked one', (tester) async {
    String? picked = 'x';
    String? menu;
    await _pump(
      tester,
      StatefulBuilder(
        builder: (context, setState) => FilterBar(
          pills: FilterPills<String?>(
            options: const [
              (value: null, label: 'All', accent: BrandAccent.navy, icon: Icons.apps),
              (value: 'x', label: 'Cash', accent: BrandAccent.green, icon: null),
            ],
            selected: picked,
            onSelected: (v) => setState(() => picked = v),
          ),
          menus: [
            FilterMenuChip<String>(
              label: 'Status',
              options: const [null, 'open'],
              optionLabel: (v) => v ?? 'Any',
              selected: menu,
              onSelected: (v) => setState(() => menu = v),
            ),
          ],
        ),
      ),
    );
    await tester.tap(find.text('All'));
    await tester.pump();
    expect(picked, isNull);

    expect(find.text('Status'), findsOneWidget);
    await tester.tap(find.text('Status'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(CheckedPopupMenuItem<String?>, 'open'));
    await tester.pumpAndSettle();
    expect(menu, 'open');
    expect(find.text('Status'), findsNothing);
  });

  testWidgets('hero card and fact grid show the record and its facts', (tester) async {
    await _pump(
      tester,
      const Column(
        children: [
          HeroCard(
            accent: BrandAccent.blue,
            icon: Icons.receipt,
            title: 'Ravi Traders',
            meta: 'Cheque · 18 Dec',
            value: Text('₹500'),
            status: StatusChip(label: 'Received', tone: StatusTone.success),
          ),
          FactGrid(
            facts: [
              (
                label: 'Claim',
                icon: Icons.receipt_long,
                accent: BrandAccent.purple,
                state: 'None',
                tone: StatusTone.neutral,
              ),
              (label: 'Money', icon: Icons.savings, accent: BrandAccent.green, state: 'In', tone: StatusTone.success),
              (
                label: 'Applied',
                icon: Icons.call_split,
                accent: BrandAccent.orange,
                state: 'No',
                tone: StatusTone.warning,
              ),
            ],
          ),
        ],
      ),
    );
    for (final text in ['Ravi Traders', 'Cheque · 18 Dec', '₹500', 'Received', 'Claim', 'Money', 'Applied', 'In']) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
  });

  testWidgets('design scaffold has an app bar only when titled', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DesignScaffold(body: SizedBox())));
    expect(find.byType(AppBar), findsNothing);
    await tester.pumpWidget(
      const MaterialApp(
        home: DesignScaffold(title: 'Payments', body: SizedBox()),
      ),
    );
    expect(find.widgetWithText(AppBar, 'Payments'), findsOneWidget);
  });
}
