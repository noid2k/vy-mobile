import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vy_mobile/core/theme/app_fonts.dart';

import 'ui.dart';

import 'package:url_launcher/url_launcher.dart';

const defaultTheme = <String, String>{
  'background': '#ffffff',
  'ink': '#000000',
  'accent': '#00ff00',
  'layout': 'spread',
  'font': 'serif',
  'headline': '',
  'cover': '',
};

Color swatch(String hex) =>
    Color(int.parse(hex.replaceFirst('#', 'ff'), radix: 16));

class BrandPage extends StatefulWidget {
  const BrandPage({super.key, required this.designerId});
  final int designerId;
  @override
  State<BrandPage> createState() => _BrandPageState();
}

class _BrandPageState extends State<BrandPage> {
  late Future<Json> data;

  @override
  void initState() {
    super.initState();
    community.seen('designer', widget.designerId);
    load();
  }

  void load() {
    data = community.request('brands/${widget.designerId}');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const Header(back: true, title: 'ДИЗАЙНЕР'),
    body: FutureBuilder<Json>(
      future: data,
      builder: (context, state) {
        if (state.hasError) {
          return Center(
            child: TextButton(
              onPressed: () => setState(load),
              child: Text('${message(state.error!)} ↻'),
            ),
          );
        }
        if (!state.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final brand = state.data!;
        final theme = <String, dynamic>{
          ...defaultTheme,
          ...?brand['theme'] as Json?,
        };
        final bg = swatch(theme['background']),
            ink = swatch(theme['ink']),
            accent = swatch(theme['accent']);
        final items = (brand['items'] as List).cast<Json>();
        final gallery = <dynamic>[
          theme['cover'],
          ...?theme['gallery'],
          ...?brand['photos'],
          brand['cover'],
        ].whereType<String>().where((s) => s.isNotEmpty).toSet().toList();
        if (gallery.isEmpty && items.isNotEmpty) {
          gallery.add(cover(items.first));
        }
        final video = Uri.tryParse(brand['videoUrl'] ?? '');
        final font = switch (theme['font']) {
          'narrow' => AppFonts.arialNarrow,
          'mono' => AppFonts.robotoMono,
          _ => AppFonts.wremena,
        };
        final poster = theme['layout'] == 'poster',
            list = theme['layout'] == 'index';
        final columns = poster || list ? 1 : 2;
        final width =
            (MediaQuery.sizeOf(context).width -
                32 -
                (columns - 1) * ProductTile.gap) /
            columns;
        final display = TextStyle(
          fontFamily: font,
          fontSize: poster ? 48 : 36,
          height: 1,
          color: ink,
        );
        return ColoredBox(
          color: bg,
          child: SafeArea(
            top: false,
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverList.list(
                    children: [
                      if (gallery.isNotEmpty) ...[
                        AspectRatio(
                          aspectRatio: poster
                              ? 0.86
                              : list
                              ? 3
                              : 1.55,
                          child: Gallery(gallery, fit: BoxFit.cover),
                        ),
                        const SizedBox(height: 18),
                      ],
                      Text(
                        brand['name'].toString().toUpperCase(),
                        style: display,
                        textAlign: poster ? TextAlign.center : TextAlign.start,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        [
                              brand['brandType'],
                              brand['origin'],
                              brand['details']?['founded'],
                            ]
                            .whereType<String>()
                            .where((s) => s.isNotEmpty)
                            .join(' / '),
                        style: micro.copyWith(color: ink),
                      ),
                      if (theme['headline'] != '')
                        Text(
                          theme['headline'],
                          style: display.copyWith(fontSize: 24),
                        ),
                      if (brand['bio'] != '')
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          child: Text(
                            brand['bio'],
                            style: mono.copyWith(color: ink, height: 1.5),
                          ),
                        ),
                      ColoredBox(
                        color: Colors.white,
                        child: Reaction(widget.designerId, follow: true),
                      ),
                      for (final b in rows(brand['collections']))
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          onTap: () => context.push('/selection/${b['id']}'),
                          leading: SizedBox(
                            width: 48,
                            child: DropImage(cover(b), fit: BoxFit.cover),
                          ),
                          title: Text(
                            b['name'],
                            style: mono.copyWith(color: ink),
                          ),
                          subtitle: Text(
                            'Подборка',
                            style: micro.copyWith(color: ink),
                          ),
                          trailing: Icon(
                            Icons.north_east,
                            size: 17,
                            color: ink,
                          ),
                        ),
                      if (video != null &&
                          video.scheme == 'https' &&
                          video.host.isNotEmpty)
                        TextButton(
                          onPressed: () async {
                            try {
                              if (await launchUrl(
                                video,
                                mode: LaunchMode.externalApplication,
                              )) {
                                return;
                              }
                            } catch (_) {}
                            if (context.mounted) {
                              toast(context, 'Не удалось открыть видео');
                            }
                          },
                          child: Text(
                            'Видео',
                            style: mono.copyWith(color: ink),
                          ),
                        ),
                      if ((theme['moodboard'] ?? []).isNotEmpty)
                        AspectRatio(
                          aspectRatio: 1.4,
                          child: Gallery(
                            (theme['moodboard'] as List).cast<String>(),
                            fit: BoxFit.cover,
                          ),
                        ),
                      const SizedBox(height: 16),
                      Container(
                        color: brand['theme'] == null ? Colors.black : accent,
                        padding: const EdgeInsets.all(6),
                        child: Text(
                          'ВЕЩИ   [ ${items.length} ]',
                          style: mono.copyWith(
                            color:
                                brand['theme'] != null &&
                                    accent.computeLuminance() > 0.179
                                ? Colors.black
                                : Colors.white,
                          ),
                        ),
                      ),
                      if (items.isEmpty)
                        Text(
                          'Скоро здесь появится первая вещь.',
                          style: mono.copyWith(color: ink),
                        ),
                    ],
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      mainAxisExtent: list
                          ? 92
                          : ProductTile.extent(context, width),
                      crossAxisSpacing: ProductTile.gap,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: items.length,
                    itemBuilder: (_, index) {
                      final item = items[index];
                      if (!list) {
                        return ProductTile({
                          ...item,
                          'brand': {'name': brand['name']},
                        }, ink: ink);
                      }
                      return VyPress(
                        onTap: () => openProduct(context, item),
                        builder: (hot) => VyFrame(
                          highlighted: hot,
                          child: Row(
                            children: [
                              SizedBox(
                                width: 85,
                                child: DropImage(cover(item)),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item['name'].toString().toUpperCase(),
                                      style: narrow.copyWith(
                                        color: hot ? red : ink,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      price(amount(item)),
                                      style: serif.copyWith(
                                        fontSize: 18,
                                        color: hot ? red : ink,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
