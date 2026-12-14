import 'package:flutter/material.dart';

/// Offline illustration for empty states and confirmations: an icon on a soft
/// circle that pulses gently, or pops in once when [repeat] is false.
class AnimatedIllustration extends StatefulWidget {
  const AnimatedIllustration({
    super.key,
    required this.icon,
    required this.color,
    this.size = 120,
    this.repeat = true,
  });

  final IconData icon;
  final Color color;
  final double size;
  final bool repeat;

  @override
  State<AnimatedIllustration> createState() => _AnimatedIllustrationState();
}

class _AnimatedIllustrationState extends State<AnimatedIllustration> with SingleTickerProviderStateMixin {
  static const Duration _pulseDuration = Duration(milliseconds: 1800);
  static const Duration _popDuration = Duration(milliseconds: 700);
  static const double _circleOpacity = 0.14;
  static const double _iconSizeRatio = 0.5;

  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.repeat ? _pulseDuration : _popDuration);
    _scale = widget.repeat
        ? Tween<double>(begin: 0.94, end: 1.06).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut))
        : CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _controller.stop();

    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;

      return;
    }

    if (widget.repeat) {
      _controller.repeat(reverse: true);

      return;
    }

    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: widget.color.withOpacity(_circleOpacity),
          ),
          child: Icon(widget.icon, size: widget.size * _iconSizeRatio, color: widget.color),
        ),
      ),
    );
  }
}
