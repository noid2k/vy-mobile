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
      return ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          SizedBox(
            height: MediaQuery.sizeOf(context).height * .55,
            child: Gallery(
              pictures(item),
              onSwipe: () => community.seen('gallery', productId),
            ),
          ),
          Padding(
            padding: inset,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 10),
                for (final brand in rows(item['designers']))
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () => context.push('/designer/${brand['id']}'),
                          child: Row(
                            children: [
                              Flexible(child: Text(brand['name'], style: mono)),
                              const SizedBox(width: 5),
                              const Icon(
                                CupertinoIcons.arrow_up_right,
                                size: 14,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Reaction(brand['id'], follow: true),
                    ],
                  ),
                Text(item['name'], style: serif),
                const SizedBox(height: 9),
                Text(price(amount(item)), style: serif.copyWith(fontSize: 23)),
                if (sizes.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 14),
                    child: Text("Размеры · ${sizes.join(', ')}", style: mono),
                  ),
                if (url != null && url.scheme == 'https' && url.host.isNotEmpty)
                  TextButton(
                    onPressed: () async {
                      try {
                        if (await launchUrl(
                          url,
                          mode: LaunchMode.externalApplication,
                        )) {
                          return;
                        }
                      } catch (_) {}
                      if (context.mounted) {
                        toast(context, 'Не удалось открыть ссылку');
                      }
                    },
                    child: Text(
                      "Источник · ${source['vendor'] ?? url.host}",
                      style: mono,
                    ),
                  ),
                for (final key in ['description', 'details'])
                  if ((item[key] ?? '').isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: Text(
                        item[key],
                        style: mono.copyWith(height: 1.55),
                      ),
                    ),
              ],
            ),
          ),
          Remote(
            () => community.request('related/$productId'),
            (data) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final board in rows(data['collections']))
                  ListTile(
                    onTap: () => context.push('/selection/${board['id']}'),
                    title: Text(board['name'], style: mono),
                    subtitle: const Text('Подборка', style: micro),
                    leading: SizedBox(
                      width: 48,
                      child: DropImage(cover(board), fit: BoxFit.cover),
                    ),
                    trailing: const Icon(
                      CupertinoIcons.arrow_up_right,
                      size: 18,
                    ),
                  ),
                if (rows(data['similar']).isNotEmpty) ...[
                  const Heading('Другие вещи'),
                  Goods(rows(data['similar'])),
                ],
              ],
            ),
          ),
        ],
      );
    }),
  );
}
