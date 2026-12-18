import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/worker_detail.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/design.dart';
import '../../master_data/data/master_data_repository.dart';
import '../../master_data/presentation/common.dart';
import '../../payments/presentation/claims_screen.dart';
import '../data/worker_repository.dart';

/// Chooses the godowns a worker may act in. Whatever their permissions, a
/// worker sees and works on stock, orders and dispatches of these godowns
/// only. Pops with the updated [WorkerDetail].
class GodownScopeScreen extends ConsumerStatefulWidget {
  const GodownScopeScreen({super.key, required this.worker});

  final WorkerDetail worker;

  @override
  ConsumerState<GodownScopeScreen> createState() => _GodownScopeScreenState();
}

class _GodownScopeScreenState extends ConsumerState<GodownScopeScreen> {
  late final Set<String> _before = {...?widget.worker.godownScope?.godownIds};
  late Set<String> _selected = {..._before};
  final _key = CommandKey();
  bool _busy = false;
  String? _error;

  Future<void> _save() async {
    if (_selected.length == _before.length && _selected.containsAll(_before)) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final saved = await ref.read(workerRepositoryProvider).replaceGodowns(widget.worker, _selected, _key);
      if (mounted) Navigator.of(context).pop(saved);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      if (failure.code == ErrorCodes.versionConflict) {
        ref.invalidate(workerProvider(widget.worker.membershipId!));
      }
      setState(() => _error = errorText(context.l10n, failure));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final godowns = ref.watch(allGodownsProvider);
    final list = godowns.value ?? const [];
    return FormPage(
      title: l10n.workerGodowns,
      error: _error,
      submit: BusyButton(busy: _busy, onPressed: godowns.hasValue ? _save : null, label: l10n.commonSave),
      body: switch (godowns) {
        AsyncData(:final value) when value.isEmpty => EmptyView(
          message: l10n.godownsEmpty,
          icon: Icons.warehouse_outlined,
        ),
        AsyncData() => null,
        AsyncError(:final error) => ErrorView(error: error, onRetry: () => ref.invalidate(allGodownsProvider)),
        _ => const LoadingView(),
      },
      children: [
        InfoBanner(text: l10n.workerGodownsIntro(widget.worker.email ?? ''), inset: false),
        DetailSection(
          title: l10n.workerGodowns,
          children: [
            for (final godown in list)
              CheckboxListTile(
                value: _selected.contains(godown.id),
                onChanged: _busy
                    ? null
                    : (v) => setState(() {
                        _selected = {..._selected};
                        v ?? false ? _selected.add(godown.id!) : _selected.remove(godown.id);
                      }),
                secondary: Icon(Icons.warehouse_outlined, color: BrandAccent.blue.of(context)),
                title: Text(godown.name ?? ''),
              ),
          ],
        ),
      ],
    );
  }
}
