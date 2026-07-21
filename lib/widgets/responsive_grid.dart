import 'package:flutter/material.dart';

class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.children,
    this.minWidth = 220,
    this.spacing = 12,
    this.runSpacing = 12,
    this.aspectRatio,
  });

  final List<Widget> children;
  final double minWidth;
  final double spacing;
  final double runSpacing;
  final double? aspectRatio;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final count = (width / (minWidth + spacing)).floor().clamp(1, 6);
        final itemWidth = (width - spacing * (count - 1)) / count;

        return Wrap(
          spacing: spacing,
          runSpacing: runSpacing,
          children: children.map((child) {
            final sized = SizedBox(width: itemWidth, child: child);
            if (aspectRatio == null) return sized;
            return SizedBox(
              width: itemWidth,
              child: AspectRatio(aspectRatio: aspectRatio!, child: child),
            );
          }).toList(),
        );
      },
    );
  }
}
