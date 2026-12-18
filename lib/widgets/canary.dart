import 'package:flutter/material.dart';
import '../models/learner.dart';

class Canary extends StatelessWidget {
  final int index;
  final double size;
  const Canary(this.index, {super.key, this.size = 40});
  @override
  Widget build(BuildContext context) {
    // Each cell occupies one third of the original image. Inset the edges
    // slightly to avoid sampling pixels from adjacent cells.
    final cell = size * 1.018;
    return Semantics(
      image: true,
      label: canaries[index],
      child: SizedBox.square(
        dimension: size,
        child: ClipOval(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: -(index % 3) * cell - (cell - size) / 2,
                top: -(index ~/ 3) * cell - (cell - size) / 2,
                width: cell * 3,
                height: cell * 3,
                child: Image.asset(
                  'assets/icon/canaries.png',
                  fit: BoxFit.fill,
                  excludeFromSemantics: true,
                  filterQuality: FilterQuality.medium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
