import 'package:flutter/material.dart';

class AnimatedCartOverlay {
  static void flyToCart({
    required BuildContext context,
    required GlobalKey startKey,
    required GlobalKey endKey,
    required Widget flyingWidget,
    required VoidCallback onComplete,
  }) {
    final startBox = startKey.currentContext?.findRenderObject() as RenderBox?;
    final endBox = endKey.currentContext?.findRenderObject() as RenderBox?;

    if (startBox == null || endBox == null) {
      onComplete();
      return;
    }

    final startPos = startBox.localToGlobal(Offset.zero);
    final endPosCenter = endBox.localToGlobal(Offset.zero) +
        Offset(endBox.size.width / 2, endBox.size.height / 2);

    final overlayState = Overlay.of(context);
    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (context) {
        return _ParticleAnimation(
          startPos: startPos,
          endPos: endPosCenter,
          flyingWidget: flyingWidget,
          onComplete: () {
            entry.remove();
            onComplete();
          },
        );
      },
    );

    overlayState.insert(entry);
  }
}

class _ParticleAnimation extends StatefulWidget {
  final Offset startPos;
  final Offset endPos;
  final Widget flyingWidget;
  final VoidCallback onComplete;

  const _ParticleAnimation({
    required this.startPos,
    required this.endPos,
    required this.flyingWidget,
    required this.onComplete,
  });

  @override
  State<_ParticleAnimation> createState() => _ParticleAnimationState();
}

class _ParticleAnimationState extends State<_ParticleAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _animation = CurvedAnimation(parent: _controller, curve: Curves.fastOutSlowIn);

    _controller.forward().then((_) {
      widget.onComplete();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Control point for quadratic Bezier (arc upward)
    final controlPoint = Offset(
      (widget.startPos.dx + widget.endPos.dx) / 2,
      widget.startPos.dy - 100, // Arc 100px above midpoint
    );

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final t = _animation.value;
        final startX = widget.startPos.dx;
        final startY = widget.startPos.dy;
        final cpX = controlPoint.dx;
        final cpY = controlPoint.dy;
        
        // Shift end target slightly up and left to align with icon visual center
        final endX = widget.endPos.dx - 12;
        final endY = widget.endPos.dy - 12;

        final currentX = (1 - t) * (1 - t) * startX + 2 * (1 - t) * t * cpX + t * t * endX;
        final currentY = (1 - t) * (1 - t) * startY + 2 * (1 - t) * t * cpY + t * t * endY;

        final scale = 1.0 - (t * 0.7); // Shrink slowly into the cart

        return Positioned(
          left: currentX,
          top: currentY,
          child: Transform.scale(
            scale: scale,
            child: widget.flyingWidget,
          ),
        );
      },
    );
  }
}
