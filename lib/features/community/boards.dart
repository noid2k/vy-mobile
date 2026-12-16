import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'ui.dart';

class AddToBoardButton extends StatelessWidget {
  const AddToBoardButton(this.item, {super.key});
  final int item;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: 'В подборку',
    onPressed: () => saveToBoard(context, item),
    icon: const _BoardMark(),
  );
}

class _BoardMark extends StatelessWidget {
  const _BoardMark({this.selected});
  final bool? selected;

  @override
  Widget build(BuildContext context) => Semantics(
    checked: selected,
    excludeSemantics: true,
    child: Text(
      selected == true ? '✓' : '+',
      style: mono.copyWith(fontSize: selected == true ? 20 : 26, height: 1),
      textScaler: TextScaler.noScaling,
    ),
  );
}

Future<void> saveToBoard(BuildContext context, int item) async {
  if (!await requireAccount(context) || !context.mounted) return;
  await showModalBottomSheet<void>(
    useRootNavigator: true,
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _SaveSheet(item),
  );
}

class _SaveSheet extends StatefulWidget {
  final int item;
  const _SaveSheet(this.item);
  @override
  State<_SaveSheet> createState() => _SaveSheetState();
}

class _SaveSheetState extends State<_SaveSheet> {
  final title = TextEditingController();
  String? error;
  bool busy = false;
  @override
  void dispose() {
    title.dispose();
    super.dispose();
  }

  Future<void> save([Json? board]) async {
    if (busy) return;
    final name = title.text.trim();
    if (board == null && name.isEmpty) {
      setState(() => error = 'Укажите название');
      return;
    }
    setState(() {
      busy = true;
      error = null;
    });
    try {
      if (board == null) {
        await community.request('boards', {
          'title': name,
          'itemId': widget.item,
        });
        if (mounted) title.clear();
      } else {
        final add = !(board['itemIds'] as List).contains(widget.item);
        await community.request('boards/${board['id']}/items/${widget.item}', {
          'action': add ? 'add' : 'remove',
        }, 'PUT');
      }
      community.boards.value++;
      if (mounted) FocusScope.of(context).unfocus();
    } catch (e) {
      if (mounted) error = message(e);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    child: SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * .71,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: inset,
              child: Row(
                children: [
                  const Expanded(child: Text('В подборку', style: serif)),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Готово', style: mono),
                  ),
                ],
              ),
            ),
            Padding(
              padding: inset,
              child: TextField(
                controller: title,
                maxLength: 80,
                onSubmitted: (_) => save(),
                decoration: InputDecoration(
                  hintText: 'Новая личная подборка',
                  hintStyle: mono,
                  counterText: '',
                  suffixIcon: IconButton(
                    tooltip: 'Создать и добавить',
                    icon: const _BoardMark(),
                    onPressed: busy ? null : () => save(),
                  ),
                ),
              ),
            ),
            if (error != null) Text(error!, style: micro),
            Flexible(
              child: AnimatedSize(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: Remote(
                  () => community.request('boards?scope=mine'),
                  listen: community.boards,
                  compact: true,
                  (data) {
                    final mine = rows(data['boards']);
                    return ListView(
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      children: [
                        for (final b in mine)
                          ListTile(
                            enabled: !busy,
                            onTap: () => save(b),
                            leading: SizedBox(
                              width: 44,
                              height: 54,
                              child: DropImage(cover(b)),
                            ),
                            title: Text(b['title'], style: mono),
                            subtitle: Text(
                              b['published'] == true ? 'Публичная' : 'Личная',
                              style: micro.copyWith(color: dim),
                            ),
                            trailing: _BoardMark(
                              selected: (b['itemIds'] as List).contains(
                                widget.item,
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class BoardsIndex extends StatefulWidget {
  const BoardsIndex({super.key});
  @override
  State<BoardsIndex> createState() => _BoardsIndexState();
}

class _BoardsIndexState extends State<BoardsIndex> {
  int index = 0;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Choices(
        const ['Все', 'Редакция', 'Сообщество', 'Топ'],
        index,
        (i) => setState(() => index = i),
      ),
      Expanded(
        child: BoardList(
          const ['all', 'editorial', 'community', 'top'][index],
          key: ValueKey(index),
        ),
      ),
    ],
  );
}

class BoardList extends StatefulWidget {
  final String scope;
  const BoardList(this.scope, {super.key});
  @override
  State<BoardList> createState() => _BoardListState();
}

class _BoardListState extends State<BoardList> {
  List<Json> entries = [];
  bool more = true, busy = false;
  int generation = 0;
  String? error;
  @override
  void initState() {
    super.initState();
    community.boards.addListener(refresh);
    refresh();
  }

  @override
  void dispose() {
    community.boards.removeListener(refresh);
    super.dispose();
  }

  Future<void> refresh() => load(reset: true);
  Future<void> load({bool reset = false}) async {
    if (!reset && busy) return;
    final ticket = ++generation;
    setState(() {
      busy = true;
      error = null;
      if (reset) entries = [];
    });
    try {
      final data = await community.request(
        'boards?scope=${widget.scope}&offset=${entries.length}',
      );
      if (ticket != generation || !mounted) return;
      entries.addAll(rows(data['boards']));
      more = data['more'] == true;
    } catch (e) {
      if (ticket == generation) error = message(e);
    } finally {
      if (ticket == generation && mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      if (busy) return wait;
      if (error != null) return Empty(error!, retry: refresh);
      return Empty(
        widget.scope == 'library'
            ? 'Сохраняйте подборки или добавьте вещь в свою первую подборку'
            : 'Здесь пока нет подборок',
        retry: () => context.go('/search'),
        action: 'НАЙТИ ВЕЩИ',
      );
    }
    return RefreshIndicator(
      onRefresh: refresh,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        itemCount: entries.length + 1,
        itemBuilder: (_, i) {
          if (i == entries.length) {
            return busy
                ? wait
                : more
                ? TextButton(
                    onPressed: load,
                    child: Text(error ?? 'Ещё подборки'),
                  )
                : const SizedBox.shrink();
          }
          return Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: AspectRatio(aspectRatio: 1, child: BoardCover(entries[i])),
          );
        },
      ),
    );
  }
}

// Keep whole category names when a card runs out of lines.
String _visibleTypes(
  BuildContext context,
  List<String> types,
  double width,
  int lines,
) {
  final full = types.join(', ');
  final painter = TextPainter(
    textDirection: Directionality.of(context),
    textScaler: MediaQuery.textScalerOf(context),
    maxLines: lines,
    locale: Localizations.maybeLocaleOf(context),
  );
  final style = DefaultTextStyle.of(context).style
      .merge(narrow.copyWith(height: 1.2, fontWeight: FontWeight.w400));
  bool fits(String value) {
    painter.text = TextSpan(text: value.toUpperCase(), style: style);
    painter.layout(maxWidth: width);
    return !painter.didExceedMaxLines;
  }

  try {
    if (fits(full)) return full;
    var result = types.first;
    for (var i = 1; i < types.length; i++) {
      final candidate = '${types.take(i).join(', ')},…';
      if (!fits(candidate)) break;
      result = candidate;
    }
    return result;
  } finally {
    painter.dispose();
  }
}

class BoardCover extends StatelessWidget {
  final Json board;
  final bool featured;
  final bool showSeason;
  const BoardCover(
    this.board, {
    super.key,
    this.featured = false,
    this.showSeason = false,
  });

  @override
  Widget build(BuildContext context) {
    final url = boardUrl(board);
    final author = (board['author'] as String? ?? '').trim();
    final types = (board['itemTypes'] as List? ?? const [])
        .whereType<String>()
        .map((type) => type.trim())
        .where((type) => type.isNotEmpty)
        .toList();
    final byline = [
      if (url.startsWith('/selection/'))
        'VY'
      else if (author.isNotEmpty)
        author.startsWith('@') ? author : '@$author',
      if (board['published'] == false)
        'Личная'
      else if (showSeason)
        board['season'],
    ].whereType<String>().where((s) => s.isNotEmpty).join(' · ');
    final title = board['title'] ?? board['name'] ?? '';
    return VyPress(
      onTap: () => context.push(url),
      builder: (hot) => VyFrame(
        highlighted: hot,
        idle: silver,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final compact = constraints.maxWidth <= 155;
            final typeLines = compact ? 1 : 2;
            final reserved = featured ? 92.0 : 0.0;
            final textWidth = constraints.maxWidth - reserved - 12;
            return Stack(
              fit: StackFit.expand,
              children: [
                ColoredBox(
                  color: paper,
                  child: DropImage(cover(board), fit: BoxFit.cover),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: reserved,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      VyLabel(title, bold: true, lines: compact ? 2 : 3),
                      if (types.isNotEmpty && textWidth > 0)
                        // Keep the category line distinct from the bold title.
                        // Preserve the user's font scaling and spacing settings.
                        MediaQuery(
                          data: MediaQuery.of(context)
                              .copyWith(boldText: false),
                          child: VyLabel(
                            _visibleTypes(context, types, textWidth, typeLines),
                            lines: typeLines,
                          ),
                        ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: VyLabel(byline),
                        ),
                      ),
                      if (board['hearts'] != null) ...[
                        const SizedBox(width: 8),
                        Container(
                          color: board['saved'] == true ? green : silver,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          child: Row(
                            children: [
                              VyHeart(saved: board['saved'] == true, size: 15),
                              Text(
                                ' ${board['hearts']}',
                                style: mono.copyWith(fontSize: 14, height: 1.3),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class BoardDetail extends StatefulWidget {
  final String kind;
  final int id;
  const BoardDetail(this.kind, this.id, {super.key});
  @override
  State<BoardDetail> createState() => _BoardDetailState();
}

class _BoardDetailState extends State<BoardDetail> {
  bool busy = false;
  @override
  void initState() {
    super.initState();
    if (widget.kind == 'editorial') community.seen('selection', widget.id);
  }

  Future<void> vote(Json b) async {
    if (busy || !await requireAccount(context) || !mounted) return;
    setState(() => busy = true);
    try {
      await community.request('boards/${widget.kind}/${widget.id}/favorite', {
        'action': b['saved'] == true ? 'remove' : 'add',
      }, 'PUT');
      community.boards.value++;
    } catch (e) {
      if (mounted) toast(context, message(e));
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const Header(back: true, title: 'ПОДБОРКА'),
    body: Remote(
      () => community.request('boards/${widget.kind}/${widget.id}'),
      listen: community.boards,
      (b) {
        final items = rows(b['items']);
        final images = [
          cover(b),
          ...((b['gallery'] as List?) ?? []).whereType<String>(),
          for (final x in (b['galleryIds'] ?? []))
            for (final item in items)
              if (item['id'] == x) cover(item),
        ].where((s) => s.isNotEmpty).toSet().toList();
        return ListView(
          padding: const EdgeInsets.only(bottom: 38),
          children: [
            if (images.isNotEmpty)
              AspectRatio(
                aspectRatio: 1,
                child: Gallery(images, fit: BoxFit.cover),
              ),
            Padding(
              padding: inset,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          [
                            b['author'],
                            b['season'],
                          ].whereType<String>().join(' / '),
                          style: micro,
                        ),
                      ),
                      if (b['mine'] == true)
                        TextButton(
                          onPressed: () => showModalBottomSheet<void>(
                            useRootNavigator: true,
                            isScrollControlled: true,
                            context: context,
                            builder: (_) => _BoardEdit(b),
                          ),
                          child: const Text('Изменить', style: mono),
                        )
                      else
                        TextButton.icon(
                          style: TextButton.styleFrom(
                            backgroundColor: b['saved'] == true ? green : null,
                          ),
                          onPressed: busy ? null : () => vote(b),
                          icon: VyHeart(saved: b['saved'] == true, size: 21),
                          label: Text(
                            '${b['hearts']}',
                            style: mono,
                            semanticsLabel: b['saved'] == true
                                ? 'Убрать подборку из избранного'
                                : 'Сохранить подборку в избранное',
                          ),
                        ),
                    ],
                  ),
                  Text(b['title'], style: serif.copyWith(fontSize: 38)),
                  if ((b['description'] ?? '').isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        b['description'],
                        style: serif.copyWith(
                          fontSize: 21,
                          height: 1.22,
                          letterSpacing: 0,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Heading('Вещи', trailing: '[${items.length}]'),
            Goods(items),
            if (b['mine'] == true)
              TextButton(
                onPressed: () => context.go('/search'),
                child: const Text('+ Найти вещи', style: mono),
              ),
          ],
        );
      },
    ),
  );
}

class _BoardEdit extends StatefulWidget {
  final Json b;
  const _BoardEdit(this.b);
  @override
  State<_BoardEdit> createState() => _BoardEditState();
}

class _BoardEditState extends State<_BoardEdit> {
  late final title = TextEditingController(text: widget.b['title']);
  late final text = TextEditingController(text: widget.b['description']);
  late bool publish = widget.b['published'];
  late int? image = widget.b['coverId'];
  String? error;
  bool busy = false;
  @override
  void dispose() {
    title.dispose();
    text.dispose();
    super.dispose();
  }

  Future<void> save() async {
    if (title.text.trim().isEmpty) {
      setState(() => error = 'Укажите название');
      return;
    }
    setState(() => busy = true);
    try {
      await community.request('boards/${widget.b['id']}', {
        'title': title.text.trim(),
        'description': text.text.trim(),
        'visibility': publish ? 'public' : 'private',
        if (image != null) 'coverId': image,
      }, 'PUT');
      community.boards.value++;
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        setState(() {
          error = message(e);
          busy = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    child: SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        16,
        22,
        16,
        MediaQuery.viewInsetsOf(context).bottom + 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: title,
            maxLength: 80,
            decoration: const InputDecoration(labelText: 'Название'),
          ),
          TextField(
            controller: text,
            maxLength: 800,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Идея подборки'),
          ),
          const Text('Обложка', style: mono),
          SizedBox(
            height: 88,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final item in rows(widget.b['items']))
                  InkWell(
                    onTap: () => setState(() => image = item['id']),
                    child: Container(
                      width: 70,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: item['id'] == image
                              ? Colors.black
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: DropImage(cover(item)),
                    ),
                  ),
              ],
            ),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: publish,
            onChanged: (v) => setState(() => publish = v),
            title: const Text('Публичная подборка', style: mono),
          ),
          if (error != null) Text(error!, style: mono),
          FilledButton(
            onPressed: busy ? null : save,
            child: const Text('Сохранить'),
          ),
        ],
      ),
    ),
  );
}
