import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vy_mobile/features/community/boards.dart';
import 'package:vy_mobile/features/community/ui.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});
  @override
  State<ExplorePage> createState() => _ExploreState();
}

class _ExploreState extends State<ExplorePage> {
  int tab = 0;
  void choose(int index) => setState(() => tab = index);
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const Header(),
    body: Column(
      children: [
        Choices(
          const ['Для вас', 'Дизайнеры', 'Подборки', 'Журнал'],
          tab,
          choose,
        ),
        const SizedBox(height: 12),
        Expanded(
          child: IndexedStack(
            index: tab,
            children: [
              _Home(choose),
              if (tab == 1) const Designers() else const SizedBox.shrink(),
              if (tab == 2) const BoardsIndex() else const SizedBox.shrink(),
              if (tab == 3)
                Remote(
                  () async => {
                    'articles': await community.publicData('article/public'),
                  },
                  (data) => ListView(
                    children: [
                      for (final article in rows(data['articles']))
                        _Story(article),
                    ],
                  ),
                )
              else
                const SizedBox.shrink(),
            ],
          ),
        ),
      ],
    ),
  );
}

class _Home extends StatefulWidget {
  const _Home(this.choose);
  final ValueChanged<int> choose;
  @override
  State<_Home> createState() => _HomeState();
}

class _HomeState extends State<_Home> {
  List<Json> blocks = [], featured = [];
  bool loading = true;
  String previous = '';
  int generation = 0;
  String? error;
  @override
  void initState() {
    super.initState();
    community.changed.addListener(reset);
    load();
  }

  @override
  void dispose() {
    community.changed.removeListener(reset);
    super.dispose();
  }

  void reset() {
    previous = '';
    setState(() {
      blocks = [];
      featured = [];
      loading = true;
    });
    load();
  }

  Future<void> load() async {
    final ticket = ++generation;
    try {
      final result = await Future.wait([
        community.request(
          'home?previous=${Uri.encodeQueryComponent(previous)}',
        ),
        community
            .request('boards?scope=all')
            .catchError((_) => <String, dynamic>{}),
      ]);
      if (!mounted || ticket != generation) return;
      blocks = rows(result[0]['sections'])
          .where((b) => b['isEnabled'] != false)
          .toList();
      previous = [
        for (final b in blocks) ...[
          'block.${b['id']}',
          for (final item in rows(b['data']['items']).take(12))
            '${b['type']}.${item['id']}',
        ],
      ].join(',');
      featured = rows(result[1]['boards'])
          .where((b) => cover(b).isNotEmpty)
          .take(6)
          .toList();
      error = null;
    } catch (e) {
      if (!mounted || ticket != generation) return;
      error = message(e);
      if (blocks.isNotEmpty) toast(context, error!);
    }
    if (mounted) {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (blocks.isEmpty && featured.isEmpty) {
      return loading && error == null
          ? wait
          : Empty(
              error ?? "Пока нет публикаций",
              retry: () {
                setState(() {
                  error = null;
                  loading = true;
                });
                load();
              },
            );
    }
    final designers = blocks.where((b) => b['type'] == 'designers').firstOrNull;
    final sections = [
      if (featured.isNotEmpty) _CoverStory(featured, key: ValueKey(featured)),
      if (designers != null)
        _Strip(
          'Дизайнеры',
          rows(designers['data']['items']),
          () => widget.choose(1),
          designer: true,
        ),
      for (final block in blocks)
        if (block != designers) section(block),
      const SizedBox(height: 24),
    ];
    return RefreshIndicator(
      onRefresh: load,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: sections.length,
        itemBuilder: (_, i) => sections[i],
      ),
    );
  }

  Widget section(Json block) {
    final data = block['data'];
    final items = rows(data['items']);
    switch (block['type']) {
      case 'blog':
        return items.isEmpty
            ? const SizedBox.shrink()
            : Column(
                children: [
                  Heading('Журнал', open: () => widget.choose(3)),
                  _Story(items.first),
                ],
              );
      case 'selections':
        return _Strip('Подборки', items, () => widget.choose(2));
      case 'carousel':
      case 'ig':
        final images = pictures(data);
        if (images.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 26, 16, 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${data['text'] ?? ''}'.toUpperCase(), style: micro),
              const SizedBox(height: 9),
              AspectRatio(
                aspectRatio: 1,
                child: Gallery(
                  images,
                  key: ValueKey(block['id']),
                  fit: BoxFit.cover,
                  onSwipe: () => community.seen('visualOpen', block['id']),
                  onTap: () => showDialog(
                    context: context,
                    builder: (_) => Dialog.fullscreen(
                      child: Scaffold(
                        appBar: const Header(
                          title: 'VY',
                          back: true,
                          actions: [],
                        ),
                        body: Gallery(
                          images,
                          onSwipe: () =>
                              community.seen('visualOpen', block['id']),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      case 'store':
      case 'collection':
        return items.isEmpty
            ? const SizedBox.shrink()
            : Column(
                children: [
                  Heading('Вещи', open: () => context.go('/search')),
                  Goods(items.take(4).toList()),
                ],
              );
      default:
        return const SizedBox.shrink();
    }
  }
}

class _CoverStory extends StatefulWidget {
  final List<Json> entries;
  const _CoverStory(this.entries, {super.key});
  @override
  State<_CoverStory> createState() => _CoverStoryState();
}

class _CoverStoryState extends State<_CoverStory> {
  int current = 0;
  final controller = PageController(keepPage: false);
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: inset,
    child: SizedBox(
      height: (MediaQuery.sizeOf(context).width * .99).clamp(280, 510),
      child: Stack(
        children: [
          PageView.builder(
            controller: controller,
            itemCount: widget.entries.length,
            onPageChanged: (i) => setState(() => current = i),
            itemBuilder: (_, i) =>
                BoardCover(widget.entries[i], featured: true, showSeason: true),
          ),
          if (widget.entries.length > 1)
            Positioned(
              right: 10,
              top: 10,
              child: Stars(
                widget.entries.length,
                current,
                controller: controller,
              ),
            ),
        ],
      ),
    ),
  );
}

class _Strip extends StatelessWidget {
  final String label;
  final List<Json> entries;
  final VoidCallback open;
  final bool designer;
  const _Strip(this.label, this.entries, this.open, {this.designer = false});
  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) return const SizedBox.shrink();
    final width = (MediaQuery.sizeOf(context).width * .412).clamp(130.0, 230.0);
    return Column(
      children: [
        Heading(label, open: open),
        SizedBox(
          height: width,
          child: ListView.separated(
            padding: inset,
            scrollDirection: Axis.horizontal,
            itemCount: entries.length,
            separatorBuilder: (_, i) => const SizedBox(width: 16),
            itemBuilder: (_, i) {
              final b = entries[i];
              return SizedBox(
                width: width,
                child: designer
                    ? PhotoCard(b)
                    : BoardCover(b, showSeason: true),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Story extends StatelessWidget {
  final Json article;
  const _Story(this.article);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
    child: AspectRatio(
      aspectRatio: 1.55,
      child: PhotoCard(article, story: true),
    ),
  );
}

class PhotoCard extends StatelessWidget {
  final Json entry;
  final bool story;
  const PhotoCard(this.entry, {super.key, this.story = false});

  @override
  Widget build(BuildContext context) {
    final accent = story ? blue : green;
    return VyPress(
      onTap: () =>
          context.push('/${story ? 'article' : 'designer'}/${entry['id']}'),
      builder: (hot) => VyFrame(
        highlighted: hot,
        idle: accent,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(
              color: paper,
              child: DropImage(cover(entry), fit: BoxFit.cover),
            ),
            Align(
              alignment: Alignment.topLeft,
              child: FractionallySizedBox(
                widthFactor: story ? .70 : 1,
                child: Align(
                  alignment: Alignment.topLeft,
                  child: VyLabel(
                    entry['name'] ?? entry['title'] ?? '',
                    background: accent,
                    bold: story,
                    lines: 3,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Designers extends StatelessWidget {
  final bool following;
  const Designers({super.key, this.following = false});
  @override
  Widget build(BuildContext context) => Remote(
    () async {
      final all = <Json>[];
      while (true) {
        final data = await community.publicData(
          'designers?page=${all.length ~/ 100 + 1}&pageSize=100',
        );
        final batch = rows(data['items']);
        all.addAll(batch);
        if (batch.length < 100 || all.length >= data['total']) break;
      }
      return {'items': all};
    },
    (data) => ValueListenableBuilder(
      valueListenable: community.reactions,
      builder: (_, v, child) {
        final brands =
            rows(data['items'])
                .where(
                  (b) =>
                      b['published'] != false &&
                      (!following || community.following.contains(b['id'])),
                )
                .toList()
              ..sort(
                (a, b) =>
                    a['name'].toLowerCase().compareTo(b['name'].toLowerCase()),
              );
        if (brands.isEmpty) return const Empty('Здесь появятся ваши подписки');
        return ListView.separated(
          padding: inset,
          itemCount: brands.length,
          separatorBuilder: (_, i) => const SizedBox(height: 16),
          itemBuilder: (_, i) {
            final b = brands[i];
            return VyPress(
              onTap: () => context.push('/designer/${b['id']}'),
              builder: (hot) => VyFrame(
                highlighted: hot,
                idle: green,
                child: Row(
                  children: [
                    SizedBox(
                      width: 118,
                      height: 126,
                      child: ColoredBox(
                        color: paper,
                        child: DropImage(cover(b), fit: BoxFit.cover),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            b['name'].toString().toUpperCase(),
                            style: narrow.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                              color: hot ? red : Colors.black,
                            ),
                          ),
                          const SizedBox(height: 8),
                          for (final (label, key) in const [
                            ('TYPE', 'type'),
                            ('ORIGIN', 'origin_country'),
                            ('EST.', 'origin_year'),
                          ])
                            if ((b[key] ?? '').toString().isNotEmpty)
                              Text(
                                '$label  ${b[key]}',
                                style: narrow.copyWith(
                                  color: hot ? red : Colors.black,
                                ),
                              ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                ),
              ),
            );
          },
        );
      },
    ),
  );
}
