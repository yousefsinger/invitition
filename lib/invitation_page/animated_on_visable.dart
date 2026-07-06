import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';

class AnimateOnVisible extends StatefulWidget {
  final Widget child;

  const AnimateOnVisible({
    super.key,
    required this.child,
  });

  @override
  State<AnimateOnVisible> createState() =>
      _AnimateOnVisibleState();
}

class _AnimateOnVisibleState
    extends State<AnimateOnVisible> {
  bool _played = false;

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(widget.hashCode.toString()),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.2 &&
            !_played) {
          setState(() {
            _played = true;
          });
        }
      },
      child: _played
          ? widget.child
          .animate()
          .fadeIn(
        duration: 700.ms,
      )
          .slideY(
        begin: .2,
        end: 0,
      )
          : Opacity(
        opacity: 0,
        child: widget.child,
      ),
    );
  }
}