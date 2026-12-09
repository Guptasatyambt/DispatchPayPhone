import 'package:flutter/material.dart';

import '../features/feature_registry.dart';
import '../l10n/l10n.dart';

/// Small tag next to a menu item, button or permission whose feature is not
/// available yet.
class FutureUpdateBadge extends StatelessWidget {
  const FutureUpdateBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: scheme.tertiaryContainer, borderRadius: BorderRadius.circular(12)),
      child: Text(
        context.l10n.futureUpdateBadge,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: scheme.onTertiaryContainer),
      ),
    );
  }
}

/// Full screen for a feature whose backend is not built yet.
class FutureUpdateScreen extends StatelessWidget {
  const FutureUpdateScreen({super.key, required this.feature, this.showAppBar = true});

  final AppFeature feature;
  final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    // Scrollable so long translations and large font sizes never overflow,
    // also inside the short bottom sheet used for buttons.
    final body = Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(feature.icon, size: 64, color: theme.colorScheme.tertiary),
            const SizedBox(height: 16),
            Text(l10n.futureUpdateTitle, style: theme.textTheme.titleLarge, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(
              l10n.futureUpdateMessage(feature.label(l10n)),
              style: theme.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
    if (!showAppBar) return body;
    return Scaffold(
      appBar: AppBar(title: Text(feature.label(l10n))),
      body: body,
    );
  }
}

/// Inline notice for the part of a screen that depends on a future feature,
/// e.g. the receipts section of a customer statement.
class FutureUpdateNotice extends StatelessWidget {
  const FutureUpdateNotice({super.key, required this.feature});

  final AppFeature feature;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return Card(
      color: scheme.tertiaryContainer,
      child: ListTile(
        leading: Icon(feature.icon, color: scheme.onTertiaryContainer),
        title: Text(l10n.futureUpdateInline(feature.label(l10n)), style: TextStyle(color: scheme.onTertiaryContainer)),
      ),
    );
  }
}

/// Opens the future-update explanation as a sheet, for buttons (e.g. the
/// voice microphone) whose action does not exist yet.
Future<void> showFutureUpdateSheet(BuildContext context, AppFeature feature) => showModalBottomSheet<void>(
  context: context,
  showDragHandle: true,
  builder: (context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: FutureUpdateScreen(feature: feature, showAppBar: false),
    ),
  ),
);
