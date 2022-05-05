import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';

import 'circle_painter.dart';
import 'curve_wave.dart';

class RipplesAnimation extends StatefulWidget {
  const RipplesAnimation({
    Key? key,
    required this.size,
    required this.rectWidth,
    required this.iconSize,
    this.color = ThemeColors.pulseColor,
    required this.onPressed,
    required this.child,
  }) : super(key: key);
  final double size;
  final double iconSize;
  final double rectWidth;
  final Color color;
  final Widget child;

  final VoidCallback onPressed;
  @override
  _RipplesAnimationState createState() => _RipplesAnimationState();
}

class _RipplesAnimationState extends State<RipplesAnimation>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _button() {
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.size),
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: <Color>[
                widget.color,
                Color.lerp(widget.color, Colors.black, .01) as Color,
              ],
            ),
          ),
          child: ScaleTransition(
              scale: Tween(begin: 1.0, end: 1.0).animate(
                CurvedAnimation(
                  parent: _controller,
                  curve: const CurveWave(),
                ),
              ),
              child: SizedBox(
                width: widget.size,
                height: widget.size,
                child: Icon(
                  Icons.check,
                  color: ThemeColors.whiteColor,
                  size: widget.iconSize,
                ),
              )),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      child: CustomPaint(
        painter: CirclePainter(
          _controller,
          color: widget.color,
          rectWidth: widget.rectWidth,
        ),
        child: _button(),
      ),
    );
  }
}
