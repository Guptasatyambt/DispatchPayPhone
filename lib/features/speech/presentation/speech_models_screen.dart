import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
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
    return Scaffold(
      appBar: AppBar(title: Text(l10n.speechSettings)),
      body: installed.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(error: e, onRetry: () => ref.invalidate(_installedProvider)),
        data: (ids) => RadioGroup<String>(
          groupValue: chosen.id,
          onChanged: (id) => _choose(speechModelById(id)),
          child: ListView(
            children: [
              InfoBanner(text: l10n.speechModelsHelp),
              for (final model in speechModels)
                RadioListTile<String>(
                  value: model.id,
                  title: Text(_name(model)),
                  subtitle: Text(
                    [
                      l10n.speechMegabytes(megabytes(model.bytes)),
                      if (ids.contains(model.id)) l10n.speechDownloaded,
                    ].join(' · '),
                  ),
                  secondary: ids.contains(model.id)
                      ? IconButton(
                          tooltip: l10n.speechDelete,
                          onPressed: () => _delete(model),
                          icon: const Icon(Icons.delete_outline),
                        )
                      : null,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
