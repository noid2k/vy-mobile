import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Splash screen with hero section - black bg, auto-rotating stars SVG, castle SVG
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;
  double _rotationAngle = 0.0;

  @override
  void initState() {
    super.initState();
    // Create animation controller for continuous rotation
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20), // Slow rotation
    )..repeat(); // Continuously rotate

    // Listen to animation and update rotation angle
    _rotationController.addListener(() {
      setState(() {
        // Rotate 360 degrees over the animation duration
        _rotationAngle = _rotationController.value * 360;
      });
    });
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: screenHeight,
        child: ColoredBox(
          color: Colors.black,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Stars SVG with auto-rotation
              Transform.rotate(
                angle: _rotationAngle * (math.pi / 180), // Convert degrees to radians
                child: SvgPicture.asset(
                  'assets/stars.svg',
                  height: 250,
                  fit: BoxFit.contain,
                ),
              ),
              // Castle SVG overlay (static)
              SvgPicture.asset(
                'assets/castle.svg',
                height: 150,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
