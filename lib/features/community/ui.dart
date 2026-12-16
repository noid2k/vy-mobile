import 'dart:math' as math;

import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:vy_mobile/core/routing/swipe_back.dart';
import 'package:vy_mobile/core/theme/app_fonts.dart';

import 'community.dart';
import 'accents.dart';
export 'accents.dart';
export 'community.dart';

const paper = Color(0xfff3f3f1);
const dim = Color(0xff666666);
const gutter = 16.0;
const inset = EdgeInsets.symmetric(horizontal: gutter);
const serif = TextStyle(
  fontFamily: AppFonts.wremena,
  fontSize: 32,
  height: 1.04,
  letterSpacing: -.75,
  color: Colors.black,
);
const micro = TextStyle(
  fontFamily: AppFonts.robotoMono,
  fontSize: 11.5,
  height: 1.25,
  letterSpacing: -.35,
  color: Colors.black,
);
const line = Divider(height: 1, thickness: .65, color: Color(0xffd5d5d5));
const wait = Center(
  child: SizedBox.square(
    dimension: 22,
    child: CircularProgressIndicator(strokeWidth: 1.6, color: Colors.black),
  ),
);

List<Json> rows(dynamic list) =>
    (list as List? ?? []).whereType<Json>().toList();
num amount(Json item) => num.tryParse('${item['price']}') ?? 0;
Json? designer(Json item) =>
    item['brand'] as Json? ?? rows(item['designers']).firstOrNull;
List<String> pictures(Json item) =>
    <dynamic>[
          item['image'],
          item['previewImage'],
          ...?item['images'],
          ...?item['photos'],
          ...rows(item['files']).map((f) => f['url']),
          item['fallbackImage'],
        ]
        .map((e) => e is Map ? e['src'] ?? e['url'] : e)
        .whereType<String>()
        .where((s) => s.isNotEmpty)
        .toSet()
        .toList();
String cover(Json item) => pictures(item).firstOrNull ?? '';
void toast(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(text, style: mono.copyWith(color: Colors.white)),
        duration: const Duration(seconds: 2),
      ),
    );
}

void openProduct(BuildContext context, Json item) =>
    context.push('/product/${item['id']}');
String boardUrl(Json b) =>
    b['kind'] == 'community' || '${b['link']}'.startsWith('/boards/')
    ? '/board/${b['id']}'
    : '/selection/${b['id']}';

class Header extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? titleWidget;
  final bool back;
  final List<Widget>? actions;
  const Header({
    super.key,
    this.title,
    this.titleWidget,
    this.back = false,
    this.actions,
  });
  @override
  Size get preferredSize => const Size.fromHeight(56);
  @override
  Widget build(BuildContext context) => SafeArea(
    bottom: false,
    child: SizedBox(
      height: 56,
      child: Row(
        children: [
          if (back)
            IconButton(
              tooltip: 'Назад',
              onPressed: () =>
                  context.canPop() ? context.pop() : context.go('/explore'),
              icon: const Icon(CupertinoIcons.arrow_left, size: 23),
            )
          else
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 12),
              child: SvgPicture.asset(
                'assets/logo.svg',
                height: 33,
                semanticsLabel: 'VY',
              ),
            ),
          Expanded(
            child:
                titleWidget ??
                Text(
                  title ?? '',
                  style: micro.copyWith(fontSize: 13),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
          ),
          ...?actions,
          if (actions == null)
            IconButton(
              tooltip: 'Избранное',
              onPressed: () => context.push('/library'),
              icon: const VyHeart(),
            ),
          const SizedBox(width: 5),
        ],
      ),
    ),
  );
}

class Choices extends StatelessWidget {
  final List<String> options;
  final int selected;
  final ValueChanged<int> choose;
  const Choices(this.options, this.selected, this.choose, {super.key});
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 46,
    child: LayoutBuilder(
      builder: (_, constraints) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: inset,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: math.max(0, constraints.maxWidth - 32),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (int i = 0; i < options.length; i++) ...[
                if (i != 0) const SizedBox(width: 4),
                Semantics(
                  selected: i == selected,
                  button: true,
                  child: VyPress(
                    onTap: () => choose(i),
                    builder: (hot) => Center(
                      child: Container(
                        color: i == selected
                            ? green
                            : hot
                            ? Colors.black
                            : Colors.transparent,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 4,
                        ),
                        child: Text(
                          options[i].toUpperCase(),
                          style: micro.copyWith(
                            fontSize: 12,
                            color: hot && i != selected
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    ),
  );
}

class Heading extends StatelessWidget {
  final String label;
  final VoidCallback? open;
  final String? trailing;
  const Heading(this.label, {this.open, this.trailing, super.key});
  @override
  Widget build(BuildContext context) {
    Widget strip(bool hot) {
      final color = hot ? green : Colors.white;
      final style = mono.copyWith(
        color: color,
        fontSize: 14,
        height: 18 / 14,
        letterSpacing: -.56,
      );
      return Container(
        color: Colors.black,
        padding: inset,
        constraints: const BoxConstraints(minHeight: 23),
        child: Row(
          children: [
            Expanded(child: Text(label.toUpperCase(), style: style)),
            if (trailing != null) Text(trailing!, style: style),
            if (open != null)
              Icon(CupertinoIcons.arrow_up_right, color: color, size: 16),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 5),
      child: open == null
          ? strip(false)
          : VyPress(
              onTap: open!,
              builder: (hot) =>
                  SizedBox(height: 48, child: Center(child: strip(hot))),
            ),
    );
  }
}

class Empty extends StatelessWidget {
  final String text;
  final VoidCallback? retry;
  final String action;
  const Empty(this.text, {this.retry, this.action = 'ПОВТОРИТЬ', super.key});
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            textAlign: TextAlign.center,
            style: serif.copyWith(fontSize: 24),
          ),
          if (retry != null)
            TextButton(
              onPressed: retry,
              child: Text(action, style: mono),
            ),
        ],
      ),
    ),
  );
}

class Remote extends StatefulWidget {
  const Remote(
    this.fetch,
    this.content, {
    super.key,
    this.listen,
    this.compact = false,
  });
  final bool compact;
  final Future<Json> Function() fetch;
  final Widget Function(Json) content;
  final Listenable? listen;
  @override
  State<Remote> createState() => _RemoteState();
}

class _RemoteState extends State<Remote> {
  late Future<Json> data;
  void load() {
    final next = widget.fetch();
    setState(() {
      data = next;
    });
  }

  @override
  void initState() {
    super.initState();
    widget.listen?.addListener(load);
    data = widget.fetch();
  }

  @override
  void dispose() {
    widget.listen?.removeListener(load);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<Json>(
    future: data,
    builder: (_, state) {
      if (state.connectionState != ConnectionState.done) {
        if (!widget.compact) return wait;
        if (!state.hasData) return const SizedBox(height: 24, child: wait);
      }
      if (state.hasError) {
        final error = Empty(message(state.error!), retry: load);
        return widget.compact ? SingleChildScrollView(child: error) : error;
      }
      if (widget.compact) {
        // Keep the list and scroll position while refreshing its checkmarks.
        return IgnorePointer(
          ignoring: state.connectionState != ConnectionState.done,
          child: widget.content(state.data!),
        );
      }
      return widget.content(state.data!);
    },
  );
}

class Gallery extends StatefulWidget {
  final List<String> urls;
  final BoxFit fit;
  final VoidCallback? onTap, onSwipe, ready;
  final ValueChanged<int>? onPage;
  const Gallery(
    this.urls, {
    super.key,
    this.fit = BoxFit.contain,
    this.onTap,
    this.onSwipe,
    this.ready,
    this.onPage,
  });
  @override
  State<Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<Gallery> {
  int index = 0;
  @override
  Widget build(BuildContext context) => ColoredBox(
    color: paper,
    child: Stack(
      fit: StackFit.expand,
      children: [
        if (widget.urls.isEmpty)
          const Center(child: Icon(CupertinoIcons.photo, color: dim))
        else
          PageView.builder(
            key: PageStorageKey(widget.urls.first),
            controller: controller,
            itemCount: widget.urls.length,
            onPageChanged: (i) {
              setState(() => index = i);
              widget.onSwipe?.call();
              widget.onPage?.call(i);
            },
            itemBuilder: (_, i) {
              final image = DropImage(
                widget.urls[i],
                fit: widget.fit,
                ready: i == 0 ? widget.ready : null,
              );
              final photo = widget.onTap == null
                  ? image
                  : VyPress(
                      onTap: widget.onTap!,
                      builder: (hot) => VyFrame(highlighted: hot, child: image),
                    );
              // A right drag on the first photo has no previous photo to reveal.
              return i == 0 && index == 0 ? SwipeBack(child: photo) : photo;
            },
          ),
        if (widget.urls.length > 1)
          Positioned(
            top: 10,
            right: 10,
            child: Stars(widget.urls.length, index, controller: controller),
          ),
      ],
    ),
  );
  final controller = PageController(keepPage: false);
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}

class Stars extends StatefulWidget {
  final int count, index;
  final PageController controller;
  const Stars(this.count, this.index, {required this.controller, super.key});
  @override
  State<Stars> createState() => _StarsState();
}

class _StarsState extends State<Stars> {
  late double step = widget.index.toDouble();
  @override
  void didUpdateWidget(Stars oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.count != oldWidget.count) {
      step = widget.index.toDouble();
    } else {
      final forward = (widget.index - oldWidget.index) % widget.count;
      step += forward > widget.count / 2 ? forward - widget.count : forward;
    }
  }

  void select(int target) {
    final pager = widget.controller;
    if (!pager.hasClients) return;
    if (MediaQuery.disableAnimationsOf(context) ||
        (target - widget.index).abs() > 1) {
      pager.jumpToPage(target);
    } else {
      pager.animateToPage(
        target,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final n = widget.count;
    final radius = (27.0 + (n - 6) * 2).clamp(27.0, 37.0);
    final side = 2 * radius + 24;
    return Semantics(
      label: 'Фото ${widget.index + 1} из $n',
      button: true,
      onIncrease: () => select((widget.index + 1) % n),
      onDecrease: () => select((widget.index - 1) % n),
      onTap: () => select((widget.index + 1) % n),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: (details) {
            final offset = details.localPosition - Offset(side / 2, side / 2);
            select(
              offset.distance < radius * .55
                  ? (widget.index + 1) % n
                  : ((offset.direction + math.pi / 2) * n / (2 * math.pi))
                            .round() %
                        n,
            );
          },
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: step / n),
            curve: const Cubic(.22, .61, .36, 1),
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 360),
            builder: (_, turn, child) => CustomPaint(
              size: Size.square(side),
              painter: _Stars(n, turn, radius),
            ),
          ),
        ),
      ),
    );
  }
}

class _Stars extends CustomPainter {
  final int count;
  final double turn, radius;
  _Stars(this.count, this.turn, this.radius);
  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final pen = Paint()
      ..color = Colors.white
      ..blendMode = BlendMode.difference
      ..strokeWidth = .8;
    canvas.drawLine(
      center - const Offset(9, 0),
      center + const Offset(9, 0),
      pen,
    );
    canvas.drawLine(
      center - const Offset(0, 9),
      center + const Offset(0, 9),
      pen,
    );
    final outer = math.min(12.0, radius * math.sin(math.pi / count) * .96);
    void star(double position) {
      final a = 2 * math.pi * position - math.pi / 2;
      final c = center + Offset.fromDirection(a, radius);
      final path = Path();
      for (var k = 0; k < 10; k++) {
        final p =
            c +
            Offset.fromDirection(
              a + k * math.pi / 5,
              outer * (k.isEven ? 1 : .382),
            );
        if (k == 0) {
          path.moveTo(p.dx, p.dy);
        } else {
          path.lineTo(p.dx, p.dy);
        }
      }
      canvas.drawPath(path..close(), pen);
    }

    for (var i = 0; i < count; i++) {
      star(i / count);
    }
    pen
      ..blendMode = BlendMode.srcOver
      ..color = blue;
    star(turn);
  }

  @override
  bool shouldRepaint(_Stars old) => old.turn != turn || old.count != count;
}

Future<bool> requireAccount(BuildContext context) async {
  if (await community.authenticated) return context.mounted;
  if (context.mounted) await context.push('/signin');
  return context.mounted && community.signedIn;
}

class VyHeart extends StatelessWidget {
  const VyHeart({super.key, this.saved = false, this.size = 24});
  final bool saved;
  final double size;

  @override
  Widget build(BuildContext context) => Icon(
    saved ? CupertinoIcons.heart_fill : CupertinoIcons.heart,
    size: size * .85,
    color: Colors.black,
  );
}

class Reaction extends StatelessWidget {
  final int id;
  final bool follow;
  final bool compact;
  const Reaction(
    this.id, {
    super.key,
    this.follow = false,
    this.compact = false,
  });
  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: community.reactions,
    builder: (_, value, child) {
      final active = (follow ? community.following : community.liked).contains(
        id,
      );
      Future<void> tap() async {
        if (!await requireAccount(context)) return;
        try {
          await community.toggle(
            follow ? 'follow' : 'like',
            id,
            desired: !active,
          );
        } catch (e) {
          if (context.mounted) toast(context, message(e));
        }
      }

      return follow
          ? TextButton(
              style: TextButton.styleFrom(
                backgroundColor: active ? green : null,
                minimumSize: const Size(44, 24),
                padding: const EdgeInsets.symmetric(horizontal: 6),
              ),
              onPressed: tap,
              child: Text(
                active ? '✓ ПОДПИСКА' : '+ ПОДПИСАТЬСЯ',
                style: micro.copyWith(fontSize: 12.5),
              ),
            )
          : IconButton(
              style: IconButton.styleFrom(
                backgroundColor: active ? green : Colors.white,
                padding: const EdgeInsets.all(4),
                minimumSize: compact
                    ? const Size.square(32)
                    : const Size.square(40),
              ),
              tooltip: active ? 'Убрать из избранного' : 'В избранное',
              onPressed: tap,
              icon: VyHeart(saved: active),
            );
    },
  );
}

class Goods extends StatelessWidget {
  const Goods(this.items, {super.key});
  final List<Json> items;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (_, c) {
      final cols = ProductTile.columns(c.maxWidth);
      final width =
          (c.maxWidth - gutter * 2 - ProductTile.gap * (cols - 1)) / cols;
      return Padding(
        padding: inset,
        child: Wrap(
          spacing: ProductTile.gap,
          runSpacing: 20,
          children: [
            for (final item in items)
              SizedBox(width: width, child: ProductTile(item)),
          ],
        ),
      );
    },
  );
}

class ProductName extends StatelessWidget {
  const ProductName(
    this.name, {
    super.key,
    this.color = Colors.black,
    this.align = TextAlign.start,
    this.lines = 2,
  });
  final String name;
  final Color color;
  final TextAlign align;
  final int? lines;

  @override
  Widget build(BuildContext context) => MediaQuery(
    // Preserve the brand/name contrast without disabling text scaling.
    data: MediaQuery.of(context).copyWith(boldText: false),
    child: Text(
      name.toUpperCase(),
      textAlign: align,
      maxLines: lines,
      overflow: lines == null ? TextOverflow.visible : TextOverflow.ellipsis,
      style: narrow.copyWith(color: color, fontWeight: FontWeight.w400),
    ),
  );
}

class ProductTile extends StatelessWidget {
  final Json item;
  final Color ink;
  const ProductTile(this.item, {super.key, this.ink = Colors.black});
  static const ratio = 185 / 248;
  static const gap = 16.0;
  static int columns(double width) => (width ~/ 210).clamp(2, 5);
  static double extent(BuildContext context, double width) {
    final scaler = MediaQuery.textScalerOf(context);
    return width / ratio +
        12 +
        (scaler.scale(14) * 1.15).ceil() * 2 +
        (scaler.scale(18) * 1.2).ceil();
  }

  @override
  Widget build(BuildContext context) {
    final designers = rows(item['designers'])
        .map((d) => d['name'])
        .whereType<String>()
        .join(', ');
    final label = designers.isEmpty
        ? (designer(item)?['name'] ?? '')
        : designers;
    return VyPress(
      onTap: () => openProduct(context, item),
      builder: (hot) {
        final color = hot ? red : ink;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AspectRatio(
              aspectRatio: ratio,
              child: VyFrame(
                highlighted: hot,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    DropImage(cover(item), fit: BoxFit.cover),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Reaction(item['id'], compact: true),
                    ),
                    if (label.isNotEmpty)
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: VyMark(
                          label.toUpperCase(),
                          background: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 1,
                          ),
                          lines: 2,
                          align: TextAlign.center,
                          style: narrow.copyWith(
                            fontWeight: FontWeight.bold,
                            color: hot ? red : Colors.black,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 2),
            ProductName(item['name'], color: color, align: TextAlign.center),
            const SizedBox(height: 4),
            Text(
              price(amount(item)),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: serif.copyWith(
                color: color,
                fontSize: 18,
                height: 1.2,
                letterSpacing: -.72,
              ),
            ),
          ],
        );
      },
    );
  }
}
