import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vy_mobile/features/community/ui.dart';

const _art = '[A]_ARTWORKS',
    _clothes = '[B]_CLOTHES',
    _furniture = '[C]_OBJECTS';
// Mirrors storefront/src/services/catalog.ts. Only the displayed label is trimmed.
String _group(String type) {
  final name = type.trim().toLowerCase();
  if (RegExp('art|poster|print|живопис|принт|постер|график').hasMatch(name)) {
    return _art;
  }
  if (RegExp('object|furniture|candle|decor|мебел|керамик|объект')
      .hasMatch(name)) {
    return _furniture;
  }
  return _clothes;
}

String _optionLabel(dynamic option) {
  if (option is Map) return option['name'].toString().toUpperCase();
  final text = option.toString().trim().toUpperCase();
  if (RegExp(r'^\[[A-C]\]_(CLOTHES|ARTWORKS|FURNITURE)$').hasMatch(text)) {
    return 'OTHER';
  }
  return switch (text) {
    'ONESIZE' => 'ONE SIZE',
    'NOSIZE' => 'Б/Р',
    _ => text,
  };
}

int _sizeOrder(String a, String b) {
  const order = ['XXS', 'XS', 'S', 'M', 'L', 'XL', 'XXL', 'XXXL', 'ONESIZE'];
  final position = order.indexOf(a).compareTo(order.indexOf(b));
  return position == 0 ? a.compareTo(b) : position;
}

const _muted = Color(0xffbbbbbb);
final _type = mono.copyWith(fontSize: 14, letterSpacing: -.56, height: 18 / 14);

/// The strip is 20 px high. The whitespace between strips belongs to the tap target.
class FilterStrip extends StatelessWidget {
  const FilterStrip({
    super.key,
    required this.label,
    required this.open,
    required this.onTap,
    this.outer = false,
  });
  final String label;
  final bool open, outer;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    expanded: open,
    child: VyPress(
      onTap: onTap,
      builder: (hot) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Container(
          color: open ? red : Colors.black,
          padding: EdgeInsets.symmetric(
            horizontal: outer ? 20 : 6,
            vertical: 1,
          ),
          child: Row(
            children: [
              RotatedBox(
                quarterTurns: open ? 0 : -1,
                child: SvgPicture.asset(
                  open ? 'assets/filter-open.svg' : 'assets/filter-closed.svg',
                  excludeFromSemantics: true,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: _type.copyWith(
                    color: open ? Colors.black : Colors.white,
                    decoration: hot ? TextDecoration.underline : null,
                    decorationColor: open ? Colors.black : Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class CatalogFilter extends StatefulWidget {
  const CatalogFilter({
    super.key,
    required this.initial,
    required this.facets,
    required this.onApply,
  });
  final Json initial, facets;
  final ValueChanged<Json> onApply;

  @override
  State<CatalogFilter> createState() => _CatalogFilterState();
}

class _CatalogFilterState extends State<CatalogFilter> {
  late final selected = {
    for (final k in ['types', 'selections', 'designers', 'sizes'])
      k: <dynamic>{...?widget.initial[k] as List?},
  };
  late final expanded = {
    _clothes,
    'SIZE',
    'PRICE',
    for (final type in selected['types']!) _group(type),
    if (selected['designers']!.isNotEmpty) 'DESIGNERS',
    if (selected['selections']!.isNotEmpty) 'SELECTIONS',
  };
  final branches = <String>{};
  final brand = TextEditingController();
  late final min = TextEditingController(
    text: widget.initial['min']?.toString(),
  );
  late final max = TextEditingController(
    text: widget.initial['max']?.toString(),
  );

  @override
  void dispose() {
    brand.dispose();
    min.dispose();
    max.dispose();
    super.dispose();
  }

  num? get low => num.tryParse(min.text.trim().replaceAll(',', '.'));
  num? get high => num.tryParse(max.text.trim().replaceAll(',', '.'));
  String? get invalid {
    if ((min.text.trim().isNotEmpty && low == null) ||
        (max.text.trim().isNotEmpty && high == null) ||
        !(low ?? 0).isFinite ||
        !(high ?? 0).isFinite ||
        (low ?? 0) < 0 ||
        (high ?? 0) < 0) {
      return 'Проверьте диапазон цен';
    }
    if (low != null && high != null && low! > high!) {
      return 'Минимальная цена выше максимальной';
    }
    return null;
  }

  void apply() {
    if (invalid != null) {
      setState(() => expanded.add('PRICE'));
      return;
    }
    widget.onApply({
      for (final e in selected.entries)
        if (e.value.isNotEmpty) e.key: e.value.toList(),
      if (low != null) 'min': low,
      if (high != null) 'max': high,
    });
  }

  void clear() {
    setState(() {
      for (final set in selected.values) {
        set.clear();
      }
      branches.clear();
      min.clear();
      max.clear();
      brand.clear();
    });
  }

  void flip<T>(Set<T> set, T id) => setState(() {
    if (!set.remove(id)) set.add(id);
  });

  Widget section(String name, Widget Function() content) {
    final open = expanded.contains(name);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilterStrip(label: name, open: open, onTap: () => flip(expanded, name)),
        if (open) ...[content(), const SizedBox(height: 10)],
      ],
    );
  }

  Widget lineItem(
    String label,
    bool active,
    bool muted,
    VoidCallback onTap, {
    bool? open,
  }) => Semantics(
    checked: open == null ? active : null,
    expanded: open,
    child: VyPress(
      onTap: onTap,
      builder: (hot) => Container(
        alignment: Alignment.centerLeft,
        constraints: const BoxConstraints(minHeight: 28),
        child: Text(
          label,
          style: narrow.copyWith(
            color: active || hot
                ? red
                : muted
                ? _muted
                : Colors.black,
            height: 2,
          ),
        ),
      ),
    ),
  );

  Widget option(String key, dynamic item, bool muted) {
    final id = item is Map ? item['id'] : item;
    final values = selected[key]!;
    return lineItem(
      _optionLabel(item),
      values.contains(id),
      muted,
      () => flip(values, id),
    );
  }

  Widget options(String key, List values, {bool? muted}) {
    final any = muted ?? selected[key]!.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (values.isEmpty)
          Text('Нет совпадений', style: narrow.copyWith(color: dim)),
        for (final v in values) option(key, v, any),
      ],
    );
  }

  // Group only the subtypes that the current catalog actually offers.
  Widget categories(List<String> types) {
    final families = <String, List<String>>{};
    for (final type in types) {
      final label = _optionLabel(type);
      final parent = switch (label) {
        'COATS' || 'JACKETS' => 'COATS AND JACKETS',
        'JEANS' ||
        'TROUSERS' ||
        'CARGO' ||
        'CHINOS' ||
        'SWEATPANTS' ||
        'TRACK PANTS' => 'PANTS',
        _ => label,
      };
      (families[parent] ??= []).add(type);
    }
    final checked = selected['types']!;
    final muted = types.any(checked.contains);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (types.isEmpty)
          Text('Нет вещей', style: narrow.copyWith(color: dim)),
        for (final family in families.entries)
          if (family.value.length == 1)
            option('types', family.value.first, muted)
          else ...[
            lineItem(
              family.key,
              branches.contains(family.key) ||
                  family.value.any(checked.contains),
              muted,
              () => flip(branches, family.key),
              open: branches.contains(family.key),
            ),
            if (branches.contains(family.key))
              Padding(
                padding: const EdgeInsets.only(left: 30, top: 4, bottom: 20),
                child: options(
                  'types',
                  family.value,
                  muted: family.value.any(checked.contains),
                ),
              ),
          ],
      ],
    );
  }

  Widget input(
    TextEditingController controller,
    String label,
    String hint, {
    bool price = false,
  }) {
    final style = price
        ? serif.copyWith(fontSize: 18, letterSpacing: -.72)
        : _type;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: _type),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Semantics(
                label: label,
                child: TextField(
                  key: ValueKey(label),
                  controller: controller,
                  style: style,
                  onChanged: (_) => setState(() {}),
                  textInputAction: price
                      ? TextInputAction.done
                      : TextInputAction.search,
                  keyboardType: price
                      ? const TextInputType.numberWithOptions(decimal: true)
                      : TextInputType.text,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: silver,
                    isCollapsed: true,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 3,
                    ),
                    hintText: hint,
                    hintStyle: style.copyWith(color: dim),
                  ),
                ),
              ),
            ),
            if (price) ...[
              const SizedBox(width: 7),
              Text(r'$', style: style.copyWith(color: _muted)),
            ],
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final facets = widget.facets;
    final types = (facets['types'] as List? ?? []).cast<String>();
    final sizes = List<String>.from(facets['sizes'] ?? [])..sort(_sizeOrder);
    final hasSelection =
        selected.values.any((s) => s.isNotEmpty) ||
        min.text.isNotEmpty ||
        max.text.isNotEmpty;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final group in [_clothes, _art, _furniture])
            section(
              group,
              () => categories(types.where((t) => _group(t) == group).toList()),
            ),
          section(
            'SELECTIONS',
            () => options('selections', rows(facets['selections'])),
          ),
          section(
            'DESIGNERS',
            () => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                input(brand, 'DESIGNER', 'Имя дизайнера'),
                const SizedBox(height: 8),
                options(
                  'designers',
                  rows(facets['designers'])
                      .where(
                        (b) => b['name'].toString().toLowerCase().contains(
                          brand.text.trim().toLowerCase(),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
          section('SIZE', () => options('sizes', sizes)),
          section(
            'PRICE',
            () => Column(
              children: [
                const SizedBox(height: 10),
                input(min, 'LOWEST PRICE', '0', price: true),
                const SizedBox(height: 18),
                input(max, 'HIGHEST PRICE', '∞', price: true),
              ],
            ),
          ),
          if (invalid != null)
            Text(invalid!, style: micro.copyWith(color: red)),
          VyPress(
            onTap: apply,
            builder: (hot) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: ColoredBox(
                color: hot ? Colors.black : green,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 1),
                  child: Text(
                    'APPLY FILTER',
                    textAlign: TextAlign.center,
                    style: _type.copyWith(color: hot ? green : Colors.black),
                  ),
                ),
              ),
            ),
          ),
          if (hasSelection || widget.initial.isNotEmpty)
            TextButton(
              onPressed: clear,
              child: Text(
                'RESET ×',
                style: _type.copyWith(decoration: TextDecoration.underline),
              ),
            ),
        ],
      ),
    );
  }
}
