import 'package:flutter/material.dart';

class PasskeyPersonIcon extends StatelessWidget {
  const PasskeyPersonIcon({
    super.key,
    required this.color,
    required this.size,
  });

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Align(
            child: Icon(
              Icons.person_rounded,
              size: size * 0.72,
              color: color,
            ),
          ),
          Positioned(
            right: size * 0.08,
            bottom: size * 0.08,
            child: Icon(
              Icons.key_rounded,
              size: size * 0.34,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
