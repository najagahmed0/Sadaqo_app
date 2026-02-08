import 'dart:math';
import 'package:flutter/material.dart';

class SoftStars extends StatelessWidget {
  const SoftStars({
    super.key,
    this.count = 12,
    this.maxHeightFactor = 0.55,
  });

  final int count;
  final double maxHeightFactor;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final rand = Random(7);

    return IgnorePointer(
      child: Stack(
        children: List.generate(count, (i) {
          final dot = rand.nextDouble() * 5 + 2.5; // 2.5..7.5
          final left = rand.nextDouble() * size.width;
          final top = rand.nextDouble() * (size.height * maxHeightFactor);

          return Positioned(
            left: left,
            top: top,
            child: Container(
              width: dot,
              height: dot,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.30),
                    blurRadius: 10,
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
