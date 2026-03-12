import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/size_extension.dart';

// ignore: use_key_in_widget_constructors
class AnimatedProfileAvatar extends StatefulWidget {
  @override
  State<AnimatedProfileAvatar> createState() => _AnimatedProfileAvatarState();
}

class _AnimatedProfileAvatarState extends State<AnimatedProfileAvatar> {
  /// Track hover state
  bool isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      /// When mouse enters
      onEnter: (_) {
        setState(() {
          isHovering = true;
        });
      },

      /// When mouse leaves
      onExit: (_) {
        setState(() {
          isHovering = false;
        });
      },
      child: AnimatedScale(
        scale: isHovering ? 1.1 : 1.0, // Magnify on hover
        duration: Duration(milliseconds: 500),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 500),
          padding: EdgeInsets.symmetric(horizontal: 0.15.toresponsive(context)),

          /// Glow effect only when hovering
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            // boxShadow: isHovering
            // ? [
            //     BoxShadow(
            //       color: const Color(0xFF34D399).withValues(alpha: 0.3),
            //       blurRadius: 30,
            //       spreadRadius: 1,
            //     ),
            //   ]
            // : [],
          ),
          child: const CircleAvatar(
            radius: 170,
            backgroundImage: AssetImage("assets/logos/aakar.png"),
          ),
        ),
      ),
    );
  }
}
