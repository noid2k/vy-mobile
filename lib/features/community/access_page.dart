import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

import 'ui.dart';

class AccessPage extends StatefulWidget {
  const AccessPage({super.key});
  @override
  State<AccessPage> createState() => _AccessPageState();
}

class _AccessPageState extends State<AccessPage>
    with SingleTickerProviderStateMixin {
  final code = TextEditingController();
  late final AppLifecycleListener lifecycle;
  late final ring = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 110),
  );
  bool busy = false;
  String? error;

  @override
  void initState() {
    super.initState();
    lifecycle = AppLifecycleListener(onResume: check);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      ring.stop();
    } else if (!ring.isAnimating) {
      ring.repeat();
    }
  }

  @override
  void dispose() {
    lifecycle.dispose();
    ring.dispose();
    code.dispose();
    super.dispose();
  }

  Future<void> check() async {
    if (!busy) await community.access.recheck();
  }

  Future<void> submit() async {
    if (busy || code.text.trim().isEmpty) return;
    setState(() {
      busy = true;
      error = null;
    });
    final message = await community.access.unlock(code.text);
    if (!mounted) return;
    if (message != null) {
      code.selection = TextSelection(
        baseOffset: 0,
        extentOffset: code.text.length,
      );
    }
    setState(() {
      busy = false;
      error = message;
    });
  }

  @override
  Widget build(BuildContext context) {
    final text = mono.copyWith(color: Colors.white, letterSpacing: -.5);
    final keyboard = MediaQuery.viewInsetsOf(context).bottom > 0;
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: check,
          child: LayoutBuilder(
            builder: (_, size) {
              final side = (size.maxWidth * .64).clamp(0.0, 310.0);
              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: size.maxHeight),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              'assets/logo.svg',
                              width: 60,
                              colorFilter: const ColorFilter.mode(
                                Colors.white,
                                BlendMode.srcIn,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                'ЗАКРЫТЫЙ ДОСТУП',
                                textAlign: TextAlign.end,
                                style: text,
                              ),
                            ),
                          ],
                        ),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 510),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 24),
                              if (!keyboard) ...[
                                Center(
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      RotationTransition(
                                        turns: ring,
                                        child: SvgPicture.asset(
                                          'assets/stars.svg',
                                          width: side,
                                        ),
                                      ),
                                      SvgPicture.asset(
                                        'assets/castle.svg',
                                        width: side * .59,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 36),
                              ],
                              Text(
                                'Вход по коду',
                                style: serif.copyWith(
                                  color: Colors.white,
                                  fontSize: 42,
                                ),
                              ),
                              const SizedBox(height: 18),
                              _codeRow(),
                              const SizedBox(height: 8),
                              Semantics(
                                liveRegion: true,
                                child: Text(
                                  error ?? '',
                                  style: text.copyWith(
                                    color: const Color(0xffff9595),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: () async {
                            try {
                              if (await launchUrl(
                                Uri.https('vyorld.com', '/apply'),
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
                            'ОСТАВИТЬ ЗАЯВКУ ↗',
                            style: text.copyWith(
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _codeRow() => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ColoredBox(
            color: Colors.white,
            child: Center(
              child: TextField(
                controller: code,
                obscureText: true,
                autocorrect: false,
                enableSuggestions: false,
                textInputAction: TextInputAction.done,
                maxLength: 128,
                readOnly: busy,
                onChanged: (_) {
                  if (error != null) {
                    setState(() => error = null);
                  }
                },
                onSubmitted: (_) => submit(),
                style: mono.copyWith(fontSize: 16),
                decoration: const InputDecoration(
                  hintText: 'Код доступа',
                  counterText: '',
                  filled: true,
                  fillColor: Colors.white,
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 14),
                  constraints: BoxConstraints(minHeight: 54),
                ),
              ),
            ),
          ),
        ),
        TextButton(
          onPressed: busy ? null : submit,
          style: TextButton.styleFrom(
            minimumSize: const Size(0, 54),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            backgroundColor: green,
            shape: const RoundedRectangleBorder(),
          ),
          child: Row(
            children: [
              Text(busy ? 'ВХОД…' : 'ВОЙТИ', style: mono),
              const SizedBox(width: 4),
              const Icon(
                CupertinoIcons.arrow_up_right,
                size: 16,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
