import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vy_mobile/core/theme/app_fonts.dart';

import 'ui.dart';

class EditorialPage extends StatefulWidget {
  const EditorialPage({super.key, required this.kind, required this.id});
  final String kind;
  final int id;
  @override
  State<EditorialPage> createState() => _EditorialPageState();
}

class _EditorialPageState extends State<EditorialPage> {
  late Future<Json> data;
  bool get article => widget.kind == 'article';
  @override
  void initState() {
    super.initState();
    load();
  }

  Timer? read;
  @override
  void dispose() {
    read?.cancel();
    super.dispose();
  }

  void load() {
    data = community.publicData('article/public/${widget.id}').then<Json>((r) {
      if (!mounted) return r as Json;
      read = Timer(const Duration(seconds: 12), () {
        if (mounted &&
            ModalRoute.of(context)?.isCurrent == true &&
            WidgetsBinding.instance.lifecycleState ==
                AppLifecycleState.resumed) {
          community.seen('read', widget.id);
        }
      });
      community.seen(widget.kind, widget.id);
      return r as Json;
    });
  }

  Widget photo(String url) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 14),
    child: AspectRatio(
      aspectRatio: 1.2,
      child: DropImage(url, fit: BoxFit.cover),
    ),
  );
  Widget link(Json item, {bool designer = false}) => ListTile(
    contentPadding: EdgeInsets.zero,
    title: Text(item['name'], style: mono),
    leading: item['image'] == null
        ? null
        : SizedBox(width: 65, child: DropImage(item['image'])),
    subtitle: item['price'] == null
        ? null
        : Text(price(num.tryParse(item['price'].toString()) ?? 0)),
    trailing: const Icon(Icons.north_east),
    onTap: () {
      context.push(
        (designer ? '/designer/' : '/product/') + item['id'].toString(),
      );
    },
  );
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const Header(back: true, title: 'ЖУРНАЛ'),
    body: FutureBuilder<Json>(
      future: data,
      builder: (context, state) {
        if (state.hasError) {
          return Center(
            child: TextButton(
              onPressed: () => setState(load),
              child: const Text('Повторить ↻'),
            ),
          );
        }
        if (!state.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final entry = state.data!;
        final cover = entry[article ? 'previewImage' : 'previewImageUrl'];
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              entry['title'],
              style: const TextStyle(
                fontFamily: AppFonts.wremena,
                fontSize: 36,
                height: 1,
              ),
            ),
            if (cover is String && cover.isNotEmpty) photo(cover),
            if (entry['description'] != null) Text(entry['description']),
            if (entry['designer'] != null)
              link(entry['designer'], designer: true),
            for (final item in entry['items'] ?? []) link(item),
            for (final block in entry['articleBlocks'] ?? []) ...[
              if (block['content'] != null)
                Text(
                  block['content']
                      .toString()
                      .replaceAll(RegExp(r'</p>|<br\s*/?>'), '\n')
                      .replaceAll(RegExp('<[^>]*>'), '')
                      .replaceAll('&nbsp;', ' ')
                      .replaceAll('&amp;', '&'),
                  style: const TextStyle(
                    fontFamily: AppFonts.wremena,
                    fontSize: 21,
                  ),
                ),
              for (final file in block['files'] ?? [])
                photo(file is String ? file : file['url']),
              for (final item in block['items'] ?? []) link(item),
              for (final d in block['designers'] ?? []) link(d, designer: true),
            ],
          ],
        );
      },
    ),
  );
}
