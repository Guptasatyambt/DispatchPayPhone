import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../format/money.dart';
import '../l10n/l10n.dart';
import 'brand.dart';
import 'dashboard.dart';
import 'value_text.dart';

/// The Payments design language as building blocks for every screen: list
/// headers with summary cards, search and filter pills; white panels; and
/// the top card and fact grid of a detail page. See milestone 23.

/// Room around a list of [DashboardRow]s, with space at the bottom for a
/// floating action button.
const designListPadding = EdgeInsets.fromLTRB(16, 8, 16, 88);

/// The accent that goes with a status tone, for filter pills and badges.
BrandAccent toneAccent(StatusTone tone) => switch (tone) {
  StatusTone.success => BrandAccent.green,
  StatusTone.warning => BrandAccent.orange,
  StatusTone.danger => BrandAccent.red,
  StatusTone.info => BrandAccent.blue,
  StatusTone.neutral => BrandAccent.navy,
};

/// Status filter pills: "All" (null) and each status in its tone's accent.
List<FilterOption<String?>> statusOptions(
  List<String> statuses,
  (String, StatusTone) Function(String status) state, {
  required String allLabel,
  bool allFirst = true,
}) {
  final FilterOption<String?> all = (value: null, label: allLabel, accent: BrandAccent.navy, icon: Icons.apps);
  final each = <FilterOption<String?>>[
    for (final s in statuses) (value: s, label: state(s).$1, accent: toneAccent(state(s).$2), icon: null),
  ];
  return allFirst ? [all, ...each] : [...each, all];
}

/// The amount at the end of a list row, with an optional line under it.
class RowAmount extends StatelessWidget {
  const RowAmount(this.paise, {super.key, this.caption});

  final int paise;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        MoneyText(paise, showPaise: false, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
        if (caption case final c?)
          Text(c, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
      ],
    );
  }
}

/// A white rounded card with a faint border, as the dashboard rows use.
class SurfacePanel extends StatelessWidget {
  const SurfacePanel({super.key, required this.child, this.padding = const EdgeInsets.all(12)});

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: child,
    );
  }
}

/// [DetailRow]s and the like on a [SurfacePanel], with room above and below.
class DetailPanel extends StatelessWidget {
  const DetailPanel({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => SurfacePanel(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
  );
}

/// A titled block of a detail page: a section title over a [DetailPanel].
class DetailSection extends StatelessWidget {
  const DetailSection({super.key, required this.title, required this.children, this.action, this.trailing});

  final String title;
  final List<Widget> children;

  /// Beside the title, e.g. "See all".
  final VoidCallback? action;

  /// Beside the title instead of "See all", e.g. an "Add" button.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final trailing = this.trailing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (trailing == null)
          DashboardSectionTitle(title, onSeeAll: action)
        else
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(child: DashboardSectionTitle(title)),
              Padding(padding: const EdgeInsets.only(bottom: 2), child: trailing),
            ],
          ),
        DetailPanel(children: children),
      ],
    );
  }
}

/// Room around a detail page's blocks.
const designPagePadding = EdgeInsets.fromLTRB(16, 8, 16, 24);

/// The top of a list screen: on a tab root the page title, then the
/// summary cards, the search field and the filters, each only if given.
class ListPageHeader extends StatelessWidget {
  const ListPageHeader({
    super.key,
    this.title,
    this.subtitle,
    this.showPeriod = true,
    this.summary = const [],
    this.actions,
    this.search,
    this.filters,
  });

  /// The page title; leave it out on a pushed page, whose app bar says it.
  final String? title;
  final String? subtitle;

  /// The period chip beside the title, for pages whose cards follow it.
  final bool showPeriod;

  /// Summary cards, two per row. Leave out a card whose figure the member
  /// may not read or the backend doesn't send; never fill one in.
  final List<Widget> summary;

  /// Under the cards: shortcuts to related pages, e.g. [ActionTiles].
  final Widget? actions;
  final Widget? search;
  final Widget? filters;

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    final search = this.search;
    final filters = this.filters;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title != null) DashboardHeader(title: title, subtitle: subtitle, showPeriod: showPeriod),
        if (summary.isNotEmpty) ...[const SizedBox(height: 16), TwoColumnGrid(children: summary)],
        if (actions case final a?) ...[const SizedBox(height: 16), a],
        if (search != null) ...[const SizedBox(height: 12), search],
        if (filters != null) ...[SizedBox(height: search != null ? 10 : 12), filters],
      ],
    );
  }
}

/// A list page: a tab root has no app bar (its [ListPageHeader] carries the
/// title), a pushed page has one titled [title].
class DesignScaffold extends StatelessWidget {
  const DesignScaffold({super.key, required this.body, this.title, this.actions, this.floatingActionButton});

  final Widget body;

  /// The app bar title; null on a tab root.
  final String? title;
  final List<Widget>? actions;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    return Scaffold(
      appBar: title == null ? null : AppBar(title: Text(title), actions: actions),
      body: body,
      floatingActionButton: floatingActionButton,
    );
  }
}

/// A rounded search field, as tall as the filter pills, that reports what
/// was typed once typing pauses.
class DesignSearchField extends StatefulWidget {
  const DesignSearchField({super.key, required this.hint, required this.onChanged, this.initial = ''});

  final String hint;
  final ValueChanged<String> onChanged;
  final String initial;

  @override
  State<DesignSearchField> createState() => _DesignSearchFieldState();
}

class _DesignSearchFieldState extends State<DesignSearchField> {
  late final _controller = TextEditingController(text: widget.initial);
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _changed(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () => widget.onChanged(value.trim()));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(24),
      borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
    );
    return TextField(
      controller: _controller,
      onChanged: _changed,
      textInputAction: TextInputAction.search,
      style: theme.textTheme.bodyMedium,
      decoration: InputDecoration(
        hintText: widget.hint,
        prefixIcon: Icon(Icons.search, color: theme.colorScheme.onSurfaceVariant),
        filled: true,
        fillColor: theme.colorScheme.surfaceContainerLowest,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(borderSide: BorderSide(color: BrandAccent.blue.of(context), width: 1.5)),
        suffixIcon: _controller.text.isEmpty
            ? null
            : IconButton(
                icon: const Icon(Icons.clear),
                tooltip: context.l10n.mdClearSearch,
                onPressed: () {
                  _controller.clear();
                  _changed('');
                },
              ),
      ),
    );
  }
}

/// One filter choice as a pill: its accent and icon when selected.
class AccentFilterPill extends StatelessWidget {
  const AccentFilterPill({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.accent = BrandAccent.navy,
    this.icon,
  });

  final String label;
  final BrandAccent accent;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = accent.of(context);
    final icon = this.icon;
    return ChoiceChip(
      label: Text(label),
      avatar: icon == null ? null : Icon(icon, size: 16, color: selected ? color : theme.colorScheme.onSurfaceVariant),
      showCheckmark: false,
      selected: selected,
      onSelected: (_) => onTap(),
      shape: const StadiumBorder(),
      side: BorderSide(color: selected ? color.withValues(alpha: 0.5) : theme.colorScheme.outlineVariant),
      color: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.selected) ? accent.wash(context, strength: 0.14) : theme.colorScheme.surface,
      ),
      labelStyle: theme.textTheme.labelMedium?.copyWith(
        color: selected ? color : theme.colorScheme.onSurface,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
      ),
    );
  }
}

/// One pill of a [FilterPills] row.
typedef FilterOption<T> = ({T value, String label, BrandAccent accent, IconData? icon});

/// A row of [AccentFilterPill]s, one selected, scrolled sideways.
class FilterPills<T> extends StatelessWidget {
  const FilterPills({super.key, required this.options, required this.selected, required this.onSelected});

  final List<FilterOption<T>> options;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    clipBehavior: Clip.none,
    child: Row(
      children: [
        for (final o in options)
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: AccentFilterPill(
              label: o.label,
              accent: o.accent,
              icon: o.icon,
              selected: o.value == selected,
              onTap: () => onSelected(o.value),
            ),
          ),
      ],
    ),
  );
}

/// A second filter as a chip with a menu: "[label] ⌄" until a value is
/// picked, then that value in [accent]. [T] null means "any".
class FilterMenuChip<T> extends StatelessWidget {
  const FilterMenuChip({
    super.key,
    required this.label,
    required this.options,
    required this.optionLabel,
    required this.selected,
    required this.onSelected,
    this.icon = Icons.filter_list,
    this.accent = BrandAccent.blue,
  });

  /// Shown while nothing is picked, and as the tooltip.
  final String label;

  /// The choices, null for "any" if offered.
  final List<T?> options;
  final String Function(T? value) optionLabel;
  final T? selected;
  final ValueChanged<T?> onSelected;
  final IconData icon;
  final BrandAccent accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final active = selected != null;
    final color = accent.of(context);
    return PopupMenuButton<T?>(
      tooltip: label,
      onSelected: onSelected,
      itemBuilder: (_) => [
        for (final o in options) CheckedPopupMenuItem(value: o, checked: o == selected, child: Text(optionLabel(o))),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: active ? accent.wash(context) : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: active ? color.withValues(alpha: 0.5) : theme.colorScheme.outlineVariant),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: active ? color : null),
            const SizedBox(width: 4),
            Text(
              active ? optionLabel(selected) : label,
              style: theme.textTheme.labelMedium?.copyWith(color: active ? color : null),
            ),
            const Icon(Icons.keyboard_arrow_down, size: 18),
          ],
        ),
      ),
    );
  }
}

/// Filters as Payments shows them: the pills, then menu chips at the right.
class FilterBar extends StatelessWidget {
  const FilterBar({super.key, this.pills, this.menus = const []});

  final Widget? pills;
  final List<Widget> menus;

  @override
  Widget build(BuildContext context) {
    final pills = this.pills;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ?pills,
        if (pills != null && menus.isNotEmpty) const SizedBox(height: 10),
        if (menus.isNotEmpty)
          Align(
            alignment: Alignment.centerRight,
            child: Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.end, children: menus),
          ),
      ],
    );
  }
}

/// A record at a glance on a washed card: badge, title over a meta line,
/// then a large figure with its status.
class HeroCard extends StatelessWidget {
  const HeroCard({
    super.key,
    required this.accent,
    required this.icon,
    required this.title,
    this.meta,
    this.value,
    this.status,
    this.solidBadge = false,
    this.footer,
  });

  final BrandAccent accent;
  final IconData icon;
  final String title;

  /// Under the title: kind, date, number, joined with " · ".
  final String? meta;

  /// The big figure, e.g. a [MoneyText]; a widget without its own style
  /// takes the large navy figure style.
  final Widget? value;

  /// At the right of the figure, usually a [StatusChip].
  final Widget? status;
  final bool solidBadge;

  /// Under everything, e.g. a banner line.
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    final value = this.value;
    final status = this.status;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: accent.wash(context, strength: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accent.of(context).withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AccentBadge(icon: icon, accent: accent, solid: solidBadge),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                    if (meta case final m?) Text(m, style: muted),
                  ],
                ),
              ),
              if (value == null && status != null) ...[const SizedBox(width: 8), status],
            ],
          ),
          if (value != null) ...[
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: DefaultTextStyle.merge(
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: BrandAccent.navy.of(context),
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                      child: value,
                    ),
                  ),
                ),
                if (status != null) ...[const SizedBox(width: 8), status],
              ],
            ),
          ],
          if (footer case final f?) ...[const SizedBox(height: 12), f],
        ],
      ),
    );
  }
}

/// One status fact of a record: what it is about and where it stands.
typedef Fact = ({String label, IconData icon, BrandAccent accent, String state, StatusTone tone});

/// Facts on small panels, two per row.
class FactGrid extends StatelessWidget {
  const FactGrid({super.key, required this.facts});

  final List<Fact> facts;

  @override
  Widget build(BuildContext context) => TwoColumnGrid(children: [for (final f in facts) FactTile(fact: f)]);
}

/// A [Fact] on a panel: badge, then its label over a status chip.
class FactTile extends StatelessWidget {
  const FactTile({super.key, required this.fact});

  final Fact fact;

  @override
  Widget build(BuildContext context) => SurfacePanel(
    child: Row(
      children: [
        AccentBadge(icon: fact.icon, accent: fact.accent, size: 32),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(fact.label, style: Theme.of(context).textTheme.labelMedium),
              const SizedBox(height: 4),
              StatusChip(label: fact.state, tone: fact.tone),
            ],
          ),
        ),
      ],
    ),
  );
}

// ── Forms ────────────────────────────────────────────────────────────────

/// A form page: its fields in [FormSection]s, and the main action pinned
/// under them, above the keyboard, so it is always one tap away.
class FormPage extends StatelessWidget {
  const FormPage({
    super.key,
    required this.title,
    this.children = const [],
    this.submit,
    this.actions,
    this.body,
    this.error,
  });

  final String title;
  final List<Widget> children;

  /// The main action, e.g. a [BusyButton]; stretched across the bar.
  final Widget? submit;
  final List<Widget>? actions;

  /// Replaces the list of [children], e.g. while the form's data loads.
  final Widget? body;

  /// Why the last save failed, shown over [submit] where the tap was.
  final String? error;

  @override
  Widget build(BuildContext context) {
    final submit = this.submit;
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      body: Column(
        children: [
          Expanded(
            child: body ?? ListView(padding: designPagePadding, children: children),
          ),
          if (submit != null) FormSubmitBar(error: error, child: submit),
        ],
      ),
    );
  }
}

/// The strip at the bottom of a page holding its main action (or a row of
/// actions), on the page colour with a hairline above.
class FormSubmitBar extends StatelessWidget {
  const FormSubmitBar({super.key, required this.child, this.error});

  final Widget child;

  /// Why the last try failed, over [child].
  final String? error;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(top: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6))),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (error case final e?) ...[FormErrorBanner(e, top: 0), const SizedBox(height: 10)],
              child,
            ],
          ),
        ),
      ),
    );
  }
}

/// A titled group of form fields on a white panel, spaced evenly.
class FormSection extends StatelessWidget {
  const FormSection({super.key, this.title, this.help, required this.children, this.trailing});

  /// Over the panel; leave out for the first, untitled group.
  final String? title;

  /// A line under the title saying what the group is for.
  final String? help;
  final List<Widget> children;

  /// Beside the title, e.g. an "Add" button.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final title = this.title;
    final help = this.help;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title != null)
          Padding(
            padding: const EdgeInsets.only(top: 20, bottom: 6),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: BrandAccent.navy.of(context),
                    ),
                  ),
                ),
                ?trailing,
              ],
            ),
          )
        else
          const SizedBox(height: 12),
        if (help != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(help, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ),
        SurfacePanel(
          padding: const EdgeInsets.fromLTRB(14, 16, 14, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, child) in children.indexed) ...[if (i > 0) const SizedBox(height: 14), child],
            ],
          ),
        ),
      ],
    );
  }
}

/// Why a form could not be saved, on a red wash.
class FormErrorBanner extends StatelessWidget {
  const FormErrorBanner(this.text, {super.key, this.top = 16});

  final String text;

  /// Room above the banner.
  final double top;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final red = theme.colorScheme.error;
    return Padding(
      padding: EdgeInsets.only(top: top),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: red.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: red.withValues(alpha: 0.25)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.error_outline, size: 18, color: red),
            const SizedBox(width: 8),
            Expanded(
              child: Text(text, style: theme.textTheme.bodyMedium?.copyWith(color: red)),
            ),
          ],
        ),
      ),
    );
  }
}

/// The file a form will upload: its name once chosen, and a button to
/// choose or change it.
class FileChooser extends StatelessWidget {
  const FileChooser({
    super.key,
    required this.name,
    required this.label,
    required this.onPressed,
    this.error,
    this.detail,
  });

  /// The chosen file's name; null until one is chosen.
  final String? name;
  final String label;
  final VoidCallback? onPressed;
  final String? error;

  /// Under the name, e.g. the file's size.
  final String? detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final name = this.name;
    final error = this.error;
    final detail = this.detail;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (name != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                const AccentBadge(icon: Icons.description_outlined, accent: BrandAccent.blue, size: 36),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: theme.textTheme.titleSmall, overflow: TextOverflow.ellipsis),
                      if (detail != null) Text(detail, style: theme.textTheme.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
          ),
        OutlinedButton.icon(onPressed: onPressed, icon: const Icon(Icons.attach_file), label: Text(label)),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(error, style: TextStyle(color: theme.colorScheme.error)),
          ),
      ],
    );
  }
}

/// One read-only line inside a [FormSection]: badge, title over a caption,
/// and a figure at the end.
class FormLine extends StatelessWidget {
  const FormLine({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    this.icon = Icons.inventory_2_outlined,
    this.accent = BrandAccent.blue,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;
  final IconData icon;
  final BrandAccent accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final subtitle = this.subtitle;
    final trailing = this.trailing;
    return Row(
      children: [
        AccentBadge(icon: icon, accent: accent, size: 36),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
              if (subtitle != null && subtitle.isNotEmpty)
                Text(subtitle, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 8),
          DefaultTextStyle.merge(
            style: const TextStyle(fontWeight: FontWeight.w700),
            child: trailing,
          ),
        ],
      ],
    );
  }
}

/// The total a form adds up to, on a navy wash under its sections.
class FormTotal extends StatelessWidget {
  const FormTotal({super.key, required this.label, required this.value});

  final String label;

  /// Usually a [MoneyText]; takes the large navy figure style.
  final Widget value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final navy = BrandAccent.navy.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: BrandAccent.navy.wash(context, strength: 0.06),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: navy.withValues(alpha: 0.18)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: navy),
              ),
            ),
            DefaultTextStyle.merge(
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: navy),
              child: value,
            ),
          ],
        ),
      ),
    );
  }
}

/// A summary card for a plain count the screen already holds, such as a
/// list's total from the backend.
class CountCard extends StatelessWidget {
  const CountCard({
    super.key,
    required this.accent,
    required this.icon,
    required this.title,
    required this.count,
    this.onTap,
  });

  final BrandAccent accent;
  final IconData icon;
  final String title;
  final int count;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => StatCard(
    accent: accent,
    icon: icon,
    title: title,
    value: AsyncData(Money.count(count, locale: Localizations.localeOf(context).languageCode)),
    footer: onTap == null ? StatFooter.none : StatFooter.chevron,
    onTap: onTap,
    onRetry: () {},
  );
}
