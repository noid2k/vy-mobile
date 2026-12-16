import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:vy_mobile/core/routing/route_names.dart';
import 'package:vy_mobile/core/routing/swipe_back.dart';
import 'package:vy_mobile/features/community/account_page.dart';
import 'package:vy_mobile/features/community/brand_page.dart';
import 'package:vy_mobile/features/community/boards.dart';
import 'package:vy_mobile/features/community/editorial_page.dart';
import 'package:vy_mobile/features/community/ui.dart';
import 'package:vy_mobile/features/feed/presentation/pages/explore_page.dart';
import 'package:vy_mobile/features/feed/presentation/pages/feed_page.dart';
import 'package:vy_mobile/features/store/presentation/pages/catalog.dart';
import 'package:vy_mobile/features/store/presentation/pages/product_detail_page.dart';

class AppRouter {
  late final GoRouter router = GoRouter(
    initialLocation: '/explore',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (_, state, shell) => _Shell(shell),
        branches: [
          for (final (path, key, page) in const [
            ('/explore', RouteNames.explore, ExplorePage()),
            ('/feed', RouteNames.feed, FeedPage()),
            ('/search', 'search', Catalog()),
            ('/account', 'profile', AccountPage()),
          ])
            StatefulShellBranch(
              routes: [
                GoRoute(path: path, name: key, builder: (_, state) => page),
              ],
            ),
        ],
      ),
      _detail(
        path: '/article/:id',
        builder: (_, s) => EditorialPage(kind: 'article', id: _id(s)),
      ),
      for (final kind in ['selection', 'board'])
        _detail(
          path: '/$kind/:id',
          builder: (_, s) =>
              BoardDetail(kind == 'board' ? 'community' : 'editorial', _id(s)),
        ),
      _detail(
        path: '/product/:id',
        name: RouteNames.productDetail,
        builder: (_, s) => ProductDetailPage(productId: _id(s)),
      ),
      _detail(
        path: '/designer/:id',
        name: RouteNames.designerDetail,
        builder: (_, s) => BrandPage(designerId: _id(s)),
      ),
      _detail(path: '/library', builder: (_, s) => const LibraryPage()),
      _detail(
        path: '/signin',
        builder: (_, s) => const Scaffold(
          appBar: Header(back: true, title: 'ПРОФИЛЬ', actions: []),
          body: AccountPage(modal: true),
        ),
      ),
    ],
  );
  GoRoute _detail({
    required String path,
    String? name,
    required GoRouterWidgetBuilder builder,
  }) => GoRoute(
    path: path,
    name: name,
    builder: (context, state) => SwipeBack(child: builder(context, state)),
  );

  int _id(GoRouterState state) => int.parse(state.pathParameters['id']!);
}

class _Shell extends StatefulWidget {
  const _Shell(this.shell);
  final StatefulNavigationShell shell;
  @override
  State<_Shell> createState() => _ShellState();
}

class _ShellState extends State<_Shell> {
  @override
  void initState() {
    super.initState();
    community.changed.addListener(sync);
    sync();
  }

  Future<void> sync() async {
    try {
      await community.sync();
    } catch (_) {
      /* Guest browsing stays available offline. */
    }
  }

  @override
  void dispose() {
    community.changed.removeListener(sync);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const labels = ['Главная', 'Поток', 'Поиск', 'Профиль'];
    const icons = [
      CupertinoIcons.home,
      CupertinoIcons.rectangle_stack,
      CupertinoIcons.search,
      CupertinoIcons.person,
    ];
    return Scaffold(
      body: widget.shell,
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(color: Colors.white),
        child: SafeArea(
          top: false,
          child: Row(
            children: List.generate(4, (i) {
              final active = widget.shell.currentIndex == i;

              return Expanded(
                child: Semantics(
                  selected: active,
                  button: true,
                  child: VyPress(
                    onTap: () {
                      FocusManager.instance.primaryFocus?.unfocus();
                      widget.shell.goBranch(i, initialLocation: active);
                    },
                    builder: (hot) {
                      const color = Colors.black;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (i == 0)
                              SvgPicture.asset(
                                'assets/castle.svg',
                                height: 24,
                                width: 24,
                                colorFilter: ColorFilter.mode(
                                  color,
                                  BlendMode.srcIn,
                                ),
                              )
                            else
                              Icon(icons[i], size: 23, color: color),
                            const SizedBox(height: 3),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              color: active
                                  ? green
                                  : hot
                                  ? Colors.black
                                  : Colors.transparent,
                              child: Text(
                                labels[i],
                                style: micro.copyWith(
                                  fontSize: 11,
                                  color: hot && !active
                                      ? Colors.white
                                      : Colors.black,
                                  fontWeight: active
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
