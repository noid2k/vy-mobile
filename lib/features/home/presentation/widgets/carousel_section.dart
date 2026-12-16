import 'dart:async';
import 'dart:math' as math;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CarouselSection extends StatefulWidget {
  final List<dynamic> images;
  final String? text;

  const CarouselSection({
    super.key,
    required this.images,
    this.text,
  });

  @override
  State<CarouselSection> createState() => _CarouselSectionState();
}

class _CarouselSectionState extends State<CarouselSection> {
  int _currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startAutoSlide();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startAutoSlide() {
    _timer?.cancel();
    if (widget.images.length <= 1) return;
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted) return;
      setState(() {
        _currentIndex = (_currentIndex + 1) % widget.images.length;
      });
    });
  }

  void _goToSlide(int index) {
    setState(() => _currentIndex = index);
    _startAutoSlide();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) return const SizedBox.shrink();

    final image = widget.images[_currentIndex];
    final src = (image is Map ? image['src'] : image?.toString()) ?? '';

    return AspectRatio(
      aspectRatio: 1,
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            child: CachedNetworkImage(
              key: ValueKey(src),
              imageUrl: src,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          if (widget.text != null && widget.text!.isNotEmpty)
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                color: Colors.black,
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                child: Text(
                  widget.text!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    height: 18 / 14,
                  ),
                ),
              ),
            ),
          if (widget.images.length > 1)
            Positioned(
              top: 20,
              right: 20,
              child: Column(
                children: List.generate(widget.images.length, (i) {
                  final isActive = i == _currentIndex;
                  return GestureDetector(
                    onTap: () => _goToSlide(i),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _StarIcon(
                        isActive: isActive,
                        size: isActive ? 26 : 20,
                      ),
                    ),
                  );
                }),
              ),
            ),
        ],
      ),
    );
  }
}

class _StarIcon extends StatelessWidget {
  final bool isActive;
  final double size;

  const _StarIcon({required this.isActive, required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _StarPainter(
          color: isActive ? const Color(0xFF00FF00) : Colors.white,
        ),
      ),
    );
  }
}

class _StarPainter extends CustomPainter {
  final Color color;
  _StarPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    final cx = size.width / 2;
    final cy = size.height / 2;
    final outerRadius = size.width / 2;
    final innerRadius = outerRadius * 0.382;

    for (int i = 0; i < 5; i++) {
      final outerAngle = (i * 72 - 90) * math.pi / 180;
      final innerAngle = ((i * 72) + 36 - 90) * math.pi / 180;

      final ox = cx + outerRadius * math.cos(outerAngle);
      final oy = cy + outerRadius * math.sin(outerAngle);
      final ix = cx + innerRadius * math.cos(innerAngle);
      final iy = cy + innerRadius * math.sin(innerAngle);

      if (i == 0) {
        path.moveTo(ox, oy);
      } else {
        path.lineTo(ox, oy);
      }
      path.lineTo(ix, iy);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_StarPainter oldDelegate) => color != oldDelegate.color;
}
