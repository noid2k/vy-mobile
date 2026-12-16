import 'dart:async';

import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vy_mobile/features/community/ui.dart';

import 'catalog_filter.dart';

class Catalog extends StatefulWidget {
  const Catalog({super.key});
  @override
  State<Catalog> createState() => _CatalogState();
}

class _CatalogState extends State<Catalog> {
  final query = TextEditingController();
  final searchFocus = FocusNode();
  final scroll = ScrollController(keepScrollOffset: false);
  Json facets = {};
  Json filters = {};
  bool panel = false;
  final items = <Json>[];
  int total = 0, version = 0;
  bool busy = false;
  Timer? delay;
  String? error;
  @override
  void initState() {
    super.initState();
    load();
    scroll.addListener(more);
    community.published.addListener(load);
  }

  void more() {
    if (!busy &&
        delay?.isActive != true &&
        error == null &&
        items.length < total &&
        scroll.position.extentAfter < 480) {
      load(next: true);
    }
  }

  @override
  void dispose() {
    community.published.removeListener(load);
    delay?.cancel();
    scroll.dispose();
    query.dispose();
    searchFocus.dispose();
    super.dispose();
  }

  Future<void> load({bool next = false}) async {
    delay?.cancel();
    final ticket = ++version;
    setState(() {
      busy = true;
      error = null;
      if (!next) {
        items.clear();
        total = 0;
        if (scroll.hasClients) scroll.jumpTo(0);
      }
    });
    try {
      final data = await community.request('catalog', {
        ...filters,
        'search': query.text.trim(),
        'offset': items.length,
      });
      if (!mounted || ticket != version) return;
      final batch = rows(data['items']);
      items.addAll(batch);
      facets = data;
      total = batch.isEmpty ? items.length : data['total'];
    } catch (e) {
      if (version == ticket) error = message(e);
    } finally {
      if (mounted && version == ticket) setState(() => busy = false);
    }
  }

  void schedule(String _) {
    version++;
    delay?.cancel();
    setState(() => busy = true);
    delay = Timer(const Duration(milliseconds: 180), load);
  }

  void toggle() {
    FocusManager.instance.primaryFocus?.unfocus();
    if (scroll.hasClients) scroll.jumpTo(0);
    setState(() => panel = !panel);
  }

  void apply(Json next) {
    filters = next;
    toggle();
    load();
  }

  Widget search() => Row(
    children: [
      GestureDetector(
        onTap: searchFocus.requestFocus,
        behavior: HitTestBehavior.opaque,
        child: const SizedBox(
          width: 26,
          height: 44,
          child: Icon(CupertinoIcons.search, size: 15, color: Colors.black),
        ),
      ),
      Expanded(
        child: Semantics(
          label: 'Поиск по вещам и дизайнерам',
          child: TextField(
            focusNode: searchFocus,
            controller: query,
            onChanged: schedule,
            onSubmitted: (_) => load(),
            onTapOutside: (_) => searchFocus.unfocus(),
            textInputAction: TextInputAction.search,
            inputFormatters: [LengthLimitingTextInputFormatter(120)],
            style: mono,
            textAlignVertical: TextAlignVertical.center,
            decoration: const InputDecoration(
              isDense: true,
              contentPadding: EdgeInsets.symmetric(vertical: 12),
              hintText: 'ПОИСК',
              hintStyle: mono,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
          ),
        ),
      ),
      if (query.text.isNotEmpty)
        IconButton(
          tooltip: 'Очистить поиск',
          icon: const Icon(CupertinoIcons.clear, size: 16),
          onPressed: () {
            query.clear();
            load();
          },
        ),
    ],
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: Header(titleWidget: search()),
    body: Column(
      children: [
        FilterStrip(
          label: panel ? 'CLOSE' : 'FILTER',
          open: panel,
          outer: true,
          onTap: toggle,
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: load,
            child: LayoutBuilder(
              builder: (_, c) {
                const gap = 20.0;
                final n = ProductTile.columns(c.maxWidth);
                final width = (c.maxWidth - gap * (n + 1)) / n;
                return CustomScrollView(
                  controller: scroll,
                  physics: const AlwaysScrollableScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  slivers: [
                    if (panel)
                      SliverToBoxAdapter(
                        child: CatalogFilter(
                          initial: filters,
                          facets: facets,
                          onApply: apply,
                        ),
                      ),
                    if (items.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: busy
                            ? wait
                            : error != null
                            ? Empty(error!, retry: load)
                            : Empty(
                                'Ничего не найдено',
                                action: 'СБРОСИТЬ ПОИСК',
                                retry: () {
                                  query.clear();
                                  filters = {};
                                  panel = false;
                                  load();
                                },
                              ),
                      )
                    else ...[
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(gap, 10, gap, 14),
                        sliver: SliverGrid.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: n,
                                mainAxisExtent: ProductTile.extent(
                                  context,
                                  width,
                                ),
                                crossAxisSpacing: gap,
                                mainAxisSpacing: 12,
                              ),
                          itemCount: items.length,
                          itemBuilder: (_, i) => ProductTile(items[i]),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 18),
                            child: busy
                                ? wait
                                : error != null || items.length < total
                                ? TextButton(
                                    onPressed: () => load(next: true),
                                    child: Text(error ?? 'Показать ещё'),
                                  )
                                : Text(
                                    '${items.length} / $total',
                                    style: micro,
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ),
      ],
    ),
  );
}
