import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:vy_mobile/core/di/injection.dart';
import 'package:vy_mobile/features/designers/data/datasources/designers_remote_datasource.dart';
import 'package:vy_mobile/features/designers/domain/entities/designer.dart';

class DesignerDetailPage extends StatefulWidget {
  final int designerId;

  const DesignerDetailPage({super.key, required this.designerId});

  @override
  State<DesignerDetailPage> createState() => _DesignerDetailPageState();
}

class _DesignerDetailPageState extends State<DesignerDetailPage> {
  late Future<Designer> _designerFuture;

  @override
  void initState() {
    super.initState();
    _designerFuture =
        getIt<DesignersRemoteDatasource>().getDesigner(widget.designerId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<Designer>(
        future: _designerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final designer = snapshot.data!;
          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 300,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    designer.name.toUpperCase(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  background: designer.files.isNotEmpty
                      ? CachedNetworkImage(
                          imageUrl: designer.files.first.url,
                          fit: BoxFit.cover,
                        )
                      : Container(color: Colors.grey[300]),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(20),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    if (designer.originCountry != null ||
                        designer.originYear != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Row(
                          children: [
                            if (designer.originCountry != null)
                              Chip(label: Text(designer.originCountry!)),
                            if (designer.originYear != null) ...[
                              const SizedBox(width: 8),
                              Chip(label: Text('Est. ${designer.originYear}')),
                            ],
                          ],
                        ),
                      ),
                    if (designer.bio != null && designer.bio!.isNotEmpty)
                      Text(
                        designer.bio!,
                        style: const TextStyle(fontSize: 15, height: 1.6),
                      ),
                    if (designer.files.length > 1) ...[
                      const SizedBox(height: 24),
                      const Text(
                        'GALLERY',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...designer.files.skip(1).map(
                            (file) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: CachedNetworkImage(
                                  imageUrl: file.url,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                    ],
                  ]),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
