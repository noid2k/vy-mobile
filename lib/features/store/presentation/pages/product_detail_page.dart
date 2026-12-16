import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vy_mobile/features/community/boards.dart';
import 'package:vy_mobile/features/community/ui.dart';

class ProductDetailPage extends StatelessWidget {
  final int productId;
  const ProductDetailPage({super.key, required this.productId});

  Future<Json> load() async {
    final item = await community.publicData('items/$productId') as Json;
    community.seen('open', productId);
    return item;
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: Header(
      back: true,
      actions: [Reaction(productId), AddToBoardButton(productId)],
    ),
    body: Remote(load, (item) {
      final sizes = (item['sizing'] as String? ?? '')
          .split(',')
          .map((v) => v.trim())
          .where((v) => v.isNotEmpty)
          .toSet();
      final source = item['source'];
      final url = Uri.tryParse(source?['link'] ?? '');
      final vendor = (source?['vendor'] as String? ?? '').trim();
      final brands = rows(item['designers']);
      final type = (item['type'] as String? ?? '').trim();
      final copy = [item['description'], item['details']]
          .whereType<String>()
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toSet();
      return ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          Padding(
            padding: inset,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final brand in brands)
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () => context.push('/designer/${brand['id']}'),
                          child: Row(
                            children: [
                              Flexible(
                                child: Text(
                                  brand['name'].toString().toUpperCase(),
                                  style: narrow.copyWith(
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 5),
                              const Icon(
                                CupertinoIcons.arrow_up_right,
                                size: 16,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Reaction(brand['id'], follow: true),
                    ],
                  ),
                ProductName(item['name'], lines: null),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: MediaQuery.sizeOf(context).height * .55,
            child: Gallery(
              pictures(item),
              onSwipe: () => community.seen('gallery', productId),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: inset,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (type.isNotEmpty)
                  _fact(
                    'ТИП',
                    ProductName(type, lines: null, align: TextAlign.end),
                  ),
                _fact('ЦЕНА', Text(price(amount(item)), style: _body)),
                if (sizes.isNotEmpty)
                  _fact(
                    'РАЗМЕРЫ',
                    Wrap(
                      alignment: WrapAlignment.end,
                      spacing: 4,
                      runSpacing: 4,
                      children: [
                        for (final size in sizes)
                          Container(
                            color: Colors.black,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            child: Text(
                              size,
                              style: mono.copyWith(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                for (final text in copy)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(text, style: _body),
                  ),
                if (url != null && url.scheme == 'https' && url.host.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: _SourceButton(
                      url,
                      vendor.isEmpty ? url.host : vendor,
                    ),
                  ),
              ],
            ),
          ),
          Remote(() => community.request('related/$productId'), (data) {
            final boards = rows(data['collections']);
            final similar = rows(data['similar']);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (boards.isNotEmpty) ...[
                  const Heading('В подборках'),
                  Padding(
                    padding: inset,
                    child: LayoutBuilder(
                      builder: (_, constraints) {
                        final columns = ProductTile.columns(
                          constraints.maxWidth,
                        );
                        final side =
                            (constraints.maxWidth -
                                ProductTile.gap * (columns - 1)) /
                            columns;
                        return Wrap(
                          spacing: ProductTile.gap,
                          runSpacing: ProductTile.gap,
                          children: [
                            for (final board in boards)
                              SizedBox(
                                width: boards.length == 1
                                    ? constraints.maxWidth
                                    : side,
                                height: side,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    BoardCover(board),
                                    if (board['hearts'] == null)
                                      const Positioned(
                                        right: 0,
                                        bottom: 0,
                                        child: IgnorePointer(
                                          child: ColoredBox(
                                            color: silver,
                                            child: Padding(
                                              padding: EdgeInsets.all(4),
                                              child: Icon(
                                                CupertinoIcons.arrow_up_right,
                                                size: 18,
                                                color: Colors.black,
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
                      },
                    ),
                  ),
                ],
                if (similar.isNotEmpty) ...[
                  const Heading('Другие вещи'),
                  Goods(similar),
                ],
              ],
            );
          }),
        ],
      );
    }),
  );

  static final _body = serif.copyWith(
    fontSize: 18,
    height: 1.2,
    letterSpacing: -.72,
  );
  Widget _fact(String label, Widget value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        Text(label, style: narrow),
        const SizedBox(width: 12),
        Expanded(
          child: Align(alignment: Alignment.centerRight, child: value),
        ),
      ],
    ),
  );
}

class _SourceButton extends StatelessWidget {
  const _SourceButton(this.url, this.vendor);
  final Uri url;
  final String vendor;

  Future<void> _open(BuildContext context) async {
    try {
      if (await launchUrl(url, mode: LaunchMode.externalApplication)) return;
    } catch (_) {}
    if (context.mounted) toast(context, 'Не удалось открыть ссылку');
  }

  @override
  Widget build(BuildContext context) => TextButton(
    style: TextButton.styleFrom(
      backgroundColor: green,
      foregroundColor: Colors.black,
      minimumSize: const Size(0, 48),
      shape: const RoundedRectangleBorder(),
    ),
    onPressed: () => _open(context),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            'ПЕРЕЙТИ В ${vendor.toUpperCase()}',
            textAlign: TextAlign.center,
            style: mono.copyWith(fontSize: 14),
          ),
        ),
        const SizedBox(width: 8),
        const Icon(CupertinoIcons.arrow_up_right, size: 18),
      ],
    ),
  );
}
