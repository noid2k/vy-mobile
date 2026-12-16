import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart' show Theme;

class _RightDrag extends HorizontalDragGestureRecognizer {
  @override
  bool hasSufficientGlobalDistanceToAccept(
    PointerDeviceKind kind,
    double? slop,
  ) =>
      globalDistanceMoved > 0 &&
      super.hasSufficientGlobalDistanceToAccept(kind, slop);
}

class SwipeBack extends StatefulWidget {
  const SwipeBack({super.key, required this.child});
  final Widget child;

  @override
  State<SwipeBack> createState() => _SwipeBackState();
}

class _SwipeBackState extends State<SwipeBack> {
  PageRoute<dynamic>? active;
  double width = 1;

  void start(DragStartDetails details) {
    final route = ModalRoute.of(context);
    if (route is! PageRoute || !route.popGestureEnabled) return;
    width = MediaQuery.sizeOf(context).width;
    active = route;
    route.handleStartBackGesture(progress: 1);
  }

  void update(DragUpdateDetails details) {
    final route = active;
    if (route == null) return;
    route.handleUpdateBackGestureProgress(
      progress: (route.animation!.value - details.delta.dx / width).clamp(
        0.0,
        1.0,
      ),
    );
  }

  void finish([DragEndDetails? details]) {
    final route = active;
    active = null;
    if (route == null) return;
    final animation = route.animation!;
    final velocity = (details?.primaryVelocity ?? 0) / width;
    final pop = velocity.abs() >= 1 ? velocity > 0 : animation.value <= .5;
    if (details == null || !route.isCurrent || !pop) {
      route.handleCancelBackGesture();
      return;
    }
    // Pop from the current finger position. Predictive back's commit method
    // restarts the exit animation from a fully visible page.
    final navigator = route.navigator!;
    void stop(AnimationStatus status) {
      if (status.isAnimating) return;
      animation.removeStatusListener(stop);
      navigator.didStopUserGesture();
    }

    animation.addStatusListener(stop);
    navigator.pop();
    if (!animation.isAnimating && navigator.userGestureInProgress) {
      stop(animation.status);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (Theme.of(context).platform != TargetPlatform.iOS ||
        ModalRoute.isFirstOf(context) != false) {
      return widget.child;
    }
    return RawGestureDetector(
      behavior: HitTestBehavior.translucent,
      excludeFromSemantics: true,
      gestures: {
        _RightDrag: GestureRecognizerFactoryWithHandlers<_RightDrag>(
          _RightDrag.new,
          (drag) => drag
            ..dragStartBehavior = DragStartBehavior.down
            ..onStart = start
            ..onUpdate = update
            ..onEnd = finish
            ..onCancel = finish,
        ),
      },
      child: widget.child,
    );
  }
}
