import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vy_mobile/features/home/presentation/bloc/home_cubit.dart';
import 'package:vy_mobile/features/home/presentation/bloc/home_state.dart';
import 'package:vy_mobile/features/home/presentation/widgets/carousel_section.dart';
import 'package:vy_mobile/features/home/presentation/widgets/dashed_border.dart';

// Design-matching colors from the Vue HomeView
const _kGreen = Color(0xFF00FF00);
const _kBlogBlue = Color(0xFF2100FF);
const _kSelectionGray = Color(0xFFD9D9D9);

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is HomeError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 48, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(state.message),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.read<HomeCubit>().loadHomePage(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }
          if (state is HomeLoaded) {
            return _HomeContent(page: state.homePage);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _HomeContent extends StatefulWidget {
  final dynamic page;
  const _HomeContent({required this.page});

  @override
  State<_HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<_HomeContent> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: _scrollController,
      padding: EdgeInsets.zero,
      children: [
        // Hero section removed - now used in splash screen

        // About / Intro section
        if (widget.page.about != null) _AboutSection(about: widget.page.about!),

        // Dynamic sections
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: _SectionsGrid(sections: widget.page.sections),
        ),

        // Bottom image
        if (widget.page.bottomImage != null &&
            widget.page.bottomImage!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: CachedNetworkImage(
              imageUrl: widget.page.bottomImage!,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
      ],
    );
  }
}

// ============================================================
// About Section — large text with inline badge
// ============================================================
class _AboutSection extends StatelessWidget {
  final Map<String, dynamic> about;
  const _AboutSection({required this.about});

  @override
  Widget build(BuildContext context) {
    final badge = about['badge'] as String?;
    final text = about['text'] as String? ?? '';

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          const Text(
            'About ',
            style: TextStyle(
              fontSize: 40,
              fontFamily: 'Arial Narrow',
              fontWeight: FontWeight.w400,
              height: 1.0,
              letterSpacing: -0.4,
            ),
          ),
          if (badge != null && badge.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: CachedNetworkImage(imageUrl: badge, height: 40),
            ),
          Text(
            text,
            style: const TextStyle(
              fontSize: 40,
              fontFamily: 'Arial Narrow',
              fontWeight: FontWeight.w400,
              height: 1.0,
              letterSpacing: -0.4,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// Sections Grid — renders all dynamic sections
// ============================================================
class _SectionsGrid extends StatelessWidget {
  final List<dynamic> sections;
  const _SectionsGrid({required this.sections});

  @override
  Widget build(BuildContext context) {
    final enabled = sections.where((s) => s.isEnabled).toList();

    // Full-width types break the 2-column flow
    const fullWidthTypes = {'selections', 'raw_text', 'collection', 'store'};

    final List<Widget> children = [];
    int i = 0;
    while (i < enabled.length) {
      final section = enabled[i];
      final type = section.type as String;

      if (fullWidthTypes.contains(type)) {
        children.add(_buildSection(context, section));
        i++;
      } else {
        // half-width: pair up two sections side by side (no pairing on mobile — just stack)
        children.add(_buildSection(context, section));
        i++;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (int j = 0; j < children.length; j++) ...[
          children[j],
          if (j < children.length - 1) const SizedBox(height: 20),
        ],
      ],
    );
  }

  Widget _buildSection(BuildContext context, dynamic section) {
    final type = section.type as String;
    final data = section.data as Map<String, dynamic>;

    switch (type) {
      case 'carousel':
      case 'ig':
        return _CarouselSectionWidget(data: data);
      case 'designers':
        return _DesignersSection(data: data);
      case 'blog':
        return _BlogSection(data: data);
      case 'selections':
        return _SelectionsSection(data: data);
      case 'raw_text':
        return _RawTextSection(data: data);
      case 'collection':
        return _CollectionSection(data: data);
      case 'store':
        return _StoreSection(data: data);
      default:
        return const SizedBox.shrink();
    }
  }
}

// ============================================================
// Carousel wrapper
// ============================================================
class _CarouselSectionWidget extends StatelessWidget {
  final Map<String, dynamic> data;
  const _CarouselSectionWidget({required this.data});

  @override
  Widget build(BuildContext context) {
    return CarouselSection(
      images: (data['images'] as List?) ?? [],
      text: data['text'] as String?,
    );
  }
}

// ============================================================
// Designers Section — black label, 2-col grid, green name tag
// ============================================================
class _DesignersSection extends StatelessWidget {
  final Map<String, dynamic> data;
  const _DesignersSection({required this.data});

  @override
  Widget build(BuildContext context) {
    final label = data['label'] as String? ?? 'DESIGNERS';
    final items = (data['items'] as List?) ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Label bar — full bleed
        Transform.translate(
          offset: const Offset(-20, 0),
          child: Container(
            width: MediaQuery.of(context).size.width,
            color: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 1),
            child: Text(
              label.toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontFamily: 'Roboto Mono',
                letterSpacing: -0.56,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        // 2-column grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 1,
          ),
          itemCount: items.length,
          itemBuilder: (context, i) {
            final item = items[i] as Map<String, dynamic>;
            final image = item['image'] as String? ?? '';
            final name = item['name'] as String? ?? '';
            return GestureDetector(
              onTap: () => context.push('/designer/${item['id'] ?? name}'),
              child: DashedBorder(
                color: _kGreen,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (image.isNotEmpty)
                      CachedNetworkImage(imageUrl: image, fit: BoxFit.cover),
                    // Green name tag (top-left)
                    Positioned(
                      top: 0,
                      left: 0,
                      child: Container(
                        color: _kGreen,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 1,
                        ),
                        child: Text(
                          name.toUpperCase(),
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Arial Narrow',
                            height: 1.2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

// ============================================================
// Blog Section — black label, stacked cards, blue overlay
// ============================================================
class _BlogSection extends StatelessWidget {
  final Map<String, dynamic> data;
  const _BlogSection({required this.data});

  @override
  Widget build(BuildContext context) {
    final label = data['label'] as String? ?? 'BLOG';
    final items = (data['items'] as List?) ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Label bar — full bleed
        Transform.translate(
          offset: const Offset(-20, 0),
          child: Container(
            width: MediaQuery.of(context).size.width,
            color: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 1),
            child: Text(
              label.toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontFamily: 'Roboto Mono',
                letterSpacing: -0.56,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        for (final item in items) ...[
          _BlogCard(item: item as Map<String, dynamic>),
          const SizedBox(height: 20),
        ],
      ],
    );
  }
}

class _BlogCard extends StatelessWidget {
  final Map<String, dynamic> item;
  const _BlogCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final image = item['image'] as String? ?? '';
    final title = item['title'] as String? ?? '';
    final excerpt = item['excerpt'] as String? ?? '';

    return GestureDetector(
      onTap: () => context.push('/article/${item['id']}'),
      child: DashedBorder(
        color: _kBlogBlue,
        child: AspectRatio(
          aspectRatio: 430 / 437,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (image.isNotEmpty)
                CachedNetworkImage(imageUrl: image, fit: BoxFit.cover),
              // Title + excerpt overlay (top-left, blue bg)
              Positioned(
                top: 0,
                left: 0,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.7,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (title.isNotEmpty)
                        Container(
                          color: _kBlogBlue,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 1,
                          ),
                          child: Text(
                            title.toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontFamily: 'Arial Narrow',
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                            ),
                          ),
                        ),
                      if (excerpt.isNotEmpty)
                        Container(
                          color: _kBlogBlue,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 1,
                          ),
                          child: Text(
                            excerpt,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontFamily: 'Arial Narrow',
                              fontWeight: FontWeight.w400,
                              height: 1.2,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// Selections Section — full width, black label, 2-col grid
// ============================================================
class _SelectionsSection extends StatelessWidget {
  final Map<String, dynamic> data;
  const _SelectionsSection({required this.data});

  @override
  Widget build(BuildContext context) {
    final label = data['label'] as String? ?? 'SELECTIONS';
    final items = (data['items'] as List?) ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Label bar — full bleed
        Transform.translate(
          offset: const Offset(-20, 0),
          child: Container(
            width: MediaQuery.of(context).size.width,
            color: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 1),
            child: Text(
              label.toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontFamily: 'Roboto Mono',
                letterSpacing: -0.56,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        // 2-column grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 1,
          ),
          itemCount: items.length,
          itemBuilder: (context, i) {
            final item = items[i] as Map<String, dynamic>;
            final image = item['image'] as String? ?? '';
            final title = item['title'] as String? ?? '';
            return GestureDetector(
              onTap: () => context.push('/selection/${item['id']}'),
              child: DashedBorder(
                color: _kGreen,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (image.isNotEmpty)
                      CachedNetworkImage(imageUrl: image, fit: BoxFit.cover),
                    // Gray title overlay (top-left)
                    if (title.isNotEmpty)
                      Positioned(
                        top: 0,
                        left: 0,
                        child: Container(
                          color: _kSelectionGray,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 1,
                          ),
                          child: Text(
                            title.toUpperCase(),
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontFamily: 'Arial Narrow',
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

// ============================================================
// Raw Text Section — full width, large text
// ============================================================
class _RawTextSection extends StatelessWidget {
  final Map<String, dynamic> data;
  const _RawTextSection({required this.data});

  @override
  Widget build(BuildContext context) {
    final text = data['text'] as String? ?? '';
    if (text.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 40,
          fontFamily: 'Arial Narrow',
          fontWeight: FontWeight.w400,
          height: 0.9,
          letterSpacing: -0.4,
          color: Colors.black,
        ),
      ),
    );
  }
}

// ============================================================
// Collection Section — full-width image + title/description
// ============================================================
class _CollectionSection extends StatelessWidget {
  final Map<String, dynamic> data;
  const _CollectionSection({required this.data});

  @override
  Widget build(BuildContext context) {
    final title = data['title'] as String? ?? '';
    final description = data['description'] as String? ?? '';
    final image = data['image'] as String? ?? '';
    final link = data['link'] as String? ?? '';

    Widget imageWidget = const SizedBox.shrink();
    if (image.isNotEmpty) {
      imageWidget = Transform.translate(
        offset: const Offset(-20, 0),
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          child: CachedNetworkImage(
            imageUrl: image,
            fit: BoxFit.cover,
            width: double.infinity,
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (link.isNotEmpty)
          GestureDetector(onTap: () => context.push(link), child: imageWidget)
        else
          imageWidget,
        if (title.isNotEmpty || description.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title.isNotEmpty)
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                if (title.isNotEmpty && description.isNotEmpty)
                  const SizedBox(height: 8),
                if (description.isNotEmpty)
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Color(0xFF333333),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

// ============================================================
// Store Section — full width, black label, 2-col grid
// ============================================================
class _StoreSection extends StatelessWidget {
  final Map<String, dynamic> data;
  const _StoreSection({required this.data});

  @override
  Widget build(BuildContext context) {
    final label = data['label'] as String? ?? 'STORE';
    final items = (data['items'] as List?) ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Label bar — full bleed
        Transform.translate(
          offset: const Offset(-20, 0),
          child: Container(
            width: MediaQuery.of(context).size.width,
            color: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 1),
            child: Text(
              label.toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontFamily: 'Roboto Mono',
                letterSpacing: -0.56,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        // 2-column grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 185 / (248 + 50), // image ratio + label space
          ),
          itemCount: items.length,
          itemBuilder: (context, i) {
            final item = items[i] as Map<String, dynamic>;
            return _StoreItem(item: item);
          },
        ),
      ],
    );
  }
}

class _StoreItem extends StatelessWidget {
  final Map<String, dynamic> item;
  const _StoreItem({required this.item});

  @override
  Widget build(BuildContext context) {
    final image = item['image'] as String? ?? '';
    final name = item['name'] as String? ?? '';
    final price = item['price']?.toString();
    final link = item['link'] as String?;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: image.isNotEmpty
              ? CachedNetworkImage(
                  imageUrl: image,
                  fit: BoxFit.cover,
                  width: double.infinity,
                )
              : Container(color: Colors.grey[200]),
        ),
        const SizedBox(height: 4),
        if (name.isNotEmpty)
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
            child: Text(
              name.toUpperCase(),
              style: const TextStyle(
                fontSize: 14,
                fontFamily: 'Arial Narrow',
                fontWeight: FontWeight.w700,
                height: 1.15,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        if (price != null && price.isNotEmpty)
          Text(
            price,
            style: const TextStyle(
              fontSize: 18,
              fontFamily: 'Wremena',
              height: 1.15,
              letterSpacing: -0.72,
              color: Colors.black,
            ),
            textAlign: TextAlign.center,
          ),
      ],
    );

    if (link != null && link.isNotEmpty) {
      return GestureDetector(onTap: () => context.push(link), child: content);
    }
    return content;
  }
}
