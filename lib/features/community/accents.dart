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
  Widget build(BuildContext context) => ColoredBox(
    color: background,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      child: Text(
        text.toUpperCase(),
        maxLines: lines,
        overflow: TextOverflow.ellipsis,
        style: narrow.copyWith(
          color: background == blue || background == Colors.black
              ? Colors.white
              : Colors.black,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    ),
  );
}
