import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../payments/presentation/claims_screen.dart' show InfoBanner;
import '../data/model_store.dart';
import '../data/speech_model.dart';
import '../data/whisper_engine.dart';
import 'speech_panel.dart';

final _installedProvider = FutureProvider.autoDispose<Set<String>>(
  (ref) => ref.watch(speechModelStoreProvider).installedIds(),
);

/// Which speech model to use, and deleting downloaded ones to free space.
/// Everything here runs on the phone.
class SpeechModelsScreen extends ConsumerStatefulWidget {
  const SpeechModelsScreen({super.key});

  @override
  ConsumerState<SpeechModelsScreen> createState() => _SpeechModelsScreenState();
}

class _SpeechModelsScreenState extends ConsumerState<SpeechModelsScreen> {
  Future<void> _choose(SpeechModel model) async {
    await ref.read(speechModelStoreProvider).choose(model);
    await ref.read(speechEngineProvider).release();
    setState(() {});
  }

  Future<void> _delete(SpeechModel model) async {
    final l10n = context.l10n;
    await ref.read(speechEngineProvider).release();
    await ref.read(speechModelStoreProvider).delete(model);
    ref.invalidate(_installedProvider);
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.speechDeleted)));
  }

  String _name(SpeechModel model) => switch (model.accuracy) {
    1 => context.l10n.speechModelFast,
    2 => context.l10n.speechModelBalanced,
    _ => context.l10n.speechModelAccurate,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final store = ref.watch(speechModelStoreProvider);
    final chosen = store.chosen;
    final installed = ref.watch(_installedProvider);
    final theme = Theme.of(context);
    return DesignScaffold(
      title: l10n.speechSettings,
      body: installed.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(error: e, onRetry: () => ref.invalidate(_installedProvider)),
        data: (ids) => ListView(
          padding: designPagePadding,
          children: [
            InfoBanner(text: l10n.speechModelsHelp, inset: false),
            const SizedBox(height: 16),
            for (final model in speechModels)
              Builder(
                builder: (context) {
                  final selected = model.id == chosen.id;
                  final downloaded = ids.contains(model.id);
                  return DashboardRow(
                    icon: switch (model.accuracy) {
                      1 => Icons.bolt,
                      2 => Icons.balance,
                      _ => Icons.verified_outlined,
                    },
                    accent: selected ? BrandAccent.green : BrandAccent.blue,
                    solidBadge: selected,
                    title: _name(model),
                    subtitle: [
                      l10n.speechMegabytes(megabytes(model.bytes)),
                      if (downloaded) l10n.speechDownloaded,
                    ].join(' · '),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (downloaded)
                          IconButton(
                            tooltip: l10n.speechDelete,
                            onPressed: () => _delete(model),
                            icon: const Icon(Icons.delete_outline),
                          ),
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: Icon(
                            selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                            color: selected ? BrandAccent.green.of(context) : theme.colorScheme.outline,
                          ),
                        ),
                      ],
                    ),
                    onTap: selected ? null : () => _choose(model),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
