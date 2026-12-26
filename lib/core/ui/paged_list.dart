import 'package:flutter/material.dart';

import 'async_views.dart';

/// One chunk of a list from the backend, whichever paging style it uses:
/// numbered pages (`PageResponse`: master data, workers, audit) or cursors
/// (`{items, nextCursor}`: stock movements, orders, dispatches, invoices).
class PageChunk<T> {
  const PageChunk(this.items, {required this.next, this.total});

  /// From a numbered page: the next request is `page + 1` until the last page.
  factory PageChunk.fromPage(List<T> items, {required int page, required int totalPages, int? total}) =>
      PageChunk(items, next: page + 1 < totalPages ? '${page + 1}' : null, total: total);

  /// From a cursor page: the next request passes `nextCursor` back.
  factory PageChunk.fromCursor(List<T> items, {required String? nextCursor}) => PageChunk(items, next: nextCursor);

  final List<T> items;

  /// Token for the following chunk; null on the last one.
  final String? next;

  /// How many there are in all, when the backend says (numbered pages'
  /// `totalElements`); a list header can show it as a summary card.
  final int? total;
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
    this.header,
    this.padding,
    this.sectionOf,
    this.sectionBuilder,
  });

  final ChunkLoader<T> loader;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final String? emptyMessage;
  final bool separated;

  /// Scrolls with the list, above the first item; also shown while loading,
  /// empty or failed, so filters stay reachable.
  final Widget? header;
  final EdgeInsetsGeometry? padding;

  /// The group an item belongs to (a day, say). A heading from
  /// [sectionBuilder] goes before each item whose group differs from the
  /// one before it; null or empty means no heading.
  final String? Function(BuildContext context, T item)? sectionOf;
  final Widget Function(BuildContext context, String section)? sectionBuilder;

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

  /// [state] under the header, in a scrollable that pull-to-refresh can use.
  Widget _withHeader(Widget header, Widget state) => RefreshIndicator(
    onRefresh: refresh,
    child: ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: widget.padding,
      children: [
        header,
        SizedBox(height: 280, child: state),
      ],
    ),
  );

  Widget _item(BuildContext context, int index) {
    final child = widget.itemBuilder(context, _items[index]);
    final sectionOf = widget.sectionOf;
    final sectionBuilder = widget.sectionBuilder;
    if (sectionOf == null || sectionBuilder == null) return child;
    final section = sectionOf(context, _items[index]);
    if (section == null || section.isEmpty) return child;
    if (index > 0 && sectionOf(context, _items[index - 1]) == section) return child;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [sectionBuilder(context, section), child]);
  }

  @override
  Widget build(BuildContext context) {
    final header = widget.header;
    if (_items.isEmpty) {
      if (_error != null) {
        final view = ErrorView(error: _error!, onRetry: _loadMore);
        return header == null ? view : _withHeader(header, view);
      }
      if (_loading || !_done) return header == null ? const LoadingView() : _withHeader(header, const LoadingView());
      if (header != null) return _withHeader(header, EmptyView(message: widget.emptyMessage));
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
    final lead = header == null ? 0 : 1;
    final count = lead + _items.length + (footer == null ? 0 : 1);

    return RefreshIndicator(
      onRefresh: refresh,
      child: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification.metrics.extentAfter < 400) _loadMore();
          return false;
        },
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: widget.padding,
          itemCount: count,
          separatorBuilder: (_, index) =>
              widget.separated && index >= lead ? const Divider(height: 1) : const SizedBox.shrink(),
          itemBuilder: (context, index) {
            if (index < lead) return header!;
            final i = index - lead;
            return i < _items.length ? _item(context, i) : footer!;
          },
        ),
      ),
    );
  }
}
