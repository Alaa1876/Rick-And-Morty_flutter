import 'package:flutter/material.dart';
class PulseGradientIconDivider extends StatefulWidget {
  final Color startColor;
  final Color endColor;
  final IconData icon;

  const PulseGradientIconDivider({
    super.key,
    this.startColor = Colors.green,
    this.endColor = Colors.blue,
    this.icon = Icons.star,
  });

  @override
  State<PulseGradientIconDivider> createState() => _PulseGradientIconDividerState();
}

class _PulseGradientIconDividerState extends State<PulseGradientIconDivider>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller =
    AnimationController(vsync: this, duration: const Duration(seconds: 1))
      ..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.3).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 2,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [widget.startColor, widget.endColor],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnimation.value,
                child: Icon(widget.icon, color: widget.startColor, size: 20),
              );
            },
          ),
        ),
        Expanded(
          child: Container(
            height: 2,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [widget.endColor, widget.startColor],
              ),
            ),
          ),
        ),
      ],
    );
  }
}