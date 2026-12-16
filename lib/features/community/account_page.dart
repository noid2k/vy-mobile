import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vy_mobile/core/theme/app_fonts.dart';

import 'brand_page.dart';
import 'ui.dart';
import 'boards.dart';

import 'package:vy_mobile/features/feed/presentation/pages/explore_page.dart';

class AccountPage extends StatefulWidget {
  final bool modal;
  const AccountPage({super.key, this.modal = false});
  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  Json? profile;
  bool management = false,
      ready = false,
      busy = false,
      signup = false,
      showPassword = false,
      editing = true;
  String error = '', notice = '';
  int revision = 0;
  Json media = {};
  final fields = <String, String>{};
  final form = GlobalKey<FormState>();
  final scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    community.changed.addListener(sessionChanged);
    run(refresh);
  }

  void sessionChanged() {
    if (!busy && mounted) {
      management = false;
      ready = false;
      run(refresh);
    }
  }

  @override
  void dispose() {
    community.changed.removeListener(sessionChanged);
    scroll.dispose();
    super.dispose();
  }

  Future<void> run(Future<void> Function() task) async {
    if (busy) return;
    setState(() {
      busy = true;
      error = notice = '';
    });
    try {
      await task();
    } catch (e) {
      error = message(e);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  void clear() {
    revision++;
    fields.clear();
    showPassword = false;
    if (scroll.hasClients) scroll.jumpTo(0);
  }

  Future<void> refresh() async {
    final data = await community.request('me');
    profile = data['profile'];
    if (profile == null) management = false;
    clear();
    ready = true;
    final application = profile?['application'];
    if (application?['status'] == 'rejected') {
      for (final name in ['name', 'bio', 'link']) {
        fields[name] = application[name] ?? '';
      }
    }
    if (profile?['brand']?['published'] == true && editing && management) {
      ready = false;
      final brand = await community.request(
        'brands/${profile!['brand']['id']}',
      );
      fields.addAll(defaultTheme);
      for (final key in [...defaultTheme.keys, 'backdrop']) {
        final value = brand['theme']?[key];
        if (value is String) fields[key] = value;
      }
      media = {
        for (final key in ['gallery', 'moodboard'])
          if (brand['theme']?[key] != null) key: brand['theme'][key],
      };
      fields['bio'] = brand['bio'];
      ready = true;
    }
  }

  Future<void> submit() async {
    if (!form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    await run(() async {
      final data = fields.map(
        (key, value) => MapEntry(key, key == 'password' ? value : value.trim()),
      );
      if (profile == null) {
        await community.request(signup ? 'register' : 'login', data);
        if (widget.modal) {
          if (mounted) context.pop();
          return;
        }
        clear();
        ready = false;
        await refresh();
      } else if (profile!['brand'] == null) {
        await community.request('applications', {
          ...data,
          'link': data['link'] ?? '',
        });
        await refresh();
      } else if (editing) {
        await community.request('brand', {...media, ...data}, 'PUT');
        notice = 'Страница обновлена.';
      } else {
        await community.request('items', {
          ...data,
          'price': double.parse(data['price']!.replaceAll(',', '.')),
          'description': data['description'] ?? '',
        });
        clear();
        notice = 'Вещь опубликована в ленте.';
      }
    });
  }

  Widget field(
    String key,
    String label, {
    bool optional = false,
    int lines = 1,
    int max = 250,
  }) {
    final secret = key == 'password',
        url = ['cover', 'link', 'image'].contains(key),
        color = ['accent', 'background', 'ink'].contains(key);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        key: ValueKey('$revision-$key'),
        initialValue: fields[key] ?? '',
        maxLines: lines,
        enabled: !busy,
        autocorrect: !secret && !url && key != 'email',
        obscureText: secret && !showPassword,
        keyboardType: url
            ? TextInputType.url
            : key == 'price'
            ? const TextInputType.numberWithOptions(decimal: true)
            : key == 'email'
            ? TextInputType.emailAddress
            : lines > 1
            ? TextInputType.multiline
            : TextInputType.text,
        autofillHints: switch (key) {
          'email' => const [AutofillHints.email],
          'username' => const [AutofillHints.nickname],
          'password' => [
            signup ? AutofillHints.newPassword : AutofillHints.password,
          ],
          _ => null,
        },
        decoration: InputDecoration(
          labelText: label + (optional ? '' : ' *'),
          border: const OutlineInputBorder(borderRadius: BorderRadius.zero),
          suffixIcon: secret
              ? IconButton(
                  tooltip: showPassword ? 'Скрыть' : 'Показать',
                  onPressed: () => setState(() => showPassword = !showPassword),
                  icon: Icon(
                    showPassword ? Icons.visibility_off : Icons.visibility,
                  ),
                )
              : null,
        ),
        onChanged: (v) => fields[key] = v,
        validator: (value) {
          final v = value?.trim() ?? '';
          if (v.isEmpty) return optional ? null : 'Заполните поле';
          if (v.length > max) return 'Максимум $max символов';
          if (key == 'email' && !v.contains('@')) return 'Проверьте почту';
          if (secret && signup && value!.length < 8) {
            return 'Нужно минимум 8 символов';
          }
          if (url &&
              !(v.startsWith('https://') &&
                  Uri.tryParse(v)?.hasAuthority == true)) {
            return 'Укажите ссылку https://';
          }
          if (color && !RegExp(r'^#[a-fA-F0-9]{6}$').hasMatch(v)) {
            return 'Укажите цвет в формате #00ff00';
          }
          if (key == 'price' &&
              !RegExp(r'^\d{1,8}([.,]\d{1,2})?$').hasMatch(v)) {
            return 'Укажите цену в долларах';
          }
          return null;
        },
      ),
    );
  }

  Widget select(String key, String label, Map<String, String> values) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: DropdownButtonFormField<String>(
          initialValue: fields[key],
          decoration: InputDecoration(labelText: label),
          items: values.entries
              .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
              .toList(),
          onChanged: busy ? null : (v) => fields[key] = v!,
        ),
      );
  Widget button(String text, VoidCallback action, {bool plain = false}) {
    if (plain) {
      return TextButton(
        onPressed: busy ? null : action,
        child: Text(text, style: mono),
      );
    }
    return FilledButton(
      style: FilledButton.styleFrom(
        shape: const RoundedRectangleBorder(),
        padding: const EdgeInsets.all(16),
      ),
      onPressed: busy ? null : action,
      child: Text(text, style: const TextStyle(fontSize: 13)),
    );
  }

  Widget heading(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 20, top: 18),
    child: Text(
      text,
      style: const TextStyle(
        fontFamily: AppFonts.wremena,
        fontSize: 36,
        height: 1,
      ),
    ),
  );

  List<Widget> auth() => [
    heading(signup ? 'Регистрация' : 'Вход'),
    const Text(
      'Сохраняйте вещи, собирайте подборки и следите за дизайнерами.',
      style: mono,
    ),
    const SizedBox(height: 24),
    if (signup) ...[field('username', 'Имя', max: 64)],
    field('email', 'Почта', max: 200),
    field('password', signup ? 'Пароль от 8 символов' : 'Пароль', max: 72),
    button(signup ? 'СОЗДАТЬ АККАУНТ' : 'ВОЙТИ', submit),
    button(
      signup ? 'УЖЕ ЕСТЬ АККАУНТ? ВОЙТИ' : 'ЗАРЕГИСТРИРОВАТЬСЯ',
      () => setState(() {
        clear();
        signup = !signup;
        error = '';
      }),
      plain: true,
    ),
  ];
  List<Widget> application() {
    final app = profile!['application'];
    if (app?['status'] == 'pending') {
      return [
        heading(app['name']),
        const Text(
          'Заявка на рассмотрении. После одобрения здесь откроется студия бренда.',
        ),
        button('ОБНОВИТЬ СТАТУС ↻', () => run(refresh), plain: true),
      ];
    }
    return [
      heading('Создать бренд'),
      if (app?['status'] == 'rejected')
        const Padding(
          padding: EdgeInsets.only(bottom: 18),
          child: Text('Заявка отклонена. Измените её и отправьте ещё раз.'),
        ),
      field('name', 'Название бренда', max: 80),
      field('bio', 'О бренде', lines: 4, max: 1600),
      field('link', 'Ссылка на портфолио HTTPS', optional: true),
      button('ОТПРАВИТЬ ЗАЯВКУ', submit),
    ];
  }

  Widget gallery(String key) => button(
    'ВЫБРАТЬ ИЗ ГАЛЕРЕИ · ДО 5 МБ',
    () => run(() async {
      final file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 2400,
        imageQuality: 90,
        requestFullMetadata: false,
      );
      if (file == null || !mounted) return;
      if (await file.length() > 5 * 1024 * 1024) {
        error = 'Выберите фото размером до 5 МБ.';
        return;
      }
      fields[key] = await community.upload(await file.readAsBytes());
      revision++;
      notice = 'Изображение загружено.';
    }),
    plain: true,
  );

  List<Widget> studio(Json brand) {
    if (brand['published'] != true) {
      return [const Text('Публикация бренда приостановлена.')];
    }
    return [
      heading(brand['name']),
      button(
        'ОТКРЫТЬ СТРАНИЦУ',
        () => context.push('/designer/${brand['id']}'),
        plain: true,
      ),
      button(
        editing ? '+ НОВАЯ ВЕЩЬ' : '← ОФОРМЛЕНИЕ БРЕНДА',
        () => run(() async {
          editing = !editing;
          ready = false;
          await refresh();
        }),
        plain: true,
      ),
      if (editing) ...[
        field('headline', 'Заголовок', optional: true, max: 100),
        field('bio', 'О бренде', optional: true, lines: 4, max: 1600),
        field('cover', 'Обложка HTTPS', optional: true),
        gallery('cover'),
        select('layout', 'Композиция', {
          'spread': 'Разворот',
          'poster': 'Плакат',
          'index': 'Индекс',
        }),
        select('font', 'Шрифт', {
          'serif': 'Wremena',
          'mono': 'Roboto Mono',
          'narrow': 'Arial Narrow',
        }),
        field('background', 'Фон HEX'),
        field('ink', 'Текст HEX'),
        field('accent', 'Акцент HEX'),
        button('СОХРАНИТЬ СТРАНИЦУ', submit),
      ] else ...[
        field('name', 'Название вещи', max: 120),
        field('type', 'Категория', max: 60),
        field('sizing', 'Размеры через запятую', optional: true, max: 100),
        field('price', 'Цена USD'),
        field('image', 'Фото HTTPS'),
        gallery('image'),
        field('description', 'Описание', lines: 4, optional: true, max: 2000),
        button('ОПУБЛИКОВАТЬ', submit),
      ],
    ];
  }

  @override
  Widget build(BuildContext context) {
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (busy) const LinearProgressIndicator(minHeight: 1),
        if (error != '')
          Padding(
            padding: inset,
            child: Text(error, style: mono),
          ),
        if (!ready && !busy) button('ПОВТОРИТЬ', () => run(refresh)),
        if (ready && profile != null && !management) ...[
          Padding(
            padding: inset,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        profile!['username'],
                        style: serif,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    button(
                      'Выйти',
                      () => run(() async {
                        await community.request('logout', {});
                        clear();
                        profile = null;
                        signup = false;
                        editing = true;
                        management = false;
                      }),
                      plain: true,
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: busy
                        ? null
                        : () => run(() async {
                            management = true;
                            ready = false;
                            await refresh();
                          }),
                    child: Text(
                      profile!['brand'] == null
                          ? 'Заявка на создание бренда'
                          : 'Студия бренда',
                      style: micro.copyWith(color: dim),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Expanded(child: _Library()),
        ] else if (ready)
          Expanded(
            child: SingleChildScrollView(
              controller: scroll,
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 36),
              child: AutofillGroup(
                child: Form(
                  key: form,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (profile == null) ...[
                        ...auth(),
                      ] else ...[
                        button(
                          '← В профиль',
                          () => run(() async {
                            management = false;
                            editing = true;
                            await refresh();
                          }),
                          plain: true,
                        ),
                        if (profile!['brand'] == null)
                          ...application()
                        else
                          ...studio(profile!['brand']),
                      ],
                      if (notice != '') Text(notice, style: mono),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
    return widget.modal
        ? body
        : Scaffold(
            appBar: const Header(title: 'ПРОФИЛЬ'),
            body: body,
          );
  }
}

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const Header(back: true, title: 'ИЗБРАННОЕ', actions: []),
    body: ValueListenableBuilder(
      valueListenable: community.changed,
      builder: (_, v, child) => FutureBuilder(
        future: community.authenticated,
        builder: (_, s) {
          if (!s.hasData) return wait;
          return s.data == true
              ? const _Library()
              : Empty(
                  'Войдите, чтобы сохранять вещи и подборки',
                  action: 'ВОЙТИ',
                  retry: () => context.push('/signin'),
                );
        },
      ),
    ),
  );
}

class _Library extends StatefulWidget {
  const _Library();
  @override
  State<_Library> createState() => _LibraryState();
}

class _LibraryState extends State<_Library> {
  int tab = 0;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Choices(
        const ['Избранное', 'Подборки', 'Подписки'],
        tab,
        (i) => setState(() => tab = i),
      ),
      const SizedBox(height: 12),
      Expanded(
        child: switch (tab) {
          1 => const BoardList('library'),
          2 => const Designers(following: true),
          _ => const _Liked(),
        },
      ),
    ],
  );
}

class _Liked extends StatefulWidget {
  const _Liked();
  @override
  State<_Liked> createState() => _LikedState();
}

class _LikedState extends State<_Liked> {
  final items = <Json>[];
  bool more = true, busy = false;
  String? error;
  Set<int> known = {};
  int version = 0;
  @override
  void initState() {
    super.initState();
    community.reactions.addListener(update);
    load();
  }

  @override
  void dispose() {
    community.reactions.removeListener(update);
    super.dispose();
  }

  void update() {
    if (!community.signedIn ||
        known.length == community.liked.length &&
            known.containsAll(community.liked)) {
      return;
    }
    items.clear();
    load();
  }

  Future<void> load() async {
    final ticket = ++version;
    known = Set.of(community.liked);
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final result = await community.request('feed', {
        'mode': 'likes',
        ...feedWindow(items.map((e) => e['id'] as int).toList()),
      });
      if (ticket != version || !mounted) return;
      items.addAll(rows(result['items']));
      more = result['more'] == true;
    } catch (e) {
      if (version == ticket) error = message(e);
    } finally {
      if (mounted && ticket == version) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty && !busy && error == null) {
      return Empty(
        'Здесь появятся любимые вещи',
        retry: () => context.go('/feed'),
        action: 'ОТКРЫТЬ ПОТОК',
      );
    }
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        Goods(items),
        if (busy)
          wait
        else if (error != null || more)
          TextButton(onPressed: load, child: Text(error ?? 'Ещё вещи')),
      ],
    );
  }
}
