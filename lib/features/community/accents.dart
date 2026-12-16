import 'package:flutter/material.dart';
import 'package:vy_mobile/core/theme/app_colors.dart';
import 'package:vy_mobile/core/theme/app_fonts.dart';
import 'package:vy_mobile/features/home/presentation/widgets/dashed_border.dart';

const green = AppColors.green;
const blue = AppColors.blue;
const red = AppColors.red;
const silver = AppColors.silver;
const narrow = TextStyle(
  fontFamily: AppFonts.arialNarrow,
  height: 1.15,
  letterSpacing: 0,
  fontSize: 14,
  color: Colors.black,
);

/// Touch, keyboard focus and desktop hover share one visual state.
class VyPress extends StatefulWidget {
  final VoidCallback onTap;
  final Widget Function(bool highlighted) builder;
  const VyPress({required this.onTap, required this.builder, super.key});
  @override
  State<VyPress> createState() => _VyPressState();
}

class _VyPressState extends State<VyPress> {
  bool hover = false, focus = false, pressed = false;
  @override
  Widget build(BuildContext context) => Listener(
    // Respond before the tap recognizer wins against a scrollable parent.
    onPointerDown: (_) => setState(() => pressed = true),
    onPointerCancel: (_) => setState(() => pressed = false),
    onPointerUp: (_) => setState(() => pressed = false),
    child: InkWell(
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      onHover: (v) => setState(() => hover = v),
      onFocusChange: (v) => setState(() => focus = v),
      onTapCancel: () => setState(() => pressed = false),
      onTap: widget.onTap,
      child: widget.builder(hover || focus || pressed),
    ),
  );
}

class VyFrame extends StatefulWidget {
  final Widget child;
  final bool highlighted;
  final Color idle;
  const VyFrame({
    super.key,
    required this.child,
    required this.highlighted,
    this.idle = Colors.transparent,
  });
  @override
  State<VyFrame> createState() => _VyFrameState();
}

class _VyFrameState extends State<VyFrame> with SingleTickerProviderStateMixin {
  late final phase = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
  );
  @override
  void dispose() {
    phase.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    updateMotion();
  }

  @override
  void didUpdateWidget(VyFrame oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.highlighted != oldWidget.highlighted) updateMotion();
  }

  void updateMotion() {
    if (widget.highlighted && !MediaQuery.disableAnimationsOf(context)) {
      if (!phase.isAnimating) phase.repeat();
    } else if (phase.isAnimating) {
      phase.reset();
    }
  }

  @override
  Widget build(BuildContext context) => CustomPaint(
    foregroundPainter: widget.highlighted || widget.idle != Colors.transparent
        ? DashedBorderPainter(
            color: widget.highlighted ? red : widget.idle,
            phase: phase,
          )
        : null,
    child: widget.child,
  );
}

class VyLabel extends StatelessWidget {
  const VyLabel(
    this.text, {
    super.key,
    this.background = silver,
    this.bold = false,
    this.lines = 1,
  });
  final String text;
  final Color background;
  final bool bold;
  final int lines;
  @override
  Widget build(BuildContext context) => VyMark(
    text.toUpperCase(),
    background: background,
    lines: lines,
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
    style: narrow.copyWith(
      height: 1.2,
      color: background == blue || background == Colors.black
          ? Colors.white
          : Colors.black,
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
    ),
  );
}

/// Inline card caption, with an independent background for each visual line.
class VyMark extends StatelessWidget {
  const VyMark(
    this.text, {
    super.key,
    required this.background,
    required this.style,
    required this.lines,
    this.padding = const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
    this.align = TextAlign.start,
  });

  final String text;
  final Color background;
  final TextStyle style;
  final int lines;
  final EdgeInsets padding;
  final TextAlign align;

  @override
  Widget build(BuildContext context) {
    final value = text.trim();
    if (value.isEmpty) return const SizedBox.shrink();
    final defaults = DefaultTextStyle.of(context);
    var effectiveStyle = defaults.style.merge(style);
    if (MediaQuery.boldTextOf(context)) {
      effectiveStyle = effectiveStyle.copyWith(fontWeight: FontWeight.bold);
    }
    final span = TextSpan(text: value, style: effectiveStyle);
    final scaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);
    final locale = Localizations.maybeLocaleOf(context);
    return LayoutBuilder(
      builder: (context, constraints) => CustomPaint(
        painter: _LineBackground(
          span,
          background,
          padding,
          lines,
          align,
          scaler,
          direction,
          locale,
          constraints.deflate(padding),
        ),
        child: Padding(
          padding: padding,
          child: Text(
            value,
            style: style,
            maxLines: lines,
            textAlign: align,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}

class _LineBackground extends CustomPainter {
  const _LineBackground(
    this.span,
    this.color,
    this.padding,
    this.lines,
    this.align,
    this.scaler,
    this.direction,
    this.locale,
    this.constraints,
  );

  final BoxConstraints constraints;
  final TextSpan span;
  final Color color;
  final EdgeInsets padding;
  final int lines;
  final TextAlign align;
  final TextScaler scaler;
  final TextDirection direction;
  final Locale? locale;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    // The final glyph width can be a fraction narrower than the wrapping
    // threshold. Reuse the original constraints, never the measured width.
    final layout = TextPainter(
      text: span,
      textAlign: align,
      textDirection: direction,
      textScaler: scaler,
      locale: locale,
      maxLines: lines,
      ellipsis: '…',
    )..layout(minWidth: constraints.minWidth, maxWidth: constraints.maxWidth);
    final metrics = layout.computeLineMetrics();
    final truncated = layout.didExceedMaxLines;
    layout.dispose();
    final paint = Paint()..color = color;
    var top = 0.0;
    for (final line in metrics) {
      final bottom = line == metrics.last
          ? size.height
          : (padding.top + line.baseline + line.descent).roundToDouble();
      // SkParagraph can omit the ellipsis from the last line's width.
      final fillLine = truncated && line == metrics.last;
      if (line.width > 0 || fillLine) {
        canvas.drawRect(
          Rect.fromLTRB(
            fillLine ? 0 : line.left.clamp(0, size.width),
            top,
            fillLine
                ? size.width
                : (line.left + line.width + padding.horizontal).clamp(
                    0,
                    size.width,
                  ),
            bottom,
          ),
          paint,
        );
      }
      top = bottom;
    }
  }

  @override
  bool shouldRepaint(_LineBackground old) =>
      old.constraints != constraints ||
      old.span != span ||
      old.color != color ||
      old.padding != padding ||
      old.lines != lines ||
      old.align != align ||
      old.scaler != scaler ||
      old.direction != direction ||
      old.locale != locale;
}
