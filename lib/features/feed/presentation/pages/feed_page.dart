import 'dart:async';

import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vy_mobile/features/community/boards.dart';
import 'package:vy_mobile/features/community/ui.dart';

class FeedPage extends StatefulWidget {
  const FeedPage({super.key});
  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> with WidgetsBindingObserver {
  final pager = PageController(keepPage: false);
  final items = <Json>[];
  final loaded = <int>{};
  List<int> previous = [];
  int version = 0, index = 0, mode = 0;
  bool busy = false, more = true, visible = false;
  String? error;
  Timer? view, linger;
  DateTime? start;
  Set<int> following = {}, liked = {};
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    community.changed.addListener(session);
    community.reactions.addListener(react);
    load();
  }

  @override
  void dispose() {
    stop();
    community.changed.removeListener(session);
    community.reactions.removeListener(react);
    WidgetsBinding.instance.removeObserver(this);
    pager.dispose();
    super.dispose();
  }

  void stop() {
    view?.cancel();
    linger?.cancel();
    start = null;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    visible =
        TickerMode.valuesOf(context).enabled &&
        ModalRoute.isCurrentOf(context) == true;
    if (visible) {
      track();
    } else {
      stop();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      track();
    } else {
      stop();
    }
  }

  void track() {
    stop();
    if (!visible ||
        index >= items.length ||
        WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) {
      return;
    }
    final id = items[index]['id'] as int;
    if (!loaded.contains(id)) return;
    start = DateTime.now();
    void record(String signal) {
      if (mounted &&
          visible &&
          index < items.length &&
          items[index]['id'] == id &&
          GoRouter.of(context).routerDelegate.currentConfiguration.uri.path ==
              '/feed') {
        community.seen(signal, id).then((_) => rerank());
      }
    }

    view = Timer(const Duration(milliseconds: 2200), () => record('view'));
    linger = Timer(const Duration(milliseconds: 6500), () => record('linger'));
  }

  void session() {
    if (community.signedIn && mode == 0 && items.isNotEmpty) {
      // A login sheet can be opened from a card. Keep its action target mounted.
      rerank();
      return;
    }
    mode = 0;
    previous = [];
    liked = {};
    following = {};
    reset(remember: false);
  }

  void react() {
    final changed =
        liked.length != community.liked.length ||
        !community.liked.containsAll(liked) ||
        following.length != community.following.length ||
        !community.following.containsAll(following);
    liked = Set.of(community.liked);
    following = Set.of(community.following);
    if (!changed || items.isEmpty) return;
    if (mode == 1) {
      reset();
    } else {
      rerank();
    }
  }

  void reset({bool remember = true}) {
    stop();
    if (remember && mode == 0) {
      previous = items.take(10).map((e) => e['id'] as int).toList();
    }
    if (pager.hasClients) pager.jumpToPage(0);
    items.clear();
    loaded.clear();
    index = 0;
    busy = false;
    more = true;
    load();
  }

  void rerank() {
    if (!mounted || mode != 0 || items.isEmpty) return;
    // Keep the visible item and one neighbour stable during an in-flight swipe.
    final keep = (index + 2).clamp(0, items.length);
    if (keep < items.length) items.removeRange(keep, items.length);
    busy = false;
    more = true;
    load();
  }

  Future<void> load() async {
    if (busy || !more) return;
    final ticket = ++version;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final ids = items.map((e) => e['id'] as int).toList();
      final data = await community.batch({
        'mode': mode == 0 ? 'for-you' : 'following',
        'size': 3,
        ...feedWindow(ids),
        if (items.isNotEmpty) 'lastBrand': items.last['brand']['id'],
        if (mode == 0 && items.isEmpty) 'previous': previous,
      });
      if (!mounted || ticket != version) return;
      final batch = rows(data['items']);
      items.addAll(batch);
      more = data['more'] == true && batch.isNotEmpty;
    } catch (e) {
      if (mounted && ticket == version) error = message(e);
    } finally {
      if (mounted && ticket == version) setState(() => busy = false);
    }
  }

  void change(int page) {
    final elapsed = start == null
        ? 0
        : DateTime.now().difference(start!).inMilliseconds;
    if (visible &&
        mode == 0 &&
        page == index + 1 &&
        elapsed >= 250 &&
        elapsed <= 1100 &&
        index < items.length) {
      community.seen('skip', items[index]['id']).then((_) => rerank());
    }
    index = page;
    track();
    if (items.length - page <= 2) load();
  }

  Future<void> hide(int id) async {
    try {
      await community.signal('hide', id);
      if (!mounted || index >= items.length || items[index]['id'] != id) return;
      stop();
      items.removeAt(index);
      if (items.isEmpty) {
        busy = false;
        more = true;
        load();
      } else if (mode == 0) {
        rerank();
      } else {
        setState(() {});
        if (index >= items.length - 1) load();
      }
      track();
    } catch (e) {
      if (mounted) toast(context, message(e));
    }
  }

  Widget card(Json item) {
    final brand = item['brand'], id = item['id'] as int;
    void open() => openProduct(context, item);
    return Column(
      key: ValueKey(id),
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16, right: 5),
          child: Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => context.push('/designer/${brand['id']}'),
                  child: Text(
                    brand['name'],
                    style: serif.copyWith(fontSize: 26),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              Reaction(brand['id'], follow: true),
            ],
          ),
        ),
        Expanded(
          child: Stack(
            fit: StackFit.expand,
            children: [
              Gallery(
                pictures(item),
                onTap: open,
                ready: () {
                  if (mounted &&
                      loaded.add(id) &&
                      index < items.length &&
                      items[index]['id'] == id) {
                    track();
                  }
                },
                onSwipe: () =>
                    community.seen('gallery', id).then((_) => rerank()),
              ),
              if ((item['type'] ?? '').isNotEmpty)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 112,
                  child: IgnorePointer(
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: VyLabel(item['type'], background: Colors.black),
                    ),
                  ),
                ),
              Positioned(
                right: 12,
                bottom: 12,
                child: Material(
                  color: Colors.white,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [Reaction(id), AddToBoardButton(id)],
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 10, 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Semantics(
                  button: true,
                  label: 'Открыть вещь',
                  child: VyPress(
                    onTap: open,
                    builder: (hot) {
                      final ink = hot ? red : Colors.black;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  item['name'].toString().toUpperCase(),
                                  style: narrow.copyWith(
                                    fontSize: 20,
                                    color: ink,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 5),
                              Icon(
                                CupertinoIcons.arrow_up_right,
                                size: 16,
                                color: ink,
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            price(amount(item)),
                            style: serif.copyWith(fontSize: 22, color: ink),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 8),
              VyPress(
                onTap: () => hide(id),
                builder: (hot) => SizedBox(
                  height: 48,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      color: hot ? green : Colors.transparent,
                      child: Text(
                        'НЕ МОЁ',
                        style: micro.copyWith(
                          decoration: TextDecoration.underline,
                          color: hot ? Colors.black : dim,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    bottom: false,
    child: Column(
      children: [
        SizedBox(
          width: 210,
          child: Choices(const ['Для вас', 'Подписки'], mode, (i) async {
            if (i == 1 && !await requireAccount(context)) return;
            if (!mounted) return;
            final repeat = mode == i;
            mode = i;
            reset(remember: repeat);
          }),
        ),
        Expanded(
          child: PageView.builder(
            controller: pager,
            scrollDirection: Axis.vertical,
            onPageChanged: change,
            itemCount: items.length + 1,
            itemBuilder: (_, i) {
              if (i < items.length) return card(items[i]);
              if (busy) return wait;
              return Empty(
                error ??
                    (mode == 1 && items.isEmpty
                        ? 'Подпишитесь на дизайнеров, чтобы видеть их вещи'
                        : 'Всё просмотрено'),
                retry: error != null ? load : reset,
                action: error != null ? 'ПОВТОРИТЬ' : 'ОБНОВИТЬ',
              );
            },
          ),
        ),
      ],
    ),
  );
}
