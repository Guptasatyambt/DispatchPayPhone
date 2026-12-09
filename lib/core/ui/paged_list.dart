import 'package:flutter/material.dart';

import 'async_views.dart';

/// One chunk of a list from the backend, whichever paging style it uses:
/// numbered pages (`PageResponse`: master data, workers, audit) or cursors
/// (`{items, nextCursor}`: stock movements, orders, dispatches, invoices).
class PageChunk<T> {
  const PageChunk(this.items, {required this.next});

  /// From a numbered page: the next request is `page + 1` until the last page.
  factory PageChunk.fromPage(List<T> items, {required int page, required int totalPages}) =>
      PageChunk(items, next: page + 1 < totalPages ? '${page + 1}' : null);

  /// From a cursor page: the next request passes `nextCursor` back.
  factory PageChunk.fromCursor(List<T> items, {required String? nextCursor}) => PageChunk(items, next: nextCursor);

  final List<T> items;

  /// Token for the following chunk; null on the last one.
  final String? next;
}

/// Loads a chunk. [next] is null for the first chunk, otherwise the previous
/// chunk's [PageChunk.next] (a page number or a cursor).
typedef ChunkLoader<T> = Future<PageChunk<T>> Function(String? next);

/// A list that loads more as the user scrolls, with pull-to-refresh,
/// loading, empty and error states.
class PagedListView<T> extends StatefulWidget {
  const PagedListView({
    super.key,
    required this.loader,
    required this.itemBuilder,
    this.emptyMessage,
    this.separated = true,
  });

  final ChunkLoader<T> loader;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final String? emptyMessage;
  final bool separated;

  @override
  State<PagedListView<T>> createState() => PagedListViewState<T>();
}

class PagedListViewState<T> extends State<PagedListView<T>> {
  final _items = <T>[];
  String? _next;
  bool _done = false;
  bool _loading = false;
  Object? _error;

  /// Ignores responses from before the latest [refresh].
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    _loadMore();
  }

  /// Reloads from the first chunk (pull-to-refresh, or after an edit).
  Future<void> refresh() async {
    _generation++;
    setState(() {
      _items.clear();
      _next = null;
      _done = false;
      _error = null;
      _loading = false;
    });
    await _loadMore();
  }

  Future<void> _loadMore() async {
    if (_loading || _done) return;
    final generation = _generation;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final chunk = await widget.loader(_next);
      if (!mounted || generation != _generation) return;
      setState(() {
        _items.addAll(chunk.items);
        _next = chunk.next;
        _done = chunk.next == null;
        _loading = false;
      });
    } on Object catch (error) {
      if (!mounted || generation != _generation) return;
      setState(() {
        _error = error;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_items.isEmpty) {
      if (_error != null) return ErrorView(error: _error!, onRetry: _loadMore);
      if (_loading || !_done) return const LoadingView();
      return RefreshIndicator(
        onRefresh: refresh,
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: SizedBox(
              height: constraints.maxHeight,
              child: EmptyView(message: widget.emptyMessage),
            ),
          ),
        ),
      );
    }

    final footer = _error != null
        ? ErrorView(error: _error!, onRetry: _loadMore)
        : _done
        ? null
        : const Padding(padding: EdgeInsets.all(16), child: LoadingView());
    final count = _items.length + (footer == null ? 0 : 1);

    return RefreshIndicator(
      onRefresh: refresh,
      child: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification.metrics.extentAfter < 400) _loadMore();
          return false;
        },
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: count,
          separatorBuilder: (_, _) => widget.separated ? const Divider(height: 1) : const SizedBox.shrink(),
          itemBuilder: (context, index) => index < _items.length ? widget.itemBuilder(context, _items[index]) : footer!,
        ),
      ),
    );
  }
}
